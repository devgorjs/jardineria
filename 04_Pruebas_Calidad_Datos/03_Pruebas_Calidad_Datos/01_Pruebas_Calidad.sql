-- EA4 | Jardinería | MySQL 8.0 / 8.4
-- P01-P16: cantidad de incumplimientos. P17-P18: diferencia monetaria absoluta.
-- Cada prueba aprueba si su resultado es cero. 
SET NAMES utf8mb4;

WITH pruebas AS (
    SELECT 'P01' AS Prueba, 'Completitud' AS Dimension_Calidad,
       'Productos: IDs faltantes o sobrantes en Bronce' AS Criterio,
       (SELECT COUNT(*) FROM jardineria.producto a LEFT JOIN jardineria_staging.stg_producto b ON a.ID_producto=b.ID_producto WHERE b.ID_producto IS NULL) +
       (SELECT COUNT(*) FROM jardineria_staging.stg_producto b LEFT JOIN jardineria.producto a ON a.ID_producto=b.ID_producto WHERE a.ID_producto IS NULL) AS Valor
    UNION ALL SELECT 'P02' AS Prueba, 'Completitud' AS Dimension_Calidad,
       'Clientes: IDs faltantes o sobrantes en Bronce' AS Criterio,
       (SELECT COUNT(*) FROM jardineria.cliente a LEFT JOIN jardineria_staging.stg_cliente b ON a.ID_cliente=b.ID_cliente WHERE b.ID_cliente IS NULL) +
       (SELECT COUNT(*) FROM jardineria_staging.stg_cliente b LEFT JOIN jardineria.cliente a ON a.ID_cliente=b.ID_cliente WHERE a.ID_cliente IS NULL) AS Valor
    UNION ALL SELECT 'P03' AS Prueba, 'Completitud' AS Dimension_Calidad,
       'Empleados: IDs faltantes o sobrantes en Bronce' AS Criterio,
       (SELECT COUNT(*) FROM jardineria.empleado a LEFT JOIN jardineria_staging.stg_vendedor b ON a.ID_empleado=b.ID_empleado WHERE b.ID_empleado IS NULL) +
       (SELECT COUNT(*) FROM jardineria_staging.stg_vendedor b LEFT JOIN jardineria.empleado a ON a.ID_empleado=b.ID_empleado WHERE a.ID_empleado IS NULL) AS Valor
    UNION ALL SELECT 'P04' AS Prueba, 'Completitud' AS Dimension_Calidad,
       'Detalles: IDs faltantes o sobrantes en Bronce' AS Criterio,
       (SELECT COUNT(*) FROM jardineria.detalle_pedido a LEFT JOIN jardineria_staging.stg_ventas_crudo b ON a.ID_detalle_pedido=b.ID_detalle_pedido WHERE b.ID_detalle_pedido IS NULL) +
       (SELECT COUNT(*) FROM jardineria_staging.stg_ventas_crudo b LEFT JOIN jardineria.detalle_pedido a ON a.ID_detalle_pedido=b.ID_detalle_pedido WHERE a.ID_detalle_pedido IS NULL) AS Valor
    UNION ALL SELECT 'P05' AS Prueba, 'Consistencia' AS Dimension_Calidad,
       'Detalle original distinto de Bronce' AS Criterio,
       (SELECT COUNT(*) FROM jardineria.detalle_pedido d
        JOIN jardineria_staging.stg_ventas_crudo b ON b.ID_detalle_pedido=d.ID_detalle_pedido
        LEFT JOIN jardineria.pedido p ON p.ID_pedido=d.ID_pedido
        LEFT JOIN jardineria.cliente c ON c.ID_cliente=p.ID_cliente
        WHERE NOT (b.ID_pedido <=> p.ID_pedido) OR NOT (b.ID_producto <=> d.ID_producto)
           OR NOT (b.ID_cliente <=> p.ID_cliente) OR NOT (b.ID_vendedor <=> c.ID_empleado_rep_ventas)
           OR NOT (b.Fecha_Pedido <=> p.fecha_pedido) OR NOT (b.Estado_Pedido <=> p.estado)
           OR NOT (b.Numero_Linea <=> d.numero_linea) OR NOT (b.Cantidad <=> d.cantidad)
           OR NOT (b.Precio_Unidad <=> d.precio_unidad)) AS Valor
    UNION ALL SELECT 'P06' AS Prueba, 'Completitud' AS Dimension_Calidad,
       'Detalle sin destino o con doble destino' AS Criterio,
       (SELECT COUNT(*) FROM jardineria_staging.stg_ventas_crudo b
        LEFT JOIN jardineria_staging.lim_ventas l ON l.ID_Detalle_NK=b.ID_detalle_pedido
        LEFT JOIN jardineria_staging.etl_rechazos r ON r.ID_detalle_pedido=b.ID_detalle_pedido
        WHERE (l.ID_Detalle_NK IS NULL AND r.ID_detalle_pedido IS NULL)
           OR (l.ID_Detalle_NK IS NOT NULL AND r.ID_detalle_pedido IS NOT NULL)) +
       (SELECT COUNT(*) FROM jardineria_staging.lim_ventas l LEFT JOIN jardineria_staging.stg_ventas_crudo b ON b.ID_detalle_pedido=l.ID_Detalle_NK WHERE b.ID_detalle_pedido IS NULL) +
       (SELECT COUNT(*) FROM jardineria_staging.etl_rechazos r LEFT JOIN jardineria_staging.stg_ventas_crudo b ON b.ID_detalle_pedido=r.ID_detalle_pedido WHERE b.ID_detalle_pedido IS NULL) AS Valor
    UNION ALL SELECT 'P07' AS Prueba, 'Validez' AS Dimension_Calidad,
       'Ventas en Plata sin estado entregado o con valores invalidos' AS Criterio,
       (SELECT COUNT(*) FROM jardineria_staging.lim_ventas l
        LEFT JOIN jardineria_staging.stg_ventas_crudo b ON b.ID_detalle_pedido=l.ID_Detalle_NK
        WHERE b.ID_detalle_pedido IS NULL OR b.Estado_Pedido IS NULL OR b.Estado_Pedido <> 'Entregado'
           OR l.Cantidad_Vendida IS NULL OR l.Cantidad_Vendida <= 0
           OR l.Precio_Unidad IS NULL OR l.Precio_Unidad <= 0 OR l.Fecha_Pedido IS NULL) AS Valor
    UNION ALL SELECT 'P08' AS Prueba, 'Unicidad' AS Dimension_Calidad,
       'Grupos de lineas comerciales repetidas en Plata' AS Criterio,
       (SELECT COUNT(*) FROM (
        SELECT b.ID_pedido,b.ID_producto,b.ID_cliente,b.ID_vendedor,b.Fecha_Pedido,b.Numero_Linea,b.Cantidad,b.Precio_Unidad
        FROM jardineria_staging.lim_ventas l JOIN jardineria_staging.stg_ventas_crudo b ON b.ID_detalle_pedido=l.ID_Detalle_NK
        GROUP BY b.ID_pedido,b.ID_producto,b.ID_cliente,b.ID_vendedor,b.Fecha_Pedido,b.Numero_Linea,b.Cantidad,b.Precio_Unidad
        HAVING COUNT(*)>1) duplicados) AS Valor
    UNION ALL SELECT 'P09' AS Prueba, 'Estandarizacion' AS Dimension_Calidad,
       'Nombres de productos vacios o con espacios extremos' AS Criterio,
       (SELECT COUNT(*) FROM jardineria_staging.lim_producto
        WHERE Nombre_Producto IS NULL OR CHAR_LENGTH(TRIM(Nombre_Producto))=0
           OR CHAR_LENGTH(Nombre_Producto)<>CHAR_LENGTH(TRIM(Nombre_Producto))) AS Valor
    UNION ALL SELECT 'P10' AS Prueba, 'Estandarizacion' AS Dimension_Calidad,
       'Paises conocidos que no fueron homologados' AS Criterio,
       (SELECT COUNT(*) FROM jardineria_staging.stg_cliente b JOIN jardineria_staging.lim_cliente l ON l.ID_cliente=b.ID_cliente
        JOIN jardineria_staging.cat_paises c ON TRIM(b.Pais)=c.pais_origen
        WHERE NOT (CAST(l.Pais AS BINARY) <=> CAST(c.pais_estandar AS BINARY))) +
       (SELECT COUNT(*) FROM jardineria_staging.stg_vendedor b JOIN jardineria_staging.lim_vendedor l ON l.ID_empleado=b.ID_empleado
        JOIN jardineria_staging.cat_paises c ON TRIM(b.Pais_Oficina)=c.pais_origen
        WHERE NOT (CAST(l.Pais_Oficina AS BINARY) <=> CAST(c.pais_estandar AS BINARY))) AS Valor
    UNION ALL SELECT 'P11' AS Prueba, 'Estandarizacion' AS Dimension_Calidad,
       'Categorias sin tilde en Plata' AS Criterio,
       (SELECT COUNT(*) FROM jardineria_staging.lim_producto
        WHERE CAST(Nombre_Categoria AS BINARY) IN (CAST('Herbaceas' AS BINARY),CAST('Aromaticas' AS BINARY))) AS Valor
    UNION ALL SELECT 'P12' AS Prueba, 'Validez' AS Dimension_Calidad,
       'Exclusiones sin motivo o monto incorrecto' AS Criterio,
       (SELECT COUNT(*) FROM jardineria_staging.etl_rechazos r JOIN jardineria_staging.stg_ventas_crudo b ON b.ID_detalle_pedido=r.ID_detalle_pedido
        WHERE r.Motivo_Rechazo IS NULL OR CHAR_LENGTH(TRIM(r.Motivo_Rechazo))=0
           OR NOT (r.Monto_Afectado <=> COALESCE(b.Cantidad*b.Precio_Unidad,0))) AS Valor
    UNION ALL SELECT 'P13' AS Prueba, 'Unicidad' AS Dimension_Calidad,
       'Detalles repetidos en Oro' AS Criterio,
       (SELECT COUNT(*) FROM (SELECT ID_Detalle_NK FROM jardineria_datamart.Fact_Ventas GROUP BY ID_Detalle_NK HAVING COUNT(*)>1) d) AS Valor
    UNION ALL SELECT 'P14' AS Prueba, 'Integridad' AS Dimension_Calidad,
       'Hechos sin dimensiones' AS Criterio,
       (SELECT COUNT(*) FROM jardineria_datamart.Fact_Ventas f
        LEFT JOIN jardineria_datamart.Dim_Producto p ON p.ID_Producto_SKey=f.ID_Producto_SKey
        LEFT JOIN jardineria_datamart.Dim_Cliente c ON c.ID_Cliente_SKey=f.ID_Cliente_SKey
        LEFT JOIN jardineria_datamart.Dim_Vendedor v ON v.ID_Vendedor_SKey=f.ID_Vendedor_SKey
        LEFT JOIN jardineria_datamart.Dim_Tiempo t ON t.ID_Tiempo_SKey=f.ID_Tiempo_SKey
        WHERE p.ID_Producto_SKey IS NULL OR c.ID_Cliente_SKey IS NULL OR v.ID_Vendedor_SKey IS NULL OR t.ID_Tiempo_SKey IS NULL) AS Valor
    UNION ALL SELECT 'P15' AS Prueba, 'Exactitud' AS Dimension_Calidad,
       'Medidas invalidas o mal calculadas en Oro' AS Criterio,
       (SELECT COUNT(*) FROM jardineria_datamart.Fact_Ventas WHERE Cantidad_Vendida IS NULL OR Cantidad_Vendida<=0
        OR Precio_Unidad IS NULL OR Precio_Unidad<=0 OR Monto_Total IS NULL OR Monto_Total<>Cantidad_Vendida*Precio_Unidad) AS Valor
    UNION ALL SELECT 'P16' AS Prueba, 'Consistencia' AS Dimension_Calidad,
       'Hechos faltantes, sobrantes o distintos de Plata' AS Criterio,
       (SELECT COUNT(*) FROM jardineria_staging.lim_ventas l
        LEFT JOIN jardineria_datamart.Fact_Ventas f ON f.ID_Detalle_NK=l.ID_Detalle_NK
        LEFT JOIN jardineria_datamart.Dim_Producto p ON p.ID_Producto_SKey=f.ID_Producto_SKey
        LEFT JOIN jardineria_datamart.Dim_Cliente c ON c.ID_Cliente_SKey=f.ID_Cliente_SKey
        LEFT JOIN jardineria_datamart.Dim_Vendedor v ON v.ID_Vendedor_SKey=f.ID_Vendedor_SKey
        LEFT JOIN jardineria_datamart.Dim_Tiempo t ON t.ID_Tiempo_SKey=f.ID_Tiempo_SKey
        WHERE f.ID_Detalle_NK IS NULL OR NOT (l.ID_Pedido_NK <=> f.ID_Pedido_NK)
          OR NOT (l.ID_Producto_NK <=> p.ID_Producto_NK) OR NOT (l.ID_Cliente_NK <=> c.ID_Cliente_NK)
          OR NOT (l.ID_Vendedor_NK <=> v.ID_Vendedor_NK) OR NOT (l.ID_Tiempo_SKey <=> t.ID_Tiempo_SKey)
          OR NOT (l.Fecha_Pedido <=> t.Fecha_Completa) OR NOT (l.Cantidad_Vendida <=> f.Cantidad_Vendida)
          OR NOT (l.Precio_Unidad <=> f.Precio_Unidad) OR NOT (l.Monto_Total <=> f.Monto_Total)) +
       (SELECT COUNT(*) FROM jardineria_datamart.Fact_Ventas f LEFT JOIN jardineria_staging.lim_ventas l ON l.ID_Detalle_NK=f.ID_Detalle_NK WHERE l.ID_Detalle_NK IS NULL) AS Valor
    UNION ALL SELECT 'P17' AS Prueba, 'Consistencia' AS Dimension_Calidad,
       'Diferencias en montos Bronce frente a Plata y auditoria' AS Criterio,
       ABS((SELECT COALESCE(SUM(Cantidad*Precio_Unidad),0) FROM jardineria_staging.stg_ventas_crudo)
       -(SELECT COALESCE(SUM(Monto_Total),0) FROM jardineria_staging.lim_ventas)
       -(SELECT COALESCE(SUM(Monto_Afectado),0) FROM jardineria_staging.etl_rechazos)) AS Valor
    UNION ALL SELECT 'P18' AS Prueba, 'Consistencia' AS Dimension_Calidad,
       'Diferencias en montos Plata frente a Oro' AS Criterio,
       ABS((SELECT COALESCE(SUM(Monto_Total),0) FROM jardineria_staging.lim_ventas)
       -(SELECT COALESCE(SUM(Monto_Total),0) FROM jardineria_datamart.Fact_Ventas)) AS Valor
)
SELECT Prueba, Dimension_Calidad, Criterio, Valor AS Incumplimiento,
       CASE WHEN Valor=0 THEN 'APROBADA' ELSE 'NO APROBADA' END AS Resultado
FROM pruebas ORDER BY Prueba;
