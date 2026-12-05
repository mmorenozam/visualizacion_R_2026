# =============================================================================
#  EXAMEN FINAL: Visualización de datos en R (UCE 2026)
#  Parte A: este script (7 puntos) · Parte B: reporte_examen.qmd (3 puntos)
#  Valor: 60% de la nota final
# =============================================================================
#
#  Nombre completo: ____
#  Correo:          ____
#
#  INSTRUCCIONES
#  1. Copia en tu proyecto de R del curso: este script y reporte_examen.qmd en
#     la carpeta del proyecto, y "datos_examen.csv" en la carpeta datos/.
#  2. Las preguntas van de más fáciles a más difíciles:
#       Nivel 1 (preguntas 1 a 4):   reemplaza cada ____ por una palabra o valor.
#       Nivel 2 (preguntas 5 a 9):   completa varias partes de cada línea.
#       Nivel 3 (preguntas 10 y 11): escribe tú partes del código.
#       Nivel 4 (preguntas 12 y 13): escribe tú el código completo.
#  3. NO cambies los nombres de los objetos que empiezan con p1_, p2_, ...,
#     r8_, r9_, ni el de la tabla cafe. La revisión busca exactamente esos
#     nombres.
#  4. Las respuestas escritas (r8_, r9_) van entre comillas, en una o dos frases.
#  5. Antes de entregar, reinicia R (Session > Restart R) y ejecuta TODO el
#     script con el botón "Source". Si aparece un error, el script no corre
#     completo y las preguntas siguientes no se pueden revisar.
#  6. Entrega este archivo y reporte_examen.qmd, con tu nombre:
#     examen_apellido_nombre.R y reporte_apellido_nombre.qmd
#
#  LOS DATOS
#  "datos_examen.csv": 120 muestras de café de tres provincias del Ecuador.
#    muestra      : número de la muestra
#    provincia    : Loja, Manabi, Pichincha
#    variedad     : Caturra, Sarchimor, Typica
#    altitud_m    : altitud de la finca (m s. n. m.)
#    puntaje_taza : puntaje de calidad en taza (escala SCA, sobre 100)
#    acidez       : puntaje de acidez (de 1 a 10)
#    humedad      : humedad del grano (%); faltan algunos valores
#  Los datos son simulados para este examen.
# =============================================================================

library(tidyverse)
library(patchwork)
library(tidyplots)


# =============================================================================
#  NIVEL 1. Reemplaza cada ____ por una palabra o un valor.
# =============================================================================


# -----------------------------------------------------------------------------
# PREGUNTA 1 (0.5 puntos). Importar).
# Importa el archivo con read_csv() y guarda el número de filas y de columnas.
# -----------------------------------------------------------------------------

cafe <- read_csv("____")
cafe

p1_n_filas    <- ____(cafe)
p1_n_columnas <- ____(cafe)


# -----------------------------------------------------------------------------
# PREGUNTA 2 (0.5 puntos). Estadísticos básicos).
# Calcula la media, la mediana y la desviación estándar del puntaje en taza.
# -----------------------------------------------------------------------------

p2_media   <- mean(cafe$____)
p2_mediana <- ____(cafe$puntaje_taza)
p2_de      <- ____(cafe$puntaje_taza)


# -----------------------------------------------------------------------------
# PREGUNTA 3 (0.5 puntos). Filtrar).
# ¿Cuántas muestras de Loja vienen de fincas a más de 1500 m?
# -----------------------------------------------------------------------------

p3_loja_altas <- cafe %>%
  filter(provincia == "____", altitud_m ____ 1500) %>%
  nrow()


# -----------------------------------------------------------------------------
# PREGUNTA 4 (0.5 puntos). Resumir por grupos).
# Para cada provincia: número de muestras, puntaje medio y su desviación
# estándar, ordenado del puntaje medio más alto al más bajo.
# -----------------------------------------------------------------------------

p4_resumen <- cafe %>%
  group_by(____) %>%
  summarise(n = n(),
            puntaje_medio = mean(puntaje_taza),
            puntaje_de = ____(puntaje_taza)) %>%
  arrange(____(puntaje_medio))
p4_resumen


# =============================================================================
#  NIVEL 2. Completa varias partes de cada línea.
# =============================================================================


# -----------------------------------------------------------------------------
# PREGUNTA 5 (0.5 puntos). Crear columnas y valores faltantes).
# a) Crea la columna altitud_km (altitud en kilómetros).
# b) Cuenta cuántos valores faltan en humedad.
# c) Calcula la humedad media por variedad, ignorando los valores faltantes.
# -----------------------------------------------------------------------------

cafe <- cafe %>%
  mutate(altitud_km = ____ / ____)

p5_n_faltantes <- sum(____(cafe$humedad))

p5_humedad <- cafe %>%
  group_by(____) %>%
  summarise(humedad_media = mean(humedad, ____))
p5_humedad


# -----------------------------------------------------------------------------
# PREGUNTA 6 (0.5 puntos). De largo a ancho).
# Cuenta las muestras por provincia y variedad, y pasa la tabla a formato
# ancho: una fila por provincia y una columna por variedad (con 0 donde no hay).
# -----------------------------------------------------------------------------

p6_ancho <- cafe %>%
  count(____, ____) %>%
  pivot_wider(names_from = ____, values_from = ____, values_fill = 0)
p6_ancho


# -----------------------------------------------------------------------------
# PREGUNTA 7 (0.5 puntos). Barras de proporciones).
# Gráfico de barras con una barra por provincia, dividida por variedad, en
# proporciones (cada barra llega a 1).
# -----------------------------------------------------------------------------

p7_grafico <- ggplot(cafe, aes(x = ____, fill = ____)) +
  geom_bar(position = "____") +
  labs(y = "Proporción")
p7_grafico


# -----------------------------------------------------------------------------
# PREGUNTA 8 (0.75 puntos). Relación entre dos variables numéricas).
# Gráfico de dispersión de altitud_m (eje x) y puntaje_taza (eje y), coloreado
# por variedad, con una recta de regresión ("lm") por variedad, sin la banda
# de confianza, y con la paleta viridis para el color.
# Luego describe la relación en r8_relacion.
# -----------------------------------------------------------------------------

p8_grafico <- ggplot(cafe, aes(x = ____, y = ____, color = ____)) +
  geom_____() +
  geom_smooth(method = "____", se = ____) +
  scale_color_____()
p8_grafico

r8_relacion <- "____"


# -----------------------------------------------------------------------------
# PREGUNTA 9 (0.75 puntos). Comparar grupos).
# Diagramas de caja del puntaje en taza por provincia, con los títulos de los
# ejes en español y el tema theme_bw(). Luego indica en r9_provincia qué
# provincia tiene los puntajes más bajos y una posible razón, a la vista de la
# pregunta 8.
# -----------------------------------------------------------------------------

p9_grafico <- ggplot(cafe, aes(x = ____, y = ____)) +
  geom_____() +
  labs(x = "____", y = "____") +
  theme_____()
p9_grafico

r9_provincia <- "____"


# =============================================================================
#  NIVEL 3. Escribe tú partes del código.
# =============================================================================


# -----------------------------------------------------------------------------
# PREGUNTA 10 (0.5 puntos). Una figura con estadísticos).
# a) Completa summarise() para calcular, por variedad, la media del puntaje
#    (columna media) y su error estándar (columna ee = sd / raíz de n).
# b) Grafica las medias con geom_col() y barras de error de ± un error
#    estándar: completa los aes() de geom_errorbar().
# -----------------------------------------------------------------------------

p10_resumen <- cafe %>%
  group_by(variedad) %>%
  summarise(____)
p10_resumen

p10_grafico <- ggplot(p10_resumen, aes(x = variedad, y = media)) +
  geom_col() +
  geom_errorbar(aes(____), width = 0.2)
p10_grafico


# -----------------------------------------------------------------------------
# PREGUNTA 11 (0.75 puntos). Facetas, formato y exportar).
# Escribe el código de un histograma de la acidez (binwidth = 0.5) con:
#   - un panel por provincia (facet_wrap),
#   - un título (labs),
#   - el tema theme_minimal().
# Luego guárdalo con ggsave() en "resultados/acidez.png", de 16 x 10 cm y
# 300 dpi.
# -----------------------------------------------------------------------------

p11_grafico <- ____
p11_grafico

dir.create("resultados", showWarnings = FALSE)
# Escribe aquí la línea con ggsave():


# =============================================================================
#  NIVEL 4. Escribe tú el código completo.
# =============================================================================


# -----------------------------------------------------------------------------
# PREGUNTA 12 (0.25 puntos). Combinar gráficos).
# Con {patchwork}, combina p8_grafico y p9_grafico lado a lado en una sola
# figura, con las letras A y B. Guárdala en p12_figura.
# -----------------------------------------------------------------------------

p12_figura <- ____
p12_figura


# -----------------------------------------------------------------------------
# PREGUNTA 13 (0.5 puntos). Un gráfico con {tidyplots}).
# Con {tidyplots}, dibuja el puntaje en taza por provincia (x = provincia,
# y = puntaje_taza, color = provincia) con la media como barras, su error
# estándar y los puntos de cada muestra. Guárdalo en p13_grafico.
# -----------------------------------------------------------------------------

p13_grafico <- ____
p13_grafico


# =============================================================================
#  FIN DE LA PARTE A. Reinicia R, ejecuta todo con "Source" y sigue con
#  reporte_examen.qmd (Parte B).
# =============================================================================
