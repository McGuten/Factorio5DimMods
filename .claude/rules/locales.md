---
paths:
  - "**/locale/**/*.cfg"
---

# Locales de 5Dim

El ingles es la referencia del proyecto. Una traduccion secundaria nunca es
fuente de verdad si el ingles no esta al dia.

## Orden obligatorio

Al cambiar textos, nombres o claves de un modulo, en este orden:

1. Locale ingles del **modulo origen** (`5dim_x/locale/en/*.cfg`).
2. El fichero equivalente en `5dim_locale/locale/en/`.
3. El mismo fichero en `5dim_locale/locale/en.example/`, que es la plantilla de
   la que parten los traductores.

Si se borra o renombra una clave, se hace en los tres sitios. Nada de claves
huerfanas en uno solo. Al terminar:

```bash
./scripts/validate-locales.py
```

## Origen de verdad

- El modulo funcional manda sobre su propio ingles. `5dim_locale` agrega, no
  sustituye: no se corrige solo ahi algo que el modulo tambien define.
- En un idioma distinto de `en` no se cambia la estructura por libre ni se
  anaden claves que el ingles no tenga.
- Nada de `localised_name` / `localised_description` en `.lua`: todo texto
  visible va en `.cfg`.

## El nombre del agregado no siempre coincide

Mira siempre el fichero destino real antes de copiar o renombrar claves:

- `5dim_logistic` se agrega en `5dim_locale/locale/en/logistics.cfg`.
- `5dim_enemies/locale/en/` tiene `locale.cfg` y `locale-tiered.cfg`, y los dos
  van a `5dim_locale/locale/en/enemies.cfg`.

Si un modulo parte su locale en varios ficheros, respeta como se consolida hoy;
no lo simplifiques. Ante un modulo nuevo o una excepcion de estructura,
pregunta antes de inventar una convencion.

## Estructura

- Mismas secciones y orden logico (`[item-name]`, `[entity-name]`,
  `[recipe-name]`, `[technology-name]`, `[item-description]`,
  `[modifier-description]`...) y mismos nombres de clave en los tres sitios.
- Cambios pequenos, al estilo del fichero. No reordenar bloques sin motivo.
- No renombrar claves ya publicadas sin que el usuario entienda el impacto.

## Riesgos conocidos con tiers

- Una tecnologia con patron `base-<tier>` y solo la clave base muestra un nombre
  generico en vez del tier: comprueba que existan las claves exactas.
- Prefijos propios (`5d-*`, `solar-energy`, `electric-energy-accumulators`) sin
  clave correcta dan `Unknown key` o nombres equivocados.

## Traducciones externas

Llegan por Crowdin o Pull Request usando `5dim_locale/locale/en.example/` como
plantilla. Si una traduccion parece vieja, se arregla antes el ingles y la
plantilla que el resto de idiomas.
