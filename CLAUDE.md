# CLAUDE.md

Guia para trabajar en este repositorio. El proyecto son los mods `5dim_*`, su
documentacion en [docs/](docs/) y sus scripts en [scripts/](scripts/). Todas las
rutas de este fichero son **relativas a la raiz del repo**.

## Donde vive el repo

El repo solo vive en **WSL**. El juego para probar esta aparte, en `~/factorio`,
con los mods enlazados por symlink (ver
[Entorno de pruebas en WSL](#entorno-de-pruebas-en-wsl)).

En Windows hay una instalacion de Factorio (`<workspace>`) que **no es un
repositorio**: `run-factorio-windows.sh` copia ahi los mods para jugar con GPU.
Lo que hay en `<workspace>/mods` se sobrescribe en cada copia; no se edita ni se
commitea.

La **referencia de la API de Factorio** (prototype y runtime) esta en
`~/factorio/doc-html/`, con `prototype-api.json` y `runtime-api.json`.
Consultala antes de inventar campos, tipos o comportamientos.

## Documentacion que manda

- [docs/README.md](docs/README.md): indice de diseno. Empieza por
  [docs/design-guide.md](docs/design-guide.md) y baja a
  [docs/design-modules.md](docs/design-modules.md).
- [5dim_core/lib/README.md](5dim_core/lib/README.md): arquitectura de la
  libreria compartida (generadores, API de costes, colores de tier).
- [docs/space-age-tier-art.md](docs/space-age-tier-art.md): como se cablea el
  arte por tier de `5dim_space_age` (capa base vanilla + overlay), con las
  alternativas ya descartadas y medidas. **Leelo antes de tocar
  `5dim_space_age/graphics/` o `lib/space-age/tier-art.lua`.**
- [.claude/rules/locales.md](.claude/rules/locales.md): flujo de locales. Se
  carga solo al tocar un `.cfg`, pero aplica tambien si un cambio de Lua
  necesita texto nuevo.

## Arquitectura

- Familia de mods Factorio bajo el prefijo `5dim_`. `5dim_core` es la base y
  dependencia comun del resto; expone la libreria compartida en
  [5dim_core/lib/](5dim_core/lib/).
- Modulos opcionales amplian un sistema concreto (automation, battlefield, energy,
  equipment, logistic, mining, module, nuclear, resources, space_age, storage,
  trains, transport, vehicles, enemies, infiniteresearch, yeters).
- Modulos utilitarios: `5dim_autofill`, `5dim_compatibility`, `5dim_locale`,
  `5dim_dev`, `5dim_modpack`, `5dim_decoration`, `5dim_quality`.
- Cada modulo declara metadata, version y dependencias en su `info.json` y carga
  prototipos desde `data.lua` / `data-updates.lua` mediante `require`, con
  `prototypes/` separados por dominio.

## Convenciones clave

- Mantener el prefijo `5dim_` en carpetas, nombres y convenciones.
- Los prototipos se generan con la libreria de `5dim_core`: cada
  `lib/<dominio>/generation-*.lua` expone una global `gen<Entity>(inputs)`. El
  modulo aporta la **configuracion de tier**; `core/lib` decide **como** se
  vuelve prototipo. Lee escalado y conteos de tech desde `CostConfig` /
  `CostCalculator` / `RecipeTemplates.baseTechCounts`, nunca hardcodees multiplicadores.
- **Nada de locale inline:** no asignar `localised_name` / `localised_description`
  en `.lua`. Los textos viven en `locale/en/*.cfg` del modulo origen y se
  sincronizan despues con `5dim_locale/locale/en/` y `en.example/`
  (detalle en [.claude/rules/locales.md](.claude/rules/locales.md)).
- Diseno tiered: tiers vanilla intactos, tiers 5Dim acumulativos, cada tier
  aporta un delta visible no redundante. Reglas completas en
  [docs/design-guide.md](docs/design-guide.md).
- Cambios pequenos y locales en el modulo responsable. Compatibilidad con mods
  externos va preferentemente en `5dim_compatibility`. No mover contenido entre
  modulos ni hacer refactors amplios sin razon funcional clara.
- Una dependencia externa nueva se declara en `info.json` y se documenta en el
  README.

## Badges de tier

Marcador de icono y marcador de entidad colocada son cosas distintas: cambiar
`icon`/`icons` no pinta nada en el mundo.

- **Iconos** (item, receta, tecnologia): PNG dedicado por tier si existe; si no,
  el helper `__5dim_core__.lib.icon-tier-badge` anade un badge pequeno sobre el
  icono base.
- **Entidad colocada**: overlay runtime opcional en
  [5dim_core/control.lua](5dim_core/control.lua), configurado en
  `5dim_core/lib/tier-marker-config.lua`.
- Si un modulo ya trae arte propio por tier, no se le anade un segundo badge
  salvo que el diseno lo pida.

## Control de cambios y versiones

**Cada cambio funcional en un mod se cierra subiendo su version y anotando el
changelog, en el mismo turno.** Un mod tocado y sin subir version sale `SKIP` en
la publicacion y nunca llega al jugador, sin que nada falle ni avise.

- El alcance es **el mod que se ha tocado, y solo ese**. No hay version de
  familia. Si otro mod tiene cambios ajenos pendientes, se avisa y no se toca.
- El changelog va **en ingles** y **para jugadores**: solo lo que notan en la
  partida, sin vocabulario tecnico. Todo texto de cara al jugador (changelog,
  Discord, portal) sigue [docs/escribir-para-jugadores.md](docs/escribir-para-jugadores.md).
- Si el modulo necesita un `5dim_core` nuevo, se sube la cota en su `info.json`.

El procedimiento completo (dry-run, diff contra el portal, formato del
changelog, ejemplos) esta en la skill **`/cerrar-cambio`**
([.claude/skills/cerrar-cambio/SKILL.md](.claude/skills/cerrar-cambio/SKILL.md)).
Un hook al terminar cada turno avisa si queda un mod con cambios sin version,
con locales desincronizados o que no carga en Factorio (suite smoke, cacheada
mientras los cambios no varien).

## Discord y GitHub

- **`/triaje-discord`**: revisa los reportes nuevos, los clasifica (bug nuestro,
  incompatibilidad con otro mod, ya arreglado...) y redacta respuestas. Decide el
  usuario; no se envia nada sin su OK.
- **`/triaje-github`**: lo mismo con los issues y PR abiertos del repo (con
  `gh`): clasifica, propone etiquetas, cierres y salida de cada PR, y redacta
  comentarios. Nada se comenta, etiqueta, cierra ni mergea sin su OK.
- **`/anunciar`**: redacta un anuncio en #announcements con lo publicado desde el
  ultimo. Mismo criterio de envio.

## Commits

**Un commit por mod.** Cada mod se versiona y se publica por su cuenta, asi que
su historia tambien va suelta: nada de un commit que toque cinco mods a la vez.
Lo que no es un mod (`docs/`, `scripts/`, `CLAUDE.md`) va en sus propios commits,
igual de separados.

**El mensaje es una linea, y una sola.** Corta, que de contexto de que cambia y
por que se entiende, sin extenderse. Sin cuerpo ni parrafos debajo, y sin
`Co-Authored-By` ni ninguna otra linea de atribucion.

```text
5dim_core: colorea por tier las maquinas de Space Age
5dim_battlefield: iconos propios para la munición de sniper de tungsteno
scripts: avisa de mods cambiados sin subir version
```

## Validacion y publicacion

No hay suite de tests automatizada del juego; la validacion es cargar los mods en
Factorio. El runner lo hace headless, sin abrir la GUI, y funciona igual en WSL y
en Windows (Python, localiza Factorio solo):

```bash
# Perfiles disponibles, sin ejecutar nada
./scripts/validate-factorio-profiles.py --list-profiles

# Suite completa en las tres combinaciones de DLC (unos 7 segundos)
./scripts/validate-factorio-profiles.py --test-set smoke

# Cada modulo por separado sobre 5dim_core
./scripts/validate-factorio-profiles.py --test-set module

# Locales: cobertura, sync con 5dim_locale y localised_* inline
./scripts/validate-locales.py
```

La publicacion al Mod Portal tambien es Python y funciona en los dos entornos.
Sin `--publish` no envia nada: solo consulta el portal y muestra el plan.

```bash
./scripts/publish-5dim-mods.py              # dry-run
./scripts/publish-5dim-mods.py --publish    # sube de verdad
```

En el dry-run, `SKIP` significa que local y portal estan en la misma version. Es
lo esperado en la mayoria de mods, que no entran en el cambio; solo es un fallo
**si ese mod es de los que se han tocado**, y entonces le falta subir la version
(ver [Control de cambios y versiones](#control-de-cambios-y-versiones)).
`UPLOAD` es una version nueva de un mod ya publicado y `PUBLISH` un mod que aun
no existe en el portal.

Detalle de comandos y perfiles en [docs/comandos.md](docs/comandos.md)
y [docs/validation-smoke-tests.md](docs/validation-smoke-tests.md).

## Entorno de pruebas en WSL

Desde WSL hay una instalacion propia de Factorio en `~/factorio` (fuera del repo)
con los mods enlazados por symlink. Para probar los cambios en el juego:

```bash
./scripts/run-factorio-windows.sh        # sincroniza y abre el Factorio de Windows (GPU)
./scripts/run-factorio-wsl.sh            # abre la GUI via WSLg con los mods del repo
./scripts/link-5dim-mods.sh              # solo al anadir, renombrar o borrar un mod
./scripts/setup-factorio-wsl.sh          # instalacion inicial (una sola vez)
```

El Factorio de WSL renderiza por software (`llvmpipe`) y va a tirones: vale para
ver que los mods cargan, no para revisar arte en movimiento. Para eso esta
`run-factorio-windows.sh`, que copia los mods a la instalacion de Windows y
arranca su `.exe` por la interop, con GPU real.

Editar un mod ya enlazado no necesita ningun paso de copia: basta reiniciar
Factorio. Nada depende de PowerShell. Detalle en
[docs/entorno-wsl-factorio.md](docs/entorno-wsl-factorio.md) y lista completa de
comandos en [docs/comandos.md](docs/comandos.md).

## Repositorio publico

Este repo se publica en GitHub: todo lo versionado es visible. Al escribir codigo,
scripts o documentacion:

- **Rutas relativas al repo** (`./scripts/...`, `docs/...`), `~` o placeholders
  (`<workspace>`, `<repo>`). Nunca rutas absolutas de una maquina concreta, ni
  nombres de usuario, unidades o carpetas de nube.
- **Cero secretos versionados**: la API key del portal vive solo en
  `scripts/.portal-key` y `player-data.json` (login y token) nunca entra en el
  repo; ambos estan en `.gitignore`.
- Lo que dependa de la maquina se pasa por **parametro o variable de entorno**
  (`FACTORIO_DIR`, `--factorio-dir`, `--mods-root`), con default neutro.
- Antes de commitear, revisar que el diff no arrastre rutas personales ni datos
  privados en comentarios, changelogs o docs.

## Cuando haya dudas

Si falta contexto, hay ambiguedad funcional, o una decision afecta compatibilidad,
balance, traducciones o estructura entre modulos: detente y pregunta antes de
elegir un default. No asumas nombres, comportamiento ni alcance del cambio cuando
el repositorio no lo deje claro.
