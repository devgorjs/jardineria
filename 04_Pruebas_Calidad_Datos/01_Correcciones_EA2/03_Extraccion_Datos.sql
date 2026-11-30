-- EA4 | Jardinería | Corrección de EA2 según retroalimentación
-- MySQL 8.0 / 8.4.
SET NAMES utf8mb4;

-- 03. Recarga completa: ejecutar con el origen sin modificaciones concurrentes.
-- TRUNCATE confirma implícitamente; no es reversible con ROLLBACK.
-- Si falla una carga, detenerse, resolver el error y repetir este archivo completo.
-- No ejecutar mientras otro proceso esté leyendo o cargando el staging crudo.
USE jardineria_staging_raw;
SET @fecha_carga = CURRENT_TIMESTAMP;

-- Copia completa de categoria_producto, sin JOIN ni WHERE.
TRUNCATE TABLE `stg_categoria_producto`;
INSERT INTO `stg_categoria_producto` (`Id_Categoria`, `Desc_Categoria`, `descripcion_texto`, `descripcion_html`, `imagen`, fecha_carga)
SELECT `Id_Categoria`, `Desc_Categoria`, `descripcion_texto`, `descripcion_html`, `imagen`, @fecha_carga
FROM jardineria.`categoria_producto`;

-- Copia completa de cliente, sin JOIN ni WHERE.
TRUNCATE TABLE `stg_cliente`;
INSERT INTO `stg_cliente` (`ID_cliente`, `nombre_cliente`, `nombre_contacto`, `apellido_contacto`, `telefono`, `fax`, `linea_direccion1`, `linea_direccion2`, `ciudad`, `region`, `pais`, `codigo_postal`, `ID_empleado_rep_ventas`, `limite_credito`, fecha_carga)
SELECT `ID_cliente`, `nombre_cliente`, `nombre_contacto`, `apellido_contacto`, `telefono`, `fax`, `linea_direccion1`, `linea_direccion2`, `ciudad`, `region`, `pais`, `codigo_postal`, `ID_empleado_rep_ventas`, `limite_credito`, @fecha_carga
FROM jardineria.`cliente`;

-- Copia completa de detalle_pedido, sin JOIN ni WHERE.
TRUNCATE TABLE `stg_detalle_pedido`;
INSERT INTO `stg_detalle_pedido` (`ID_detalle_pedido`, `ID_pedido`, `ID_producto`, `cantidad`, `precio_unidad`, `numero_linea`, fecha_carga)
SELECT `ID_detalle_pedido`, `ID_pedido`, `ID_producto`, `cantidad`, `precio_unidad`, `numero_linea`, @fecha_carga
FROM jardineria.`detalle_pedido`;

-- Copia completa de empleado, sin JOIN ni WHERE.
TRUNCATE TABLE `stg_empleado`;
INSERT INTO `stg_empleado` (`ID_empleado`, `nombre`, `apellido1`, `apellido2`, `extension`, `email`, `ID_oficina`, `ID_jefe`, `puesto`, fecha_carga)
SELECT `ID_empleado`, `nombre`, `apellido1`, `apellido2`, `extension`, `email`, `ID_oficina`, `ID_jefe`, `puesto`, @fecha_carga
FROM jardineria.`empleado`;

-- Copia completa de oficina, sin JOIN ni WHERE.
TRUNCATE TABLE `stg_oficina`;
INSERT INTO `stg_oficina` (`ID_oficina`, `Descripcion`, `ciudad`, `pais`, `region`, `codigo_postal`, `telefono`, `linea_direccion1`, `linea_direccion2`, fecha_carga)
SELECT `ID_oficina`, `Descripcion`, `ciudad`, `pais`, `region`, `codigo_postal`, `telefono`, `linea_direccion1`, `linea_direccion2`, @fecha_carga
FROM jardineria.`oficina`;

-- Copia completa de pago, sin JOIN ni WHERE.
TRUNCATE TABLE `stg_pago`;
INSERT INTO `stg_pago` (`ID_pago`, `ID_cliente`, `forma_pago`, `id_transaccion`, `fecha_pago`, `total`, fecha_carga)
SELECT `ID_pago`, `ID_cliente`, `forma_pago`, `id_transaccion`, `fecha_pago`, `total`, @fecha_carga
FROM jardineria.`pago`;

-- Copia completa de pedido, sin JOIN ni WHERE.
TRUNCATE TABLE `stg_pedido`;
INSERT INTO `stg_pedido` (`ID_pedido`, `fecha_pedido`, `fecha_esperada`, `fecha_entrega`, `estado`, `comentarios`, `ID_cliente`, fecha_carga)
SELECT `ID_pedido`, `fecha_pedido`, `fecha_esperada`, `fecha_entrega`, `estado`, `comentarios`, `ID_cliente`, @fecha_carga
FROM jardineria.`pedido`;

-- Copia completa de producto, sin JOIN ni WHERE.
TRUNCATE TABLE `stg_producto`;
INSERT INTO `stg_producto` (`ID_producto`, `CodigoProducto`, `nombre`, `Categoria`, `dimensiones`, `proveedor`, `descripcion`, `cantidad_en_stock`, `precio_venta`, `precio_proveedor`, fecha_carga)
SELECT `ID_producto`, `CodigoProducto`, `nombre`, `Categoria`, `dimensiones`, `proveedor`, `descripcion`, `cantidad_en_stock`, `precio_venta`, `precio_proveedor`, @fecha_carga
FROM jardineria.`producto`;

