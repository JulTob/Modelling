# Cox07 · Agenda del coordinador del caso 3

La guía de GitHub de Asun Mayoral llama **coordinador** al organizador. El cargo rota en cada proyecto. El coordinador facilita que todos puedan explicar las cinco preguntas y conserva el registro de quién hizo cada análisis. Esta agenda es un borrador de trabajo en JulTob/Modelling. La bitácora oficial y la entrega corresponden al repositorio de equipo asignado por la profesora. [Guía de trabajo, §§5–10](https://github.com/asunmayoral/GLM/blob/1c004b9462a380044803dd110df760d3adf40780/evaluacion/GitHub/README_github_estudiante.md) · [Plantilla de bitácora](https://github.com/asunmayoral/GLM/blob/1c004b9462a380044803dd110df760d3adf40780/evaluacion/GitHub/bitacora.md)

## Pendientes del cargo según la guía

- [ ] **Inicio.** Confirmar accesos y miembros. Crear una sola vez el proyecto RStudio en el repositorio asignado, subir el archivo .Rproj y avisar al equipo para que sincronice. Registrar nombres, usuarios, roles y funciones.
- [ ] **Reparto.** Acordar un responsable y un nombre exacto de archivo por tarea. Dividir las tareas compartidas en archivos distintos. Designar a quien integre el artículo en informe.qmd.
- [ ] **Cada semana.** Convocar una puesta en común. Cada persona explica lo que hizo, la razón del método, los hallazgos y las dudas. Solo el coordinador actualiza bitacora.md, también las semanas sin avances. Añadir arriba el estado general, la tabla tarea/responsable/archivo/estado, la reunión, los acuerdos y las dificultades.
- [ ] **Bloqueos.** Si tras dos días la persona sigue bloqueada, consultar al equipo. Si nadie lo resuelve, registrarlo en la bitácora y avisar a la profesora por Google Chat o correo indicando equipo, archivo e intentos.
- [ ] **Antes de entregar.** Reunir al equipo para que cada miembro pueda defender el artículo completo. Verificar los análisis, renderizar desde cero con semilla y sessionInfo(), comprobar informe.qmd, informe.html, informe.pdf y presentacion.pdf, enlaces y push de todos.
- [ ] **Entrega y revisión.** Cerrar la bitácora con el bloque de entregables. Abrir un único issue por equipo en el repositorio oficial con la plantilla de §9.3. Copiar el cuerpo íntegro y el enlace en el bloque de cierre de la bitácora. Comprobar que cada integrante registra individualmente su coevaluación 360 confidencial. Todo el equipo consulta después los comentarios. [Secuencia oficial de entrega](https://asunmayoral.github.io/GLM/recursos.html#sec-entrega)

## Reparto propuesto para la próxima reunión

Completar los nombres y fechas en la reunión. Los hitos siguientes son una propuesta del equipo. En cada fila se espera una figura reproducible, una interpretación en unidades y una limitación. [Encargo y ruta P1–P5](https://asunmayoral.github.io/GLM/caso3/caso3_continuas_positivas.html#sec-u36)

| Pendiente | Evidencia que se comparte | Dependencia |
|---|---|---|
| ☐ P1 · Siniestros | Contrastar predictores de severidad, justificar enlace y diagnóstico, entregar estimaciones por perfil | Concordancia entre partes y fichas |
| ☐ P2 · Técnica | Comparar familias sobre los mismos partes, documentar retrans­formación, residuos y error en cola | Misma partición que P1 |
| ☐ P3 · Actuarial | Recuperar la tarifa aprobada en el caso 2, evaluar las tres primas por cliente y cartera y justificar discrepancias | Frecuencia anterior y severidad P1–P2 |
| ☐ P4 · Comercial | Contrastar factores ajustados por ficha, revisar niveles con poca evidencia y validar la credibilidad en años posteriores | Elegir y justificar una vía de P3 |
| ☐ P5 · Financiera | Documentar escenario de renovación, cinco fichas e intervalos de estimación y predicción | Tarifa P3 y correcciones P4 |
| ☐ Integración | Acordar hipótesis y criterios antes de elegir modelo; usar P3 como hilo del artículo; revisar reproducibilidad, limitaciones y defensa | Resultados y revisiones cruzadas |

[Abrir el laboratorio Cox07 en Colab](https://colab.research.google.com/github/JulTob/Modelling/blob/main/GLM/C3/Gu%C3%ADa_Caso3_Cox07.ipynb) · [Plantilla del artículo científico](https://github.com/asunmayoral/GLM/blob/1c004b9462a380044803dd110df760d3adf40780/evaluacion/plantillas/Plantilla_articulo_cientifico.qmd)
