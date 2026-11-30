-- Verificar cuántos registros pasaron a cada tabla
SELECT 'Productos' AS Tabla, COUNT(*) AS Total_Registros FROM jardineria_staging.stg_producto
UNION ALL
SELECT 'Clientes', COUNT(*) FROM jardineria_staging.stg_cliente
UNION ALL
SELECT 'Ventas (Entregadas)', COUNT(*) FROM jardineria_staging.stg_ventas;

-- Dar un vistazo rápido a los datos de ventas para confirmar
SELECT * FROM jardineria_staging.stg_ventas LIMIT 10;