-- EA4 | Jardinería | Corrección de EA2 según retroalimentación
-- MySQL 8.0 / 8.4.
SET NAMES utf8mb4;

-- 04. Validación de solo lectura.

-- A. Conteos por tabla.
WITH conteos AS (
SELECT 'categoria_producto' AS Tabla, (SELECT COUNT(*) FROM jardineria.`categoria_producto`) AS Origen, (SELECT COUNT(*) FROM jardineria_staging_raw.`stg_categoria_producto`) AS Staging
UNION ALL
SELECT 'cliente' AS Tabla, (SELECT COUNT(*) FROM jardineria.`cliente`) AS Origen, (SELECT COUNT(*) FROM jardineria_staging_raw.`stg_cliente`) AS Staging
UNION ALL
SELECT 'detalle_pedido' AS Tabla, (SELECT COUNT(*) FROM jardineria.`detalle_pedido`) AS Origen, (SELECT COUNT(*) FROM jardineria_staging_raw.`stg_detalle_pedido`) AS Staging
UNION ALL
SELECT 'empleado' AS Tabla, (SELECT COUNT(*) FROM jardineria.`empleado`) AS Origen, (SELECT COUNT(*) FROM jardineria_staging_raw.`stg_empleado`) AS Staging
UNION ALL
SELECT 'oficina' AS Tabla, (SELECT COUNT(*) FROM jardineria.`oficina`) AS Origen, (SELECT COUNT(*) FROM jardineria_staging_raw.`stg_oficina`) AS Staging
UNION ALL
SELECT 'pago' AS Tabla, (SELECT COUNT(*) FROM jardineria.`pago`) AS Origen, (SELECT COUNT(*) FROM jardineria_staging_raw.`stg_pago`) AS Staging
UNION ALL
SELECT 'pedido' AS Tabla, (SELECT COUNT(*) FROM jardineria.`pedido`) AS Origen, (SELECT COUNT(*) FROM jardineria_staging_raw.`stg_pedido`) AS Staging
UNION ALL
SELECT 'producto' AS Tabla, (SELECT COUNT(*) FROM jardineria.`producto`) AS Origen, (SELECT COUNT(*) FROM jardineria_staging_raw.`stg_producto`) AS Staging
)
SELECT *, CAST(Origen AS SIGNED)-CAST(Staging AS SIGNED) AS Diferencia,
 IF(Origen=Staging,'COINCIDE','REVISAR') AS Resultado FROM conteos;

-- B. Sumas de control.
WITH controles AS (
SELECT 'Unidades pedidas' AS Control, (SELECT COALESCE(SUM(cantidad),0) FROM jardineria.`detalle_pedido`) AS Origen, (SELECT COALESCE(SUM(cantidad),0) FROM jardineria_staging_raw.`stg_detalle_pedido`) AS Staging
UNION ALL
SELECT 'Importe de detalles' AS Control, (SELECT COALESCE(SUM(cantidad * precio_unidad),0) FROM jardineria.`detalle_pedido`) AS Origen, (SELECT COALESCE(SUM(cantidad * precio_unidad),0) FROM jardineria_staging_raw.`stg_detalle_pedido`) AS Staging
UNION ALL
SELECT 'Unidades en stock' AS Control, (SELECT COALESCE(SUM(cantidad_en_stock),0) FROM jardineria.`producto`) AS Origen, (SELECT COALESCE(SUM(cantidad_en_stock),0) FROM jardineria_staging_raw.`stg_producto`) AS Staging
UNION ALL
SELECT 'Total pagos' AS Control, (SELECT COALESCE(SUM(total),0) FROM jardineria.`pago`) AS Origen, (SELECT COALESCE(SUM(total),0) FROM jardineria_staging_raw.`stg_pago`) AS Staging
)
SELECT *, Origen-Staging AS Diferencia, IF(Origen=Staging,'COINCIDE','REVISAR') AS Resultado FROM controles;

-- C. Comparación de cada campo original por llave primaria.
WITH comparacion AS (
SELECT 'categoria_producto' AS Tabla,
 (SELECT COUNT(*) FROM jardineria.`categoria_producto` a LEFT JOIN jardineria_staging_raw.`stg_categoria_producto` b ON a.`Id_Categoria`=b.`Id_Categoria` WHERE b.`Id_Categoria` IS NULL) AS Faltantes,
 (SELECT COUNT(*) FROM jardineria_staging_raw.`stg_categoria_producto` b LEFT JOIN jardineria.`categoria_producto` a ON a.`Id_Categoria`=b.`Id_Categoria` WHERE a.`Id_Categoria` IS NULL) AS Sobrantes,
 (SELECT COUNT(*) FROM jardineria.`categoria_producto` a JOIN jardineria_staging_raw.`stg_categoria_producto` b ON a.`Id_Categoria`=b.`Id_Categoria` WHERE NOT (CAST(a.`Desc_Categoria` AS BINARY) <=> CAST(b.`Desc_Categoria` AS BINARY))
   OR NOT (CAST(a.`descripcion_texto` AS BINARY) <=> CAST(b.`descripcion_texto` AS BINARY))
   OR NOT (CAST(a.`descripcion_html` AS BINARY) <=> CAST(b.`descripcion_html` AS BINARY))
   OR NOT (CAST(a.`imagen` AS BINARY) <=> CAST(b.`imagen` AS BINARY))) AS Modificados
UNION ALL
SELECT 'cliente' AS Tabla,
 (SELECT COUNT(*) FROM jardineria.`cliente` a LEFT JOIN jardineria_staging_raw.`stg_cliente` b ON a.`ID_cliente`=b.`ID_cliente` WHERE b.`ID_cliente` IS NULL) AS Faltantes,
 (SELECT COUNT(*) FROM jardineria_staging_raw.`stg_cliente` b LEFT JOIN jardineria.`cliente` a ON a.`ID_cliente`=b.`ID_cliente` WHERE a.`ID_cliente` IS NULL) AS Sobrantes,
 (SELECT COUNT(*) FROM jardineria.`cliente` a JOIN jardineria_staging_raw.`stg_cliente` b ON a.`ID_cliente`=b.`ID_cliente` WHERE NOT (CAST(a.`nombre_cliente` AS BINARY) <=> CAST(b.`nombre_cliente` AS BINARY))
   OR NOT (CAST(a.`nombre_contacto` AS BINARY) <=> CAST(b.`nombre_contacto` AS BINARY))
   OR NOT (CAST(a.`apellido_contacto` AS BINARY) <=> CAST(b.`apellido_contacto` AS BINARY))
   OR NOT (CAST(a.`telefono` AS BINARY) <=> CAST(b.`telefono` AS BINARY))
   OR NOT (CAST(a.`fax` AS BINARY) <=> CAST(b.`fax` AS BINARY))
   OR NOT (CAST(a.`linea_direccion1` AS BINARY) <=> CAST(b.`linea_direccion1` AS BINARY))
   OR NOT (CAST(a.`linea_direccion2` AS BINARY) <=> CAST(b.`linea_direccion2` AS BINARY))
   OR NOT (CAST(a.`ciudad` AS BINARY) <=> CAST(b.`ciudad` AS BINARY))
   OR NOT (CAST(a.`region` AS BINARY) <=> CAST(b.`region` AS BINARY))
   OR NOT (CAST(a.`pais` AS BINARY) <=> CAST(b.`pais` AS BINARY))
   OR NOT (CAST(a.`codigo_postal` AS BINARY) <=> CAST(b.`codigo_postal` AS BINARY))
   OR NOT (a.`ID_empleado_rep_ventas` <=> b.`ID_empleado_rep_ventas`)
   OR NOT (a.`limite_credito` <=> b.`limite_credito`)) AS Modificados
UNION ALL
SELECT 'detalle_pedido' AS Tabla,
 (SELECT COUNT(*) FROM jardineria.`detalle_pedido` a LEFT JOIN jardineria_staging_raw.`stg_detalle_pedido` b ON a.`ID_detalle_pedido`=b.`ID_detalle_pedido` WHERE b.`ID_detalle_pedido` IS NULL) AS Faltantes,
 (SELECT COUNT(*) FROM jardineria_staging_raw.`stg_detalle_pedido` b LEFT JOIN jardineria.`detalle_pedido` a ON a.`ID_detalle_pedido`=b.`ID_detalle_pedido` WHERE a.`ID_detalle_pedido` IS NULL) AS Sobrantes,
 (SELECT COUNT(*) FROM jardineria.`detalle_pedido` a JOIN jardineria_staging_raw.`stg_detalle_pedido` b ON a.`ID_detalle_pedido`=b.`ID_detalle_pedido` WHERE NOT (a.`ID_pedido` <=> b.`ID_pedido`)
   OR NOT (a.`ID_producto` <=> b.`ID_producto`)
   OR NOT (a.`cantidad` <=> b.`cantidad`)
   OR NOT (a.`precio_unidad` <=> b.`precio_unidad`)
   OR NOT (a.`numero_linea` <=> b.`numero_linea`)) AS Modificados
UNION ALL
SELECT 'empleado' AS Tabla,
 (SELECT COUNT(*) FROM jardineria.`empleado` a LEFT JOIN jardineria_staging_raw.`stg_empleado` b ON a.`ID_empleado`=b.`ID_empleado` WHERE b.`ID_empleado` IS NULL) AS Faltantes,
 (SELECT COUNT(*) FROM jardineria_staging_raw.`stg_empleado` b LEFT JOIN jardineria.`empleado` a ON a.`ID_empleado`=b.`ID_empleado` WHERE a.`ID_empleado` IS NULL) AS Sobrantes,
 (SELECT COUNT(*) FROM jardineria.`empleado` a JOIN jardineria_staging_raw.`stg_empleado` b ON a.`ID_empleado`=b.`ID_empleado` WHERE NOT (CAST(a.`nombre` AS BINARY) <=> CAST(b.`nombre` AS BINARY))
   OR NOT (CAST(a.`apellido1` AS BINARY) <=> CAST(b.`apellido1` AS BINARY))
   OR NOT (CAST(a.`apellido2` AS BINARY) <=> CAST(b.`apellido2` AS BINARY))
   OR NOT (CAST(a.`extension` AS BINARY) <=> CAST(b.`extension` AS BINARY))
   OR NOT (CAST(a.`email` AS BINARY) <=> CAST(b.`email` AS BINARY))
   OR NOT (a.`ID_oficina` <=> b.`ID_oficina`)
   OR NOT (a.`ID_jefe` <=> b.`ID_jefe`)
   OR NOT (CAST(a.`puesto` AS BINARY) <=> CAST(b.`puesto` AS BINARY))) AS Modificados
UNION ALL
SELECT 'oficina' AS Tabla,
 (SELECT COUNT(*) FROM jardineria.`oficina` a LEFT JOIN jardineria_staging_raw.`stg_oficina` b ON a.`ID_oficina`=b.`ID_oficina` WHERE b.`ID_oficina` IS NULL) AS Faltantes,
 (SELECT COUNT(*) FROM jardineria_staging_raw.`stg_oficina` b LEFT JOIN jardineria.`oficina` a ON a.`ID_oficina`=b.`ID_oficina` WHERE a.`ID_oficina` IS NULL) AS Sobrantes,
 (SELECT COUNT(*) FROM jardineria.`oficina` a JOIN jardineria_staging_raw.`stg_oficina` b ON a.`ID_oficina`=b.`ID_oficina` WHERE NOT (CAST(a.`Descripcion` AS BINARY) <=> CAST(b.`Descripcion` AS BINARY))
   OR NOT (CAST(a.`ciudad` AS BINARY) <=> CAST(b.`ciudad` AS BINARY))
   OR NOT (CAST(a.`pais` AS BINARY) <=> CAST(b.`pais` AS BINARY))
   OR NOT (CAST(a.`region` AS BINARY) <=> CAST(b.`region` AS BINARY))
   OR NOT (CAST(a.`codigo_postal` AS BINARY) <=> CAST(b.`codigo_postal` AS BINARY))
   OR NOT (CAST(a.`telefono` AS BINARY) <=> CAST(b.`telefono` AS BINARY))
   OR NOT (CAST(a.`linea_direccion1` AS BINARY) <=> CAST(b.`linea_direccion1` AS BINARY))
   OR NOT (CAST(a.`linea_direccion2` AS BINARY) <=> CAST(b.`linea_direccion2` AS BINARY))) AS Modificados
UNION ALL
SELECT 'pago' AS Tabla,
 (SELECT COUNT(*) FROM jardineria.`pago` a LEFT JOIN jardineria_staging_raw.`stg_pago` b ON a.`ID_pago`=b.`ID_pago` WHERE b.`ID_pago` IS NULL) AS Faltantes,
 (SELECT COUNT(*) FROM jardineria_staging_raw.`stg_pago` b LEFT JOIN jardineria.`pago` a ON a.`ID_pago`=b.`ID_pago` WHERE a.`ID_pago` IS NULL) AS Sobrantes,
 (SELECT COUNT(*) FROM jardineria.`pago` a JOIN jardineria_staging_raw.`stg_pago` b ON a.`ID_pago`=b.`ID_pago` WHERE NOT (a.`ID_cliente` <=> b.`ID_cliente`)
   OR NOT (CAST(a.`forma_pago` AS BINARY) <=> CAST(b.`forma_pago` AS BINARY))
   OR NOT (CAST(a.`id_transaccion` AS BINARY) <=> CAST(b.`id_transaccion` AS BINARY))
   OR NOT (a.`fecha_pago` <=> b.`fecha_pago`)
   OR NOT (a.`total` <=> b.`total`)) AS Modificados
UNION ALL
SELECT 'pedido' AS Tabla,
 (SELECT COUNT(*) FROM jardineria.`pedido` a LEFT JOIN jardineria_staging_raw.`stg_pedido` b ON a.`ID_pedido`=b.`ID_pedido` WHERE b.`ID_pedido` IS NULL) AS Faltantes,
 (SELECT COUNT(*) FROM jardineria_staging_raw.`stg_pedido` b LEFT JOIN jardineria.`pedido` a ON a.`ID_pedido`=b.`ID_pedido` WHERE a.`ID_pedido` IS NULL) AS Sobrantes,
 (SELECT COUNT(*) FROM jardineria.`pedido` a JOIN jardineria_staging_raw.`stg_pedido` b ON a.`ID_pedido`=b.`ID_pedido` WHERE NOT (a.`fecha_pedido` <=> b.`fecha_pedido`)
   OR NOT (a.`fecha_esperada` <=> b.`fecha_esperada`)
   OR NOT (a.`fecha_entrega` <=> b.`fecha_entrega`)
   OR NOT (CAST(a.`estado` AS BINARY) <=> CAST(b.`estado` AS BINARY))
   OR NOT (CAST(a.`comentarios` AS BINARY) <=> CAST(b.`comentarios` AS BINARY))
   OR NOT (a.`ID_cliente` <=> b.`ID_cliente`)) AS Modificados
UNION ALL
SELECT 'producto' AS Tabla,
 (SELECT COUNT(*) FROM jardineria.`producto` a LEFT JOIN jardineria_staging_raw.`stg_producto` b ON a.`ID_producto`=b.`ID_producto` WHERE b.`ID_producto` IS NULL) AS Faltantes,
 (SELECT COUNT(*) FROM jardineria_staging_raw.`stg_producto` b LEFT JOIN jardineria.`producto` a ON a.`ID_producto`=b.`ID_producto` WHERE a.`ID_producto` IS NULL) AS Sobrantes,
 (SELECT COUNT(*) FROM jardineria.`producto` a JOIN jardineria_staging_raw.`stg_producto` b ON a.`ID_producto`=b.`ID_producto` WHERE NOT (CAST(a.`CodigoProducto` AS BINARY) <=> CAST(b.`CodigoProducto` AS BINARY))
   OR NOT (CAST(a.`nombre` AS BINARY) <=> CAST(b.`nombre` AS BINARY))
   OR NOT (a.`Categoria` <=> b.`Categoria`)
   OR NOT (CAST(a.`dimensiones` AS BINARY) <=> CAST(b.`dimensiones` AS BINARY))
   OR NOT (CAST(a.`proveedor` AS BINARY) <=> CAST(b.`proveedor` AS BINARY))
   OR NOT (CAST(a.`descripcion` AS BINARY) <=> CAST(b.`descripcion` AS BINARY))
   OR NOT (a.`cantidad_en_stock` <=> b.`cantidad_en_stock`)
   OR NOT (a.`precio_venta` <=> b.`precio_venta`)
   OR NOT (a.`precio_proveedor` <=> b.`precio_proveedor`)) AS Modificados
)
SELECT *, IF(Faltantes+Sobrantes+Modificados=0,'APROBADA','NO APROBADA') AS Resultado FROM comparacion;

-- D. Verificar que todas las filas tengan fecha y pertenezcan a una sola carga.
WITH fechas AS (
SELECT 'stg_categoria_producto' AS Tabla, COUNT(*) AS Registros, COUNT(DISTINCT fecha_carga) AS Fechas_Distintas, COUNT(*)-COUNT(fecha_carga) AS Sin_Fecha, MIN(fecha_carga) AS Fecha_Min, MAX(fecha_carga) AS Fecha_Max FROM jardineria_staging_raw.`stg_categoria_producto`
UNION ALL
SELECT 'stg_cliente' AS Tabla, COUNT(*) AS Registros, COUNT(DISTINCT fecha_carga) AS Fechas_Distintas, COUNT(*)-COUNT(fecha_carga) AS Sin_Fecha, MIN(fecha_carga) AS Fecha_Min, MAX(fecha_carga) AS Fecha_Max FROM jardineria_staging_raw.`stg_cliente`
UNION ALL
SELECT 'stg_detalle_pedido' AS Tabla, COUNT(*) AS Registros, COUNT(DISTINCT fecha_carga) AS Fechas_Distintas, COUNT(*)-COUNT(fecha_carga) AS Sin_Fecha, MIN(fecha_carga) AS Fecha_Min, MAX(fecha_carga) AS Fecha_Max FROM jardineria_staging_raw.`stg_detalle_pedido`
UNION ALL
SELECT 'stg_empleado' AS Tabla, COUNT(*) AS Registros, COUNT(DISTINCT fecha_carga) AS Fechas_Distintas, COUNT(*)-COUNT(fecha_carga) AS Sin_Fecha, MIN(fecha_carga) AS Fecha_Min, MAX(fecha_carga) AS Fecha_Max FROM jardineria_staging_raw.`stg_empleado`
UNION ALL
SELECT 'stg_oficina' AS Tabla, COUNT(*) AS Registros, COUNT(DISTINCT fecha_carga) AS Fechas_Distintas, COUNT(*)-COUNT(fecha_carga) AS Sin_Fecha, MIN(fecha_carga) AS Fecha_Min, MAX(fecha_carga) AS Fecha_Max FROM jardineria_staging_raw.`stg_oficina`
UNION ALL
SELECT 'stg_pago' AS Tabla, COUNT(*) AS Registros, COUNT(DISTINCT fecha_carga) AS Fechas_Distintas, COUNT(*)-COUNT(fecha_carga) AS Sin_Fecha, MIN(fecha_carga) AS Fecha_Min, MAX(fecha_carga) AS Fecha_Max FROM jardineria_staging_raw.`stg_pago`
UNION ALL
SELECT 'stg_pedido' AS Tabla, COUNT(*) AS Registros, COUNT(DISTINCT fecha_carga) AS Fechas_Distintas, COUNT(*)-COUNT(fecha_carga) AS Sin_Fecha, MIN(fecha_carga) AS Fecha_Min, MAX(fecha_carga) AS Fecha_Max FROM jardineria_staging_raw.`stg_pedido`
UNION ALL
SELECT 'stg_producto' AS Tabla, COUNT(*) AS Registros, COUNT(DISTINCT fecha_carga) AS Fechas_Distintas, COUNT(*)-COUNT(fecha_carga) AS Sin_Fecha, MIN(fecha_carga) AS Fecha_Min, MAX(fecha_carga) AS Fecha_Max FROM jardineria_staging_raw.`stg_producto`
)
SELECT *, IF(Sin_Fecha=0 AND Fechas_Distintas<=1 AND (Registros=0 OR (Fecha_Min <=> (SELECT MIN(Fecha_Min) FROM fechas) AND Fecha_Max <=> (SELECT MAX(Fecha_Max) FROM fechas))),'APROBADA','NO APROBADA') AS Resultado FROM fechas;

