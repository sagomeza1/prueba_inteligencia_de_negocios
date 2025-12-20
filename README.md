# Prueba Técnica – Analista senior de inteligencia de Negocios y Analítica

## Introducción

Una empresa del sector tecnológico especializada en soluciones para entidades financieras solicita a su **Analista Senior de Inteligencia de Negocios y Analítica** desarrollar un análisis integral sobre las transacciones interbancarias realizadas por varias entidades durante el año 2025. El objetivo principal es consolidar, transformar y analizar la información para generar indicadores clave que permitan soportar la toma de decisiones estratégicas.

## Parte 1: Python/SQL

Instrucciones para el tratamiento del dataset:

1. En el archivo 'TX', unifica las bases contenidas en las hojas numeradas del 1 al 12, correspondientes a las transacciones realizadas durante el año 2025.

2. Considera las siguientes reglas para interpretar la columna Id_TX:

    - Primeros 6 dígitos: Fecha de la transacción en formato `ddmmaa`.
    - Dígito 7: Identificador de la entidad originadora. 
    - Dígito 8: Identificador de la entidad receptora. 
    - Dígito 9: Clase de transacción. 
    - Si el `Id_TX` tiene 9 dígitos, la transacción es Exitosa. 
    - Si tiene 10 dígitos, la transacción es Rechazada y el dígito 10 indica el motivo de rechazo.

3. La columna Valor indica el monto en COP.

4. Genera un dataset llamado `TX_2025` con la estructura especificada de la siguiente tabla. Para esto usa el archivo 'bases anexas' para completar el dataset con la información de entidades, clases y motivos.

    **Estructura Dataset:**

    | Campo | Descripción |
    |-------|-------------|
    |Fecha | Formato dd/mm/aaaa |
    |Id_entidad_origen | Id de la entidad originadora |
    |Entidad_origen | Nombre de la entidad originadora |
    |Id_entidad_destino | Id de la entidad receptora |
    |Entidad_destino | Nombre de la entidad receptora |
    |Id_clase_tx | Id de la clase de transacción |
    |Clase_tx | Nombre de la clase de transacción |
    |Id_estado_tx | Id del estado de la transacción |
    |Estado_tx | Estado (Exitosa / Rechazada) |
    |Id_motivo_rechazo | Id del motivo de rechazo |
    |Motivo_rechazo | Descripción del motivo |
    |Valor_COP | Monto en COP |


5. A partir del dataset `TRM` construye una nueva base que tenga todos los días de 2025 con su respectiva TRM. Si falta el dato para un día, asigna el valor del último día con registro. Guarda el resultado como `TRM_TX`.

## Parte 2: Power BI

Instrucciones:

1. Carga los dataset `TX_2025`, `TRM_TX` y otros que consideres necesarios en Power BI. Diseña un modelo de datos que permita responder dinámicamente mediante medidas DAX, segmentaciones, filtros y visualizaciones. 
2. Construye las siguientes medias con DAX: 

    Medidas: 
    - Número total de transacciones.
    - Número total de transacciones Exitosas.
    - % de transacciones Exitosas respecto al total de transacciones.
    - Número total de transacciones Rechazadas.
    - % de transacciones Rechazadas respecto al total de transacciones.
    - Número de transacciones acumuladas mes a mes.
    - % de transacciones acumuladas mes a mes.
    - Pareto de motivos de rechazo.
    - Total de las transacciones en COP.
    - Total de las transacciones en USD.

3. Diseña un tablero interactivo que incluya gráficas, tablas, textos, filtros y segmentaciones por entidad. Ten en cuenta que cuando se filtre una entidad, el diseño del tablero debe cambiar a los colores o logos representativos de cada una, esto debe ser dinámico (optimice el uso de hojas en el reporte - no deberían ser más de 3). 

    *El tablero debe ser útil para Alta Dirección y Entidades bancarias.

## Parte 3: Presentación Ejecutiva

Elabora una presentación para la alta dirección con los resultados del análisis. Responde a la pregunta: **¿Cómo podemos lograr que las entidades del Grupo Aval mejoren el número y monto de transacciones recibidas?**. Incluye insights, recomendaciones y visualizaciones clave del dashboard. Se valorará altamente la implementación de análisis avanzados o modelos de machine learning para sustentar las recomendaciones.

## Entrega

- Código fuente (Python/SQL) 
- Archivo Power BI (.pbix) 
- Presentación ejecutiva (formato PPT o PDF) 
- Soportes del desarrollo de la prueba (dataset, videos, documentación, etc.) 