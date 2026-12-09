#!/usr/bin/env python3
"""Hook Stop de Claude Code: revisa lo que suele colarse al cerrar un cambio.

1. Mods con contenido cambiado sin subir la version en su info.json.
2. Locales desincronizados, si se ha tocado algun .cfg o .lua.
3. Que los mods carguen en Factorio (suite smoke), si hay cambios en algun mod.
   El resultado se cachea por el contenido de los cambios: mientras no cambien,
   no se vuelve a lanzar.

"Cambiado" es lo que aun no ha llegado al remoto: el arbol de trabajo (staged,
sin stage y sin seguimiento) mas los commits por delante del upstream. Un mod
que subio la version en cualquiera de esos puntos cuenta como cerrado.

Se ignoran los .md: son documentacion, no llegan al jugador y no piden version
nueva. Los ficheros que no entran en el zip se filtran con la misma regla que
usa el script de publicacion (counts_as_drift), para no duplicarla.

Si encuentra algo, bloquea el cierre una sola vez con el motivo. Con
stop_hook_active (Claude ya esta continuando por este hook) no bloquea, para no
entrar en bucle: si el cambio no necesita version, basta con decirlo.
"""

from __future__ import annotations

import hashlib
import importlib.util
import json
import subprocess
import sys
from pathlib import Path, PurePosixPath

REPO_ROOT = Path(__file__).resolve().parents[2]
MOD_PATHSPEC = "5dim_*"
SMOKE_TIMEOUT = 150


def load_publish_module():
    path = REPO_ROOT / "scripts" / "publish-5dim-mods.py"
    spec = importlib.util.spec_from_file_location("publish_5dim_mods", path)
    module = importlib.util.module_from_spec(spec)
    # dataclasses busca el modulo en sys.modules al procesar las clases.
    sys.modules[spec.name] = module
    spec.loader.exec_module(module)
    return module


def git(*arguments: str) -> str | None:
    result = subprocess.run(
        ["git", "-C", str(REPO_ROOT), *arguments],
        capture_output=True,
        text=True,
    )
    return result.stdout if result.returncode == 0 else None


def git_bytes(*arguments: str) -> bytes | None:
    result = subprocess.run(
        ["git", "-C", str(REPO_ROOT), *arguments],
        capture_output=True,
    )
    return result.stdout if result.returncode == 0 else None


def pending_paths() -> set[str]:
    paths: set[str] = set()
    status = git("status", "--porcelain", "--untracked-files=all") or ""
    for line in status.splitlines():
        entry = line[3:]
        if " -> " in entry:  # renombrado: cuenta el destino
            entry = entry.split(" -> ", 1)[1]
        paths.add(entry.strip().strip('"'))
    ahead = git("diff", "--name-only", "@{upstream}..HEAD")
    if ahead:
        paths.update(line.strip() for line in ahead.splitlines() if line.strip())
    return paths


def unbumped_mods(paths: set[str], counts_as_drift) -> list[str]:
    touched: dict[str, list[str]] = {}
    bumped: set[str] = set()
    for path in paths:
        parts = PurePosixPath(path).parts
        if len(parts) < 2 or not parts[0].startswith("5dim_"):
            continue
        mod = parts[0]
        if parts[1:] == ("info.json",):
            bumped.add(mod)
            continue
        if parts[-1].endswith(".md"):
            continue
        if counts_as_drift("/".join(parts[1:])):
            touched.setdefault(mod, []).append(path)
    return sorted(mod for mod in touched if mod not in bumped)


def locale_problems(paths: set[str]) -> str:
    if not any(p.endswith((".cfg", ".lua")) for p in paths):
        return ""
    result = subprocess.run(
        [sys.executable, str(REPO_ROOT / "scripts" / "validate-locales.py")],
        capture_output=True,
        text=True,
    )
    if result.returncode == 0:
        return ""
    summary = result.stdout.split("--- Resumen ---")[-1].strip()
    return summary or result.stdout[-1500:]


def mod_changes_hash() -> str:
    """Huella de todo lo que difiere del remoto en los mods, sin seguimiento incluido."""
    digest = hashlib.sha256()
    diff = git_bytes("diff", "@{upstream}", "--", MOD_PATHSPEC)
    if diff is None:
        diff = git_bytes("diff", "HEAD", "--", MOD_PATHSPEC) or b""
    digest.update(diff)
    untracked = git("ls-files", "--others", "--exclude-standard", "--", MOD_PATHSPEC) or ""
    for name in sorted(untracked.splitlines()):
        digest.update(name.encode())
        try:
            digest.update((REPO_ROOT / name).read_bytes())
        except OSError:
            pass
    return digest.hexdigest()


def smoke_cache_file() -> Path | None:
    git_dir = git("rev-parse", "--absolute-git-dir")
    return Path(git_dir.strip()) / "claude-smoke-ok" if git_dir else None


def smoke_problems(paths: set[str]) -> tuple[str, str]:
    """Devuelve (motivo de bloqueo, aviso sin bloqueo)."""
    touched = [
        p for p in paths
        if PurePosixPath(p).parts[0].startswith("5dim_") and not p.endswith(".md")
    ]
    if not touched:
        return "", ""

    cache = smoke_cache_file()
    fingerprint = mod_changes_hash()
    if cache and cache.exists() and cache.read_text().strip() == fingerprint:
        return "", ""

    try:
        result = subprocess.run(
            [
                sys.executable,
                str(REPO_ROOT / "scripts" / "validate-factorio-profiles.py"),
                "--test-set",
                "smoke",
            ],
            capture_output=True,
            text=True,
            timeout=SMOKE_TIMEOUT,
        )
    except subprocess.TimeoutExpired:
        return "", "La suite smoke no termino a tiempo; no se ha comprobado la carga."

    if result.returncode == 0:
        if cache:
            cache.write_text(fingerprint)
        return "", ""

    if "No se encuentra el binario de Factorio" in result.stderr:
        return "", "No se encuentra Factorio: no se ha comprobado que los mods carguen."

    output = result.stdout
    start = output.find("Informe breve de tests")
    end = output.find("summary.json:")
    report = output[start:end].strip() if start != -1 else (output + result.stderr)[-1500:]
    return (
        "La suite smoke falla: los mods no cargan en Factorio. Corrige el primer "
        "error real (el log manda) y vuelve a validar.\n" + report[:3000],
        "",
    )


def main() -> int:
    try:
        payload = json.load(sys.stdin)
    except json.JSONDecodeError:
        payload = {}
    if payload.get("stop_hook_active"):
        return 0

    paths = pending_paths()
    if not paths:
        return 0

    reasons: list[str] = []

    publish = load_publish_module()
    mods = unbumped_mods(paths, publish.counts_as_drift)
    if mods:
        reasons.append(
            "Mods con cambios sin subir la version en info.json: "
            + ", ".join(mods)
            + ". Si son de este cambio, cierralo con la skill /cerrar-cambio o di"
            " por que no hace falta (p. ej. no llega al jugador). Si no los has"
            " hecho tu, avisa al usuario y no los toques."
        )

    locales = locale_problems(paths)
    if locales:
        reasons.append(
            "./scripts/validate-locales.py falla. Sincroniza el modulo, "
            "5dim_locale/locale/en y en.example:\n" + locales
        )

    smoke_reason, smoke_warning = smoke_problems(paths)
    if smoke_reason:
        reasons.append(smoke_reason)

    output: dict[str, str] = {}
    if reasons:
        output = {"decision": "block", "reason": "\n\n".join(reasons)}
    if smoke_warning:
        output["systemMessage"] = smoke_warning
    if output:
        print(json.dumps(output))
    return 0


if __name__ == "__main__":
    sys.exit(main())
