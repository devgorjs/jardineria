-- EA3 Jardinería | ETL | MySQL 8.0 / 8.4
-- 05. Consultas analíticas
-- Solo lectura.
SET NAMES utf8mb4;

USE jardineria_datamart;
-- 5. Consultas analíticas
-- 1. Producto más vendido (por unidades físicas)
SELECT p.Codigo_Producto, p.Nombre_Producto, p.Nombre_Categoria,
       SUM(f.Cantidad_Vendida) AS Total_Unidades, SUM(f.Monto_Total) AS Monto_Total
FROM Fact_Ventas f
JOIN Dim_Producto p ON f.ID_Producto_SKey = p.ID_Producto_SKey
GROUP BY p.ID_Producto_SKey, p.Codigo_Producto, p.Nombre_Producto, p.Nombre_Categoria
ORDER BY Total_Unidades DESC
LIMIT 5;

-- 2. Categoría con mayor variedad de productos
SELECT Nombre_Categoria, COUNT(*) AS Total_Productos
FROM Dim_Producto
GROUP BY Nombre_Categoria
ORDER BY Total_Productos DESC;

-- 3. Año con mayores ventas (incluyendo conteo de pedidos únicos)
SELECT t.Anio, COUNT(DISTINCT f.ID_Pedido_NK) AS Total_Pedidos,
       SUM(f.Cantidad_Vendida) AS Total_Unidades, SUM(f.Monto_Total) AS Monto_Total
FROM Fact_Ventas f
JOIN Dim_Tiempo t ON f.ID_Tiempo_SKey = t.ID_Tiempo_SKey
GROUP BY t.Anio
ORDER BY Monto_Total DESC;

-- 4. Desempeño comercial por vendedor (nueva dimensión)
SELECT v.Nombre_Vendedor, v.Ciudad_Oficina, v.Pais_Oficina,
       COUNT(DISTINCT f.ID_Pedido_NK) AS Pedidos_Atendidos,
       SUM(f.Cantidad_Vendida) AS Unidades_Vendidas,
       SUM(f.Monto_Total) AS Total_Vendido
FROM Fact_Ventas f
JOIN Dim_Vendedor v ON f.ID_Vendedor_SKey = v.ID_Vendedor_SKey
GROUP BY v.ID_Vendedor_SKey, v.Nombre_Vendedor, v.Ciudad_Oficina, v.Pais_Oficina
ORDER BY Total_Vendido DESC
LIMIT 5;

-- 5. Análisis OLAP con CTE (WITH), RANK() y funciones de ventana (participación anual y acumulado histórico)
WITH Ventas_Anuales_Vendedor AS (
    SELECT
        t.Anio,
        v.ID_Vendedor_SKey,
        v.Nombre_Vendedor,
        v.Ciudad_Oficina,
        v.Pais_Oficina,
        COUNT(DISTINCT f.ID_Pedido_NK) AS Pedidos_Atendidos,
        SUM(f.Cantidad_Vendida) AS Unidades_Vendidas,
        SUM(f.Monto_Total) AS Total_Vendido
    FROM Fact_Ventas f
    JOIN Dim_Tiempo t ON f.ID_Tiempo_SKey = t.ID_Tiempo_SKey
    JOIN Dim_Vendedor v ON f.ID_Vendedor_SKey = v.ID_Vendedor_SKey
    GROUP BY t.Anio, v.ID_Vendedor_SKey, v.Nombre_Vendedor, v.Ciudad_Oficina, v.Pais_Oficina
)
SELECT
    Anio,
    RANK() OVER (PARTITION BY Anio ORDER BY Total_Vendido DESC) AS Ranking_Anual,
    Nombre_Vendedor,
    Ciudad_Oficina,
    Pedidos_Atendidos,
    Total_Vendido,
    ROUND(Total_Vendido * 100.0 / SUM(Total_Vendido) OVER (PARTITION BY Anio), 2) AS Participacion_Anual_Pct,
    SUM(Total_Vendido) OVER (PARTITION BY ID_Vendedor_SKey ORDER BY Anio) AS Acumulado_Historico_Vendedor
FROM Ventas_Anuales_Vendedor
ORDER BY Anio DESC, Ranking_Anual ASC;

-- 6. Subtotales jerárquicos por Año y Categoría con WITH ROLLUP
SELECT
    IF(GROUPING(t.Anio) = 1, 'TOTAL GENERAL', CAST(t.Anio AS CHAR)) AS Anio,
    IF(GROUPING(p.Nombre_Categoria) = 1, 'Subtotal Anual / General', p.Nombre_Categoria) AS Categoria,
    COUNT(DISTINCT f.ID_Pedido_NK) AS Pedidos_Unicos,
    SUM(f.Cantidad_Vendida) AS Unidades_Vendidas,
    SUM(f.Monto_Total) AS Monto_Total
FROM Fact_Ventas f
JOIN Dim_Tiempo t ON f.ID_Tiempo_SKey = t.ID_Tiempo_SKey
JOIN Dim_Producto p ON f.ID_Producto_SKey = p.ID_Producto_SKey
GROUP BY t.Anio, p.Nombre_Categoria WITH ROLLUP;

-- 7. Producto con mayores ingresos (no rentabilidad)
SELECT p.Codigo_Producto, p.Nombre_Producto, SUM(f.Cantidad_Vendida) AS Unidades,
       SUM(f.Monto_Total) AS Ingresos
FROM Fact_Ventas f JOIN Dim_Producto p ON f.ID_Producto_SKey=p.ID_Producto_SKey
GROUP BY p.ID_Producto_SKey, p.Codigo_Producto, p.Nombre_Producto
ORDER BY Ingresos DESC, p.ID_Producto_SKey LIMIT 1;
-- Consulta complementaria: categorías sin productos, directamente del origen
SELECT c.Desc_Categoria FROM jardineria.categoria_producto c
LEFT JOIN jardineria.producto p ON c.Id_Categoria=p.Categoria
WHERE p.ID_producto IS NULL;
