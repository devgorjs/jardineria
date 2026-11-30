-- EA3 Jardinería | ETL | MySQL 8.0 / 8.4
-- 04. Validación y reconciliación
-- Solo lectura.
SET NAMES utf8mb4;

USE jardineria_datamart;
-- Reconciliación: las cuatro diferencias deben ser 0
WITH b AS (SELECT COUNT(*) n, COALESCE(SUM(Cantidad*Precio_Unidad),0) m FROM jardineria_staging.stg_ventas_crudo),
     p AS (SELECT COUNT(*) n, COALESCE(SUM(Monto_Total),0) m FROM jardineria_staging.lim_ventas),
     o AS (SELECT COUNT(*) n, COALESCE(SUM(Monto_Total),0) m FROM Fact_Ventas),
     r AS (SELECT COUNT(*) n, COALESCE(SUM(Monto_Afectado),0) m FROM jardineria_staging.etl_rechazos)
SELECT b.n AS Lineas_Bronce, p.n AS Lineas_Plata, o.n AS Lineas_Oro, r.n AS Lineas_Rechazos,
       b.m AS Monto_Bronce, p.m AS Monto_Plata, o.m AS Monto_Oro, r.m AS Monto_Rechazos,
       CAST(b.n AS SIGNED)-CAST(p.n AS SIGNED)-CAST(r.n AS SIGNED) AS Dif_Filas_Bronce,
       b.m-p.m-r.m AS Dif_Monto_Bronce,
       CAST(p.n AS SIGNED)-CAST(o.n AS SIGNED) AS Dif_Filas_Plata_Oro,
       p.m-o.m AS Dif_Monto_Plata_Oro
FROM b CROSS JOIN p CROSS JOIN o CROSS JOIN r;

-- Sin duplicados ni hechos sin dimensión (ambas consultas: cero filas)
SELECT ID_Detalle_NK, COUNT(*) AS Repeticiones FROM Fact_Ventas
GROUP BY ID_Detalle_NK HAVING COUNT(*) > 1;
SELECT f.ID_Detalle_NK FROM Fact_Ventas f
LEFT JOIN Dim_Producto p ON f.ID_Producto_SKey=p.ID_Producto_SKey
LEFT JOIN Dim_Cliente c ON f.ID_Cliente_SKey=c.ID_Cliente_SKey
LEFT JOIN Dim_Vendedor v ON f.ID_Vendedor_SKey=v.ID_Vendedor_SKey
LEFT JOIN Dim_Tiempo t ON f.ID_Tiempo_SKey=t.ID_Tiempo_SKey
WHERE p.ID_Producto_SKey IS NULL OR c.ID_Cliente_SKey IS NULL
   OR v.ID_Vendedor_SKey IS NULL OR t.ID_Tiempo_SKey IS NULL;
