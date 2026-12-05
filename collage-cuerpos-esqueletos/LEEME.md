# Collage cuerpos esqueletos

Detecta personas con MediaPipe y arma sobre cada una un esqueleto con piezas al azar de tus dibujos. Cada cuerpo conserva su combinación mientras está en cuadro.

## Las carpetas

```
dibujos/
  cabeza/      cráneo o cara completa
  torso/       costillas, columna, pelvis
  brazo/       húmero        (hombro → codo)
  antebrazo/   radio y cúbito (codo → muñeca)
  mano/                      (muñeca → punta de los dedos)
  femur/                     (cadera → rodilla)
  tibia/       tibia y peroné (rodilla → tobillo)
  pie/                       (tobillo → punta de los dedos)
  extra/       algo que flota sobre la cabeza (flor, corona…)
plantillas/    una guía por parte, para dibujar encima
```

Pon cada dibujo en la carpeta de su parte. El nombre del archivo no importa. Cuantos más dibujos haya en una carpeta, más variados salen los cadáveres. Los `*_ejemplo_*.png` son míos: bórralos cuando tengas los tuyos.

## Tamaños

El dibujo se estira para llenar su caja. Por eso **lo importante es la proporción del lienzo**. Puedes trabajar al doble de tamaño (por ejemplo 720 × 2400 en vez de 360 × 1200) si guardas la misma proporción.

| Parte | Lienzo (px) | Arriba del dibujo | Abajo del dibujo |
|---|---|---|---|
| cabeza | 1000 × 1200 | coronilla | mentón (nariz al 60 % del alto) |
| torso | 900 × 1200 | hombros a 100 px del borde | caderas a 100 px del borde |
| brazo | 360 × 1200 | hombro | codo |
| antebrazo | 360 × 1200 | codo | muñeca |
| mano | 600 × 1200 | muñeca | punta de los dedos |
| femur | 360 × 1200 | cadera | rodilla |
| tibia | 360 × 1200 | rodilla | tobillo |
| pie | 600 × 1200 | tobillo | punta de los dedos |
| extra | 1000 × 1000 | centrado | |

En los huesos, las articulaciones van a unos **55 px del borde de arriba y de abajo**, centradas. Todo va **vertical**, la página lo gira. Manos y pies: dibuja los del lado izquierdo. La página refleja los derechos (se puede desactivar).

## En Procreate

1. **Lienzo nuevo:** crea un lienzo personalizado con el tamaño de la tabla.
2. **Plantilla:** importa la de esa parte desde `plantillas/` como capa de referencia, con baja opacidad.
3. **Dibujo:** dibuja en una capa nueva y **oculta la plantilla y el fondo** antes de exportar.
4. **Exportar:** Compartir → **PNG**. Así queda con fondo transparente.

En Illustrator: mesa de trabajo del mismo tamaño, Exportar como PNG con fondo transparente.

## Subirlo a GitHub (repositorio nuevo)

1. **Crea el repositorio:** + → New repository → `collage-cuerpos-esqueletos`, Public → Create.
2. **Sube el contenido:** haz clic en **uploading an existing file** y arrastra **todo el contenido** de esta carpeta: `index.html`, `LEEME.md`, los `.bat` y las carpetas `dibujos` y `plantillas`. En Chrome o Edge las carpetas se suben con su estructura. Pulsa **Commit changes**.
3. **Activa la página:** Settings → Pages → Deploy from a branch → **main**, **/ (root)** → Save.
4. **Ábrela:** queda en `https://dylanmat7.github.io/collage-cuerpos-esqueletos/`.

### Agregar dibujos nuevos después

1. En el repositorio, entra a `dibujos`, luego a la carpeta de la parte (por ejemplo `mano`).
2. **Add file → Upload files**, arrastra los PNG y pulsa **Commit changes**.
3. En 1 o 2 minutos aparecen. En la página pulsa **↻ Recargar carpeta «dibujos»** o recarga.

Para borrar un dibujo: ábrelo en GitHub → menú **…** → **Delete file** → Commit.

## Otras formas de cargar dibujos

- **Usar imágenes del dispositivo:** para probar dibujos del iPad sin subirlos. El nombre del archivo debe decir la parte, por ejemplo `mano_02.png`.
- **En el computador:** `iniciar.bat` abre la página en `localhost` y también lee la carpeta `dibujos`.

## Ajustes

| Para… | Usa… |
|---|---|
| Otra combinación | **⚄ Sortear** (tecla S) |
| Ver dónde cae cada dibujo | **▭ Cajas** (tecla C) |
| Huesos más largos o que se solapen más | Largo huesos |
| Huesos más gruesos o finos | Grosor huesos |
| Gente acostada | **⤾ Rotar** (tecla R) |
| Fondo negro, solo dibujos | Desmarca "Mostrar video" |

## Si algo no sale

| Síntoma | Causa probable |
|---|---|
| "No encontré dibujos" | Las imágenes no están dentro de `dibujos/<parte>/`, o la página se abrió directamente desde el archivo |
| Un dibujo se ve aplastado o estirado | El lienzo no tiene la proporción de la tabla |
| Una pieza gira al revés | El dibujo no está vertical, con la articulación de arriba arriba |
| Los dibujos nuevos no aparecen | GitHub tarda 1 o 2 minutos → ↻ Recargar |
