# Examen final: Visualización de datos en R

Examen de **código para completar**, en dos partes:

- **Parte A (7 puntos):** `examen_visualizacion_R.R`, un script de R con 13 preguntas que suben de dificultad en cuatro niveles.
- **Parte B (3 puntos):** `reporte_examen.qmd`, un reporte de Quarto con espacios fáciles de completar, para renderizar a html.

## Qué se entrega a los estudiantes

Solo estos tres archivos, descargables desde la página `examen.qmd` del sitio (a partir de la fecha del examen, definida en `_variables.yml`):

- `examen_visualizacion_R.R`
- `reporte_examen.qmd`
- `datos_examen.csv`: 120 muestras de café de Loja, Pichincha y Manabí, datos simulados para el examen.

Los estudiantes envían por correo **todo el proyecto en un zip** (`apellido_nombre.zip`), con `examen_apellido_nombre.R`, `reporte_apellido_nombre.qmd` y su html, hasta la fecha `fecha-entrega` de `_variables.yml`. Para la revisión automática, copia de cada zip el `.R` y el `.qmd` a `entregas/`. Las instrucciones para los estudiantes están en `examen.qmd`. Necesitan `{tidyverse}`, `{patchwork}` y `{tidyplots}` instalados (están en Recursos).

**No distribuyas la carpeta `clave/`.** Está en `.gitignore` para que no llegue a GitHub ni al sitio.

## Contenido y puntaje (10 puntos)

### Parte A: script de R (7 puntos)

| Pregunta | Nivel | Tema | Módulo | Puntos |
|:--|:--|:--|:--:|:--:|
| 1 | 1: un espacio por línea | Importar con `read_csv()`, `nrow()`, `ncol()` | 1 | 0.5 |
| 2 | 1 | Media, mediana y desviación estándar | 1 | 0.5 |
| 3 | 1 | `filter()` | 2 | 0.5 |
| 4 | 1 | `group_by()`, `summarise()`, `arrange(desc())` | 2 | 0.5 |
| 5 | 2: varias partes por línea | `mutate()` y valores faltantes | 1, 2 | 0.5 |
| 6 | 2 | `count()` y `pivot_wider()` | 2 | 0.5 |
| 7 | 2 | Barras de proporciones (`position = "fill"`) | 3 | 0.5 |
| 8 | 2 | Dispersión con color, rectas `lm` y paleta viridis, más una interpretación | 2, 3 | 0.75 |
| 9 | 2 | Diagramas de caja con etiquetas y tema, más una interpretación | 2, 3 | 0.75 |
| 10 | 3: escribir partes del código | Media y error estándar con `summarise()`, barras con `geom_errorbar()` | 3 | 0.5 |
| 11 | 3 | Histograma con facetas, título y tema, escrito completo, y `ggsave()` | 2, 3 | 0.75 |
| 12 | 4: código completo | Combinar dos gráficos con `{patchwork}` | 3 | 0.25 |
| 13 | 4 | Gráfico de medias con `{tidyplots}` | 3 | 0.5 |

### Parte B: reporte de Quarto (3 puntos)

| Componente | Puntos |
|:--|:--:|
| Se renderiza a html sin errores | 0.25 |
| Encabezado: título, autor y `echo: false` | 0.25 |
| html: `number-sections: true` y `embed-resources: true` | 0.25 |
| Fragmento `importar` con `message: false` | 0.25 |
| Código en línea: número de muestras y puntaje medio | 0.25 |
| Recuadro (`callout`) | 0.25 |
| Ecuación de la media | 0.25 |
| Figura con etiqueta `fig-`, título y referencia | 0.25 |
| Dos gráficos lado a lado (`layout-ncol: 2`) | 0.25 |
| Tabla con `kable()`, etiqueta `tbl-`, título y referencia | 0.25 |
| Sección con etiqueta `sec-` y referencia | 0.25 |
| Texto del reporte (frases y conclusiones) | 0.25 |

## Carpeta `clave/`

- `examen_resuelto.R` y `reporte_resuelto.qmd`: el examen completo, con respuestas de referencia.
- `clave.json`: valores esperados, estructura esperada de cada gráfico, puntaje por componente y criterios para las respuestas escritas.
- `valores_completos.json`: resultados de apoyo (útiles para retroalimentación).
- `revisar_examen.R`: la revisión automática.
- `prompt_revision_ia.md`: instrucciones para que un modelo de IA puntúe las respuestas escritas.

Los valores se calcularon fuera de R. Antes del examen, ejecuta una vez `clave/examen_resuelto.R` y comprueba que coincide con `clave.json`.

## Revisión automática

**9.25 puntos** los revisa un script de R; **0.75 puntos** (`r8_relacion`, `r9_provincia` y el texto del reporte) los revisa una IA (o tú) con una rúbrica.

Pon las entregas en `examen/entregas/` y, desde la carpeta `examen/`, ejecuta:

```bash
Rscript clave/revisar_examen.R entregas
```

El script:

- ejecuta cada script en una sesión de R separada, en una carpeta temporal con `datos/datos_examen.csv`, con un máximo de 180 segundos; si una línea da error, la anota y sigue;
- compara las tablas y valores con `clave.json`;
- en los gráficos, revisa la **estructura** del objeto `ggplot`: geometrías, estéticas, posición de las barras, escala de color, método de `geom_smooth()`, facetas, títulos y tema; también que `p12_figura` sea una figura de `{patchwork}` y `p13_grafico` un gráfico de `{tidyplots}` con al menos tres capas;
- comprueba que `resultados/acidez.png` exista y tenga unos 1890 píxeles de ancho (16 cm a 300 dpi);
- en el reporte, revisa el encabezado, las opciones de los fragmentos, el código en línea, el recuadro, la ecuación, las etiquetas `fig-`, `tbl-` y `sec-` con sus títulos y referencias, `layout-ncol` y, si Quarto está instalado, que se renderice a html.

Resultados en `examen/revision/` (en `.gitignore`):

| Archivo | Contenido |
|:--|:--|
| `notas_codigo.csv` | una fila por estudiante: nombre, puntos por pregunta, total automático y si conviene revisarla a mano |
| `detalle/estudiante_XX.txt` | retroalimentación componente por componente |
| `para_ia/estudiante_XX.json` | respuestas escritas, criterios y resultados correctos, **sin el nombre del estudiante** |

**Pruébalo antes del examen.** Copia `clave/examen_resuelto.R` y `clave/reporte_resuelto.qmd` a `entregas/` y ejecuta el script: debe dar 9.25 de 9.25 (9 si Quarto no está instalado). Luego prueba con la versión en blanco (`examen_visualizacion_R.R` y `reporte_examen.qmd`, renombrada como `reporte_visualizacion_R.qmd` para que se emparejen): debe dar casi 0. El script no se ha ejecutado todavía en R: si algo falla, pásame el mensaje y lo corrijo.

Nota: la pregunta 12 usa los gráficos de las preguntas 8 y 9. Si un estudiante falló esas preguntas, la 12 también puede fallar; revísala a mano en ese caso.

**Seguridad:** el script ejecuta código escrito por los estudiantes. Úsalo en una carpeta aparte, sin permisos de administrador, o mejor en un contenedor.

### Respuestas escritas y nota final

Para cada `para_ia/estudiante_XX.json`, un modelo de IA lee `clave/prompt_revision_ia.md` y devuelve los puntos y una retroalimentación corta, marcando los casos dudosos. Los archivos son anónimos; `notas_codigo.csv` guarda la correspondencia con los nombres.

Nota = `total_automatico` + puntos de las respuestas escritas. Revisa las entregas marcadas en `revisar_a_mano` y las respuestas marcadas `"revisar": true`, y firma la nota.
