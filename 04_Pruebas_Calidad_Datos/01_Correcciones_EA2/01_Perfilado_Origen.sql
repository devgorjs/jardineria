-- EA4 | Jardinería | Corrección de EA2 según retroalimentación
-- MySQL 8.0 / 8.4. El origen y las bases de EA3 no se modifican.
SET NAMES utf8mb4;

-- 01. Perfilado del origen: identificar.
USE jardineria;

-- A. Posibles clientes duplicados.
SELECT nombre_cliente, ciudad, pais, COUNT(*) AS Repeticiones,
       GROUP_CONCAT(ID_cliente ORDER BY ID_cliente) AS IDs
FROM cliente
GROUP BY nombre_cliente, ciudad, pais
HAVING COUNT(*) > 1;

-- B. Detalles comerciales repetidos, conservando sus IDs de origen.
SELECT ID_pedido, ID_producto, numero_linea, cantidad, precio_unidad,
       COUNT(*) AS Repeticiones,
       GROUP_CONCAT(ID_detalle_pedido ORDER BY ID_detalle_pedido) AS IDs
FROM detalle_pedido
GROUP BY ID_pedido, ID_producto, numero_linea, cantidad, precio_unidad
HAVING COUNT(*) > 1;

-- C. Fechas incoherentes o entregas sin fecha; no inventar fechas.
SELECT ID_pedido, fecha_pedido, fecha_esperada, fecha_entrega, estado,
       CASE WHEN fecha_esperada < fecha_pedido THEN 'Fecha esperada anterior al pedido'
            WHEN fecha_entrega < fecha_pedido THEN 'Entrega anterior al pedido'
            ELSE 'Pedido entregado sin fecha de entrega' END AS Hallazgo
FROM pedido
WHERE fecha_esperada < fecha_pedido OR fecha_entrega < fecha_pedido
   OR (estado = 'Entregado' AND fecha_entrega IS NULL)
ORDER BY ID_pedido;

-- D. Nulos permitidos por el diseño original. Un NULL no implica siempre un error.
-- Se muestra el número de nulos en cada columna que admite NULL.
SELECT 'categoria_producto' AS Tabla, 'descripcion_texto' AS Campo, COUNT(*) - COUNT(`descripcion_texto`) AS Nulos FROM `categoria_producto`
UNION ALL
SELECT 'categoria_producto' AS Tabla, 'descripcion_html' AS Campo, COUNT(*) - COUNT(`descripcion_html`) AS Nulos FROM `categoria_producto`
UNION ALL
SELECT 'categoria_producto' AS Tabla, 'imagen' AS Campo, COUNT(*) - COUNT(`imagen`) AS Nulos FROM `categoria_producto`
UNION ALL
SELECT 'cliente' AS Tabla, 'nombre_contacto' AS Campo, COUNT(*) - COUNT(`nombre_contacto`) AS Nulos FROM `cliente`
UNION ALL
SELECT 'cliente' AS Tabla, 'apellido_contacto' AS Campo, COUNT(*) - COUNT(`apellido_contacto`) AS Nulos FROM `cliente`
UNION ALL
SELECT 'cliente' AS Tabla, 'linea_direccion2' AS Campo, COUNT(*) - COUNT(`linea_direccion2`) AS Nulos FROM `cliente`
UNION ALL
SELECT 'cliente' AS Tabla, 'region' AS Campo, COUNT(*) - COUNT(`region`) AS Nulos FROM `cliente`
UNION ALL
SELECT 'cliente' AS Tabla, 'pais' AS Campo, COUNT(*) - COUNT(`pais`) AS Nulos FROM `cliente`
UNION ALL
SELECT 'cliente' AS Tabla, 'codigo_postal' AS Campo, COUNT(*) - COUNT(`codigo_postal`) AS Nulos FROM `cliente`
UNION ALL
SELECT 'cliente' AS Tabla, 'ID_empleado_rep_ventas' AS Campo, COUNT(*) - COUNT(`ID_empleado_rep_ventas`) AS Nulos FROM `cliente`
UNION ALL
SELECT 'cliente' AS Tabla, 'limite_credito' AS Campo, COUNT(*) - COUNT(`limite_credito`) AS Nulos FROM `cliente`
UNION ALL
SELECT 'empleado' AS Tabla, 'apellido2' AS Campo, COUNT(*) - COUNT(`apellido2`) AS Nulos FROM `empleado`
UNION ALL
SELECT 'empleado' AS Tabla, 'ID_jefe' AS Campo, COUNT(*) - COUNT(`ID_jefe`) AS Nulos FROM `empleado`
UNION ALL
SELECT 'empleado' AS Tabla, 'puesto' AS Campo, COUNT(*) - COUNT(`puesto`) AS Nulos FROM `empleado`
UNION ALL
SELECT 'oficina' AS Tabla, 'region' AS Campo, COUNT(*) - COUNT(`region`) AS Nulos FROM `oficina`
UNION ALL
SELECT 'oficina' AS Tabla, 'linea_direccion2' AS Campo, COUNT(*) - COUNT(`linea_direccion2`) AS Nulos FROM `oficina`
UNION ALL
SELECT 'pedido' AS Tabla, 'fecha_entrega' AS Campo, COUNT(*) - COUNT(`fecha_entrega`) AS Nulos FROM `pedido`
UNION ALL
SELECT 'pedido' AS Tabla, 'comentarios' AS Campo, COUNT(*) - COUNT(`comentarios`) AS Nulos FROM `pedido`
UNION ALL
SELECT 'producto' AS Tabla, 'dimensiones' AS Campo, COUNT(*) - COUNT(`dimensiones`) AS Nulos FROM `producto`
UNION ALL
SELECT 'producto' AS Tabla, 'proveedor' AS Campo, COUNT(*) - COUNT(`proveedor`) AS Nulos FROM `producto`
UNION ALL
SELECT 'producto' AS Tabla, 'descripcion' AS Campo, COUNT(*) - COUNT(`descripcion`) AS Nulos FROM `producto`
UNION ALL
SELECT 'producto' AS Tabla, 'precio_proveedor' AS Campo, COUNT(*) - COUNT(`precio_proveedor`) AS Nulos FROM `producto`;

-- E. Resumen de otros hallazgos (solo diagnóstico).
SELECT 'Cantidad no positiva en detalles' AS Hallazgo, COUNT(*) AS Registros
FROM detalle_pedido WHERE cantidad <= 0
UNION ALL SELECT 'Precio no positivo en detalles', COUNT(*) FROM detalle_pedido WHERE precio_unidad <= 0
UNION ALL SELECT 'Productos con espacios extremos', COUNT(*) FROM producto
WHERE CHAR_LENGTH(nombre) <> CHAR_LENGTH(TRIM(nombre))
UNION ALL SELECT 'Categorias sin tilde', COUNT(*) FROM categoria_producto
WHERE BINARY Desc_Categoria IN ('Herbaceas','Aromaticas')
UNION ALL SELECT 'Clientes sin empleado asignado', COUNT(*) FROM cliente WHERE ID_empleado_rep_ventas IS NULL
UNION ALL SELECT 'Pedidos pendientes con fecha de entrega', COUNT(*) FROM pedido WHERE estado = 'Pendiente' AND fecha_entrega IS NOT NULL;

-- F. Estados y países: distribución de valores originales.
SELECT estado, COUNT(*) AS Pedidos FROM pedido GROUP BY estado;
SELECT pais, COUNT(*) AS Clientes FROM cliente GROUP BY pais;

