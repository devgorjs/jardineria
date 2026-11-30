# Jardinería — Proyecto integrador

Proyecto académico de Bases de Datos II, desarrollado en el programa de Ingeniería de Software y Datos de la Institución Universitaria Digital de Antioquia.

Su propósito es integrar las cuatro evidencias de aprendizaje y preparar los datos de Jardinería para el análisis de ventas mediante un proceso ETL (extracción, transformación y carga), un modelo estrella y pruebas de calidad de datos.

**Tecnologías:** MySQL 8.0/8.4, MySQL Workbench, SQL, Git y GitHub.

## Actividades desarrolladas

| Actividad | Descripción | Informe |
| --- | --- | --- |
| EA1 — Modelo estrella | Diseño del modelo dimensional para el análisis de ventas. |
| EA2 — Staging | Creación de la base intermedia y extracción de datos. |
| EA3 — Proceso ETL | Transformación, carga del Data Mart y consultas analíticas. |
| EA4 — Proyecto integrador | Correcciones de EA2, integración del ETL y pruebas finales de calidad. |

Las entregas anteriores se conservan como evidencia de la evolución del proyecto. En EA4 se incorporaron las mejoras solicitadas en la retroalimentación: extracción sin filtros ni uniones, registro de la fecha de carga, uso de `TRUNCATE` y validación de los datos originales mediante perfilado, conteos y sumas de control.

## Arquitectura integrada

El flujo definitivo utiliza cuatro bases de datos: `jardineria` (origen), `jardineria_staging_raw` (Bronce), `jardineria_staging` (Plata) y `jardineria_datamart` (Oro). Las pruebas de calidad verifican las diferentes etapas del proceso.

## Estructura del repositorio

```text
Proyecto_Integrador_Jardineria_EA4/
├── 00_Base_Origen/
├── 01_Modelo_Estrella/
├── 02_Staging/
├── 03_Proceso_ETL/
├── 04_Proyecto_Integrador/
│   ├── 01_Correcciones_EA2/
│   ├── 02_Integracion_ETL/
│   ├── 03_Pruebas_Calidad_Datos/
│   ├── evidencias/
│   ├── backups/
│   └── EA4_Grupo#8_Integracionfinal.pdf
├── README.md
└── .gitignore
```

## Ejecución del proyecto

Para consultar la versión final, restaurar los cuatro respaldos de [EA4](04_Proyecto_Integrador/backups/) en MySQL, en el orden origen, Staging crudo, Staging y Data Mart. Los respaldos deben incluir estructura, datos, vistas y procedimientos almacenados cuando corresponda.

Para actualizar una instalación de EA3, ejecutar los scripts 01 al 04 de [correcciones](04_Proyecto_Integrador/01_Correcciones_EA2/) y luego el script 05 de [integración](04_Proyecto_Integrador/02_Integracion_ETL/). Después, ejecutar:

```sql
CALL jardineria_staging.sp_transformar_plata(TRUE);
CALL jardineria_datamart.sp_cargar_oro(TRUE);
```

Finalmente, ejecutar los dos [scripts de calidad](04_Proyecto_Integrador/03_Pruebas_Calidad_Datos/) y revisar los resultados. Generar respaldos antes de actualizar y detenerse ante cualquier error o validación no satisfactoria.

**Nota:** no volver a ejecutar el script histórico `01_Extraccion_Bronce.sql` después de la integración, pues reemplaza el procedimiento corregido. El script original del curso en `00_Base_Origen` utiliza sintaxis SQL Server; para MySQL se dispone del respaldo de origen.

## Resultados finales

| Indicador | Resultado |
| --- | ---: |
| Registros conservados en Staging crudo | 816 |
| Detalles de ventas válidos | 173 |
| Detalles excluidos y auditados | 145 |
| Pedidos distintos | 55 |
| Unidades vendidas | 4.679 |
| Importe de ventas (moneda no especificada) | 147.559 |
| Validaciones del Staging crudo | 28/28 |
| Pruebas de calidad del ETL | 18/18 |
| Comparaciones con EA3 | 12/12 |
| **Comprobaciones satisfactorias** | **58/58** |

Los indicadores evaluados de EA3 se mantuvieron después de las correcciones. Las comprobaciones satisfactorias no significan que el origen esté libre de problemas; los hallazgos se documentan en el informe de EA4.

[Consultar evidencias de ejecución](04_Proyecto_Integrador/evidencias/)

## Información académica

- **Asignatura:** Bases de Datos II.
- **Docente:** Carolina Marquez Narvaez.
- **Entrega final:** EA4 — Grupo 8.

Proyecto desarrollado con fines académicos.
