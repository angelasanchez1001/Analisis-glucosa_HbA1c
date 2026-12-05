Análisis de glucosa basal y HbA1c

I. Descripcion

Proyecto académico de análisis estadístico
sobre la relación entre glucosa basal y
hemoglobina glicosilada (HbA1c).

Los datos utilizados son simulados y
tienen finalidad exclusivamente académica.

II. Objetivo

Evaluar la relación estadística entre
glucosa basal y HbA1c mediante correlación
de Pearson y regresión lineal simple.

III. Base de datos

Contiene 120 registros simulados y las
siguientes variables:

- ID
- Edad
- Sexo
- Glucosa
- HbA1c
- IMC

IV. Herramientas

- R
- RStudio
- R Markdown
- ggplot2
- knitr

V. Reproducción del análisis

1. Descargar o clonar el repositorio.
2. Abrir el archivo del proyecto RStudio.
3. Ejecutar scripts/01_crear_base.R.
4. Ejecutar scripts/02_analisis.R.
5. Generar el informe con:

rmarkdown::render("informe/informe.Rmd")

VI. Estructura

- datos/: base de datos simulada.
- scripts/: códigos de análisis.
- informe/: documento reproducible.
- figuras/: gráficos y resultados.

VII. Consideraciones éticas

No se utilizaron datos de pacientes reales.
Los resultados no tienen finalidad diagnóstica
ni representan evidencia clínica.

VIII. Autoría

Proyecto académico de las estudiantes de Tecnología Médica:
- Sánchez Ramos Angela Daniela
- Poma Mendoza Kiara Luana
