-- EA4 | Comparación con los resultados documentados en EA3.
-- Referencias válidas para el conjunto histórico sin modificaciones.
-- Si el origen cambió, una diferencia no implica necesariamente mala calidad.
WITH referencia AS (
    SELECT 'Productos en Bronce' AS Indicador, (SELECT COUNT(*) FROM jardineria_staging.stg_producto) AS Observado, 276 AS Referencia
    UNION ALL SELECT 'Clientes en Bronce' AS Indicador, (SELECT COUNT(*) FROM jardineria_staging.stg_cliente) AS Observado, 36 AS Referencia
    UNION ALL SELECT 'Empleados en Bronce' AS Indicador, (SELECT COUNT(*) FROM jardineria_staging.stg_vendedor) AS Observado, 31 AS Referencia
    UNION ALL SELECT 'Detalles en Bronce' AS Indicador, (SELECT COUNT(*) FROM jardineria_staging.stg_ventas_crudo) AS Observado, 318 AS Referencia
    UNION ALL SELECT 'Detalles entregados antes de limpieza' AS Indicador, (SELECT COUNT(*) FROM jardineria_staging.stg_ventas) AS Observado, 174 AS Referencia
    UNION ALL SELECT 'Detalles en Plata' AS Indicador, (SELECT COUNT(*) FROM jardineria_staging.lim_ventas) AS Observado, 173 AS Referencia
    UNION ALL SELECT 'Exclusiones en auditoria' AS Indicador, (SELECT COUNT(*) FROM jardineria_staging.etl_rechazos) AS Observado, 145 AS Referencia
    UNION ALL SELECT 'Duplicados excluidos' AS Indicador, (SELECT COUNT(*) FROM jardineria_staging.etl_rechazos WHERE Motivo_Rechazo='Detalle duplicado exacto') AS Observado, 1 AS Referencia
    UNION ALL SELECT 'Detalles en Oro' AS Indicador, (SELECT COUNT(*) FROM jardineria_datamart.Fact_Ventas) AS Observado, 173 AS Referencia
    UNION ALL SELECT 'Pedidos distintos' AS Indicador, (SELECT COUNT(DISTINCT ID_Pedido_NK) FROM jardineria_datamart.Fact_Ventas) AS Observado, 55 AS Referencia
    UNION ALL SELECT 'Unidades vendidas' AS Indicador, (SELECT COALESCE(SUM(Cantidad_Vendida),0) FROM jardineria_datamart.Fact_Ventas) AS Observado, 4679 AS Referencia
    UNION ALL SELECT 'Importe de ventas' AS Indicador, (SELECT COALESCE(SUM(Monto_Total),0) FROM jardineria_datamart.Fact_Ventas) AS Observado, 147559 AS Referencia
)
SELECT Indicador, Observado, Referencia,
       CASE WHEN Observado=Referencia THEN 'COINCIDE' ELSE 'REVISAR' END AS Resultado
FROM referencia;
