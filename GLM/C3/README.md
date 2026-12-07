# Caso 3 de Cox07 · Taller de escritura y análisis

[![Abrir la guía en Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/JulTob/Modelling/blob/main/GLM/C3/Gu%C3%ADa_Caso3_Cox07.ipynb) **Guía de estudio y laboratorio del Caso 3.** GitHub no muestra el cuaderno en su visor porque pesa demasiado: ábrelo con este botón y elige un entorno R.

Puedes trabajar en Codex desde esta carpeta. Edita [el artículo](informe.qmd) para cambiar el texto, las tablas y las figuras. Edita [el análisis](R/analisis.R) para cambiar la preparación de datos o la fórmula del modelo. El documento llama al script en cada renderizado. El archivo [Cox07.Rproj](Cox07.Rproj) permite abrir la misma carpeta en RStudio.

**Para leer el borrador**, abre [el PDF](informe.pdf) en GitHub o descarga [el HTML](informe.html) y ábrelo en tu navegador. El HTML incorpora la figura y permite desplegar el código. El [laboratorio de Colab](https://colab.research.google.com/github/JulTob/Modelling/blob/main/GLM/C3/Gu%C3%ADa_Caso3_Cox07.ipynb) conserva los controles interactivos de P1–P5. El reparto de responsabilidades está en [la agenda](Organizacion_Cox07.md).

## Qué tomamos de los proyectos anteriores

| Referencia | Cómo se aplica aquí |
|---|---|
| [Caso 1 de Cox07](../C1/Caso1_Cox07.ipynb) | Separamos interpretación y evaluación. La figura de calibración usa pólizas reservadas para confrontar costes observados y estimados. |
| [Caso 2 de Cox07](../C2/Caso2_Cox07.ipynb) | Conservamos la exposición por póliza-año. El artículo enlaza la frecuencia del caso 2 con el coste por parte de P1. La guía fija la frecuencia como pide la unidad 3.3: binomial negativa sobre `n_partes_anual` con `offset(log(expo_anual))`. |
| [Plantilla de artículo del curso](https://github.com/asunmayoral/GLM/blob/1c004b9462a380044803dd110df760d3adf40780/evaluacion/plantillas/Plantilla_articulo_cientifico.qmd) | Usamos su estructura de investigación y el anexo reproducible. P1 incluye un ejemplo ejecutable. P2–P5 contienen preguntas de trabajo que irá desarrollando cada responsable. |

## Trabajar en la terminal de Codex

Desde el entorno cloud preparado, inicializa la terminal una vez por sesión:

```bash
cd /workspace/Modelling/GLM/C3
export XDG_CACHE_HOME=/workspace/.modelling-tools/cache
export XDG_DATA_HOME=/workspace/.modelling-tools/data
export XDG_CONFIG_HOME=/workspace/.modelling-tools/config
export MAMBA_ROOT_PREFIX=/workspace/.modelling-tools/mamba
export CURL_CA_BUNDLE=/etc/ssl/certs/ca-certificates.crt
eval "$(/workspace/.modelling-tools/bin/micromamba shell hook -s bash)"
micromamba activate /workspace/.modelling-tools/env
# Si has restaurado la versión del entorno anterior a este proyecto:
command -v quarto >/dev/null || micromamba install -y -c conda-forge quarto
export QUARTO_DENO_DOM="$CONDA_PREFIX/lib/deno_dom.so"
```

En otra máquina con Conda, sitúate en GLM/C3, ejecuta `conda env create -f environment.yml` y después `conda activate cox07`. Los datos se leen de una revisión fija del repositorio del curso y requieren acceso a raw.githubusercontent.com.

```bash
Rscript R/analisis.R                 # Ejecutar el modelo sin generar el informe
quarto render informe.qmd --to html  # Regenerar el documento de lectura
quarto render informe.qmd --to typst # Regenerar el PDF
```

Para probar una edición, cambia en la figura del .qmd la agrupación de `tipo_vehiculo` a `zona_circulacion`, tanto en la fórmula de aggregate como en las etiquetas de text. Renderiza de nuevo y comprueba si el mayor desajuste aparece en una zona concreta. Si cambias el modelo en el .R, compara el error en euros manteniendo la misma semilla y reserva.

Para trabajar en paralelo, conservad un responsable de integración para informe.qmd. Cada analista puede escribir su parte en su archivo Quarto o R acordado en la bitácora. Estas vistas son borradores en el repositorio personal.
