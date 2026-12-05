# Analisis-glucosa_HbA1c
Análisis estadístico reproducible de glucosa y HbA1c


Proyecto academico de analisis estadistico
sobre la relacion entre glucosa basal y
hemoglobina glicosilada (HbA1c).

Los datos utilizados son simulados y
tienen finalidad exclusivamente academica.

## Objetivo

Evaluar la relacion estadistica entre
glucosa basal y HbA1c mediante correlacion
de Pearson y regresion lineal simple.

## Base de datos

Contiene 120 registros simulados y las
siguientes variables:

- ID
- Edad
- Sexo
- Glucosa
- HbA1c
- IMC

## Herramientas

- R
- RStudio
- R Markdown
- ggplot2
- knitr

## Reproduccion del analisis

1. Descargar o clonar el repositorio.
2. Abrir el archivo del proyecto RStudio.
3. Ejecutar scripts/01_crear_base.R.
4. Ejecutar scripts/02_analisis.R.
5. Generar el informe con:

rmarkdown::render("informe/informe.Rmd")

## Estructura

- datos/: base de datos simulada.
- scripts/: codigos de analisis.
- informe/: documento reproducible.
- figuras/: graficos y resultados.

## Consideraciones eticas

No se utilizaron datos de pacientes reales.
Los resultados no tienen finalidad diagnostica
ni representan evidencia clinica.

## Autoria

- Sanchez Ramos Angela Daniela
- Poma Mendoza Kiara Luana
