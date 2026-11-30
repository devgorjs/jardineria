-- EA4 | Jardinería | Corrección de EA2 según retroalimentación
-- MySQL 8.0 / 8.4.
SET NAMES utf8mb4;

-- 02. Crear el esquema independiente.
CREATE DATABASE IF NOT EXISTS jardineria_staging_raw
    CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE jardineria_staging_raw;

-- CREATE TABLE LIKE conserva columnas, tipos, índices y llaves primarias;
-- no copia las llaves foráneas. Así se puede usar TRUNCATE en cada tabla.
-- Ejecutar este archivo solo al instalar el staging crudo por primera vez.
-- No usa DROP: si una tabla ya existe, detenerse y revisar antes de continuar.

CREATE TABLE `stg_categoria_producto` LIKE jardineria.`categoria_producto`;
ALTER TABLE `stg_categoria_producto` ADD COLUMN fecha_carga DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP;

CREATE TABLE `stg_cliente` LIKE jardineria.`cliente`;
ALTER TABLE `stg_cliente` ADD COLUMN fecha_carga DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP;

CREATE TABLE `stg_detalle_pedido` LIKE jardineria.`detalle_pedido`;
ALTER TABLE `stg_detalle_pedido` ADD COLUMN fecha_carga DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP;

CREATE TABLE `stg_empleado` LIKE jardineria.`empleado`;
ALTER TABLE `stg_empleado` ADD COLUMN fecha_carga DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP;

CREATE TABLE `stg_oficina` LIKE jardineria.`oficina`;
ALTER TABLE `stg_oficina` ADD COLUMN fecha_carga DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP;

CREATE TABLE `stg_pago` LIKE jardineria.`pago`;
ALTER TABLE `stg_pago` ADD COLUMN fecha_carga DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP;

CREATE TABLE `stg_pedido` LIKE jardineria.`pedido`;
ALTER TABLE `stg_pedido` ADD COLUMN fecha_carga DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP;

CREATE TABLE `stg_producto` LIKE jardineria.`producto`;
ALTER TABLE `stg_producto` ADD COLUMN fecha_carga DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP;

SHOW TABLES;
SELECT TABLE_NAME, COLUMN_NAME, DATA_TYPE FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA = 'jardineria_staging_raw' AND COLUMN_NAME = 'fecha_carga' ORDER BY TABLE_NAME;
