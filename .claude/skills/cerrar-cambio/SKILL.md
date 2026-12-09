---
name: cerrar-cambio
description: Cierra un cambio en uno o varios mods 5dim_* - sube la version en info.json, escribe la entrada del changelog para jugadores, revisa la cota de 5dim_core y comprueba el plan de publicacion. Usar al terminar cualquier cambio funcional en un mod, antes de darlo por hecho o de commitear.
---

# Cerrar un cambio en un mod 5dim

**Cada cambio funcional en un mod se cierra subiendo su version y anotando el
changelog.** No es un paso de publicacion que se hace al final: es parte de
terminar el cambio, en el mismo turno. Un mod tocado y sin subir version es un
cambio que el script de publicacion marcara `SKIP` y que nunca llegara al
usuario, sin que nada falle ni avise.

El alcance es **el mod que se ha tocado, y solo ese**. Cada mod se versiona y se
publica por su cuenta: no hay version de familia ni se suben los demas por
acompanar. Un mod con cambios ajenos pendientes **no es asunto de este cambio**;
si los tiene, se avisa y se deja que decida quien los hizo. Una version nueva es
un compromiso de que ese mod esta listo para publicarse, asi que subirla "porque
si" publicaria trabajo a medias.

## Pasos

1. **Listar los mods que ha tocado este cambio**, no solo el principal, y
   ninguno mas. El caso tipico de mas de uno es tocar `5dim_core` (la libreria
   compartida) para que funcione algo de otro modulo: ahi si van los dos, porque
   los dos se han tocado.
2. **Comprobar si esa version ya esta publicada**, que es lo que decide si hay
   que subirla:
   ```bash
   ./scripts/publish-5dim-mods.py            # dry-run: local vs portal, no envia nada
   ```
   Si el portal ya tiene esa version, hay que subirla; el portal **no** deja
   reemplazar una version publicada.
3. **Ver todo lo que sale en la version nueva**, no solo este cambio: una version
   publicada puede haberse quedado varias tandas atras, y entonces la entrada
   del changelog tiene que cubrirlo todo.
   ```bash
   ./scripts/diff-portal-releases.py --mods 5dim_x --detail
   ```
4. **Subir la version en `info.json`** (patch para correcciones y cambios
   internos, minor para contenido nuevo) y **anadir la entrada al `changelog.txt`
   del mod** (ver abajo).
5. **Revisar las dependencias en `info.json`.** Si el cambio de un modulo
   necesita una version nueva de `5dim_core`, hay que **subir la cota**
   (`5dim_core >= <version nueva>`). Sin eso, quien actualice solo el modulo se
   queda con el core viejo y la funcionalidad no aparece **sin ningun error**:
   carga bien y no se ve.
6. **Volver a pasar el dry-run** y comprobar que el plan incluye los mods de este
   cambio. Que salgan otros como `SKIP` es lo normal y correcto: son mods que
   este cambio no ha tocado.
7. **Un commit por mod**, con mensaje de una linea (ver `CLAUDE.md`).

Si la version aun **no** esta publicada (el dry-run la marca `PUBLISH` y el
portal no tiene ninguna), no se sube: se anade la entrada a la seccion de esa
version, que todavia se puede reescribir entera.

## El aviso del dry-run

`publish-5dim-mods.py` compara cada mod `SKIP` con el commit que subio su
version y avisa en la columna `Aviso` si hay ficheros cambiados despues.

El aviso **sobra avisos pero no se le escapa ninguno**: git no sabe cuando se
subio la release, asi que un mod donde se siguio trabajando entre el bump y la
publicacion tambien sale marcado. Para confirmar o descartar se usa
`diff-portal-releases.py --mods 5dim_x --detail`, que compara contra el zip
publicado de verdad, sin falsos positivos. Un `identico (solo saltos de linea)`
es ruido de CRLF entre Windows y WSL, no un cambio: no hay nada que publicar.

## El changelog

### Va en ingles

`changelog.txt` es texto **de cara al usuario**: lo muestran el Mod Portal y el
juego. Se escribe **en ingles**, aunque la conversacion y la documentacion
interna del repo esten en castellano. Se respeta el formato del fichero
(separadores de guiones, `Version:`, `Date:` en `YYYY-MM-DD` y las secciones
`Major Features:` / `Features:` / `Changes:` / `Bugfixes:` con dos espacios de
indentacion y los items con cuatro).

### Lo lee un jugador, no un programador

Estilo de cada linea: [docs/escribir-para-jugadores.md](../../../docs/escribir-para-jugadores.md).

Un changelog **solo lleva lo que cambia para quien juega**, contado como se lo
contarias a alguien que no ha visto el codigo. Si una frase no le dice que va a
notar en su partida, sobra.

Fuera de ahi queda **todo el vocabulario tecnico**: nombres de fichero o de
funcion, prototipos, capas, overlays, tints, sprites, sheets, MB del mod,
`data-updates`, refactors... Nada de explicar *como* esta hecho ni *por que* fue
dificil; eso va en `docs/` y en los comentarios del codigo.

| En vez de | Escribir |
| --- | --- |
| "Tier art is drawn as a recolour overlay on top of the vanilla sprite" | "Every tier now has its own colour" |
| "Wired applyTierArt into generation-recycler.lua" | "Recyclers are coloured by tier" |
| "Supply area values are rounded up to the next aligned distance" | "Pole coverage lines up with the tile grid, with no gaps" |
| "Icons were 600px placeholders, now 64px" | "Sniper magazines now have proper icons" |

Tampoco se cuentan los arreglos de cosas que el jugador nunca llego a ver: si el
fallo no salio de una version publicada, no es una entrada de changelog.

## Cuando no hace falta subir version

Cambios que no llegan al jugador (solo documentacion interna, comentarios) no
necesitan version nueva. El dry-run seguira marcando el mod con aviso hasta la
proxima version: es esperado. Dilo explicitamente al cerrar.
