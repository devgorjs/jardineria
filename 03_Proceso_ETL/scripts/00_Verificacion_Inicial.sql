-- EA3 Jardinería | Verificación previa
SELECT VERSION() AS Version_MySQL;
SHOW DATABASES;
SHOW TABLES FROM jardineria;
SHOW TABLES FROM jardineria_staging;
SELECT 'stg_producto' AS Tabla, COUNT(*) AS Registros FROM jardineria_staging.stg_producto
UNION ALL SELECT 'stg_cliente', COUNT(*) FROM jardineria_staging.stg_cliente
UNION ALL SELECT 'stg_ventas', COUNT(*) FROM jardineria_staging.stg_ventas;