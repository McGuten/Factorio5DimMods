---
name: anunciar
description: Redacta un anuncio en #announcements del Discord de 5Dim con lo publicado desde el ultimo anuncio, a partir de los changelogs. Solo envia tras el OK explicito del usuario con el texto exacto. Usar cuando el usuario pida anunciar una version o novedades.
disable-model-invocation: true
---

# Anunciar novedades en Discord

Canal: **#announcements** (`893685857666625577`) del servidor
"Factorio 5Dim's Mod". Se usa poco: un anuncio por actualizacion relevante, no
uno por version de cada mod.

## Pasos

1. **Desde cuando.** Lee los ultimos mensajes del canal
   (`mcp__discord__read_messages`, `limit` 5) y toma la fecha del ultimo anuncio.
   Si el usuario da una fecha o una lista de versiones, manda lo suyo.

2. **Que se ha publicado.** Pasa `./scripts/publish-5dim-mods.py` (dry-run) para
   ver la version publicada de cada mod. Para cada mod, recoge de su
   `changelog.txt` las entradas con `Date:` posterior al ultimo anuncio **y**
   version no mayor que la del portal: lo que aun no esta publicado no se
   anuncia. Algunas entradas antiguas tienen fechas en otro formato o `????`;
   esas no cuentan.

   Si no hay nada nuevo, dilo y para.

3. **Redacta** el anuncio en ingles siguiendo
   [docs/escribir-para-jugadores.md](../../../docs/escribir-para-jugadores.md):
   - Agrupa por lo que nota el jugador, no mod a mod. Nombra el mod solo cuando
     haga falta para saber que actualizar ("5Dim's Transport").
   - Primero lo que cambia la partida (contenido nuevo, arreglos que
     desbloquean algo); los detalles menores se resumen o se omiten.
   - Prosa corta, primera persona, como el autor del mod. Sin titulos, negritas
     ni emojis. Una lista corta solo si son varios arreglos sueltos.
   - Maximo 2000 caracteres (limite de Discord), mejor muy por debajo.
   - Si hay que actualizar a la vez varios mods (por una cota de `5dim_core`),
     dilo claramente.

4. **Pregunta** si lleva `@everyone` (los anuncios anteriores lo usan) y
   ensena el texto final completo, tal cual se enviara.

5. **Envia solo con OK explicito** a ese texto exacto
   (`mcp__discord__send_message`). Si lleva `@everyone`, pasa
   `mention_everyone: true`: sin el, el servidor envia las menciones desactivadas
   y `@everyone` sale como texto sin avisar a nadie. Si el usuario cambia algo, vuelve a ensenar el
   texto final antes de enviar. Nunca envies un borrador que no haya visto.
