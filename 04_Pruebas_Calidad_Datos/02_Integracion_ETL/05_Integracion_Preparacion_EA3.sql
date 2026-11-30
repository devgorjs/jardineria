-- EA4 Jardinería | Integración de la corrección EA2 con EA3 | MySQL 8.0 / 8.4
-- Requisitos: EA3 instalada, correcciones EA2 01-04 ejecutadas y validadas,
-- backups de las bases existentes. No ejecutar cargas concurrentes ni eventos.
-- Reemplaza únicamente el procedimiento de preparación histórico de EA3.
-- Conserva las tablas y vistas existentes; no ejecuta DROP TABLE ni TRUNCATE.
-- El nombre sp_extraer_bronce se conserva por compatibilidad: ahora prepara
-- datos desde el Staging crudo, no extrae directamente del origen.
-- La carga inicial cruda (sin filtros) se hace en EA2; JOIN y WHERE son EA3.
SET NAMES utf8mb4;
USE jardineria_staging;

-- TRUE: fase manual con su propia transacción. FALSE: dentro del ETL completo.
DROP PROCEDURE IF EXISTS sp_extraer_bronce;
DELIMITER //
CREATE PROCEDURE sp_extraer_bronce(IN p_independiente BOOLEAN)
BEGIN
    DECLARE v_safe INT DEFAULT 0;
    DECLARE v_lock INT DEFAULT 0;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        IF p_independiente THEN
            ROLLBACK;
            SET SESSION SQL_SAFE_UPDATES = v_safe;
            IF v_lock = 1 THEN DO RELEASE_LOCK('jardineria_etl_v3'); END IF;
        END IF;
        RESIGNAL;
    END;
    IF p_independiente THEN
        SET v_safe = @@SESSION.SQL_SAFE_UPDATES;
        SELECT GET_LOCK('jardineria_etl_v3', 10) INTO v_lock;
        IF COALESCE(v_lock,0) <> 1 THEN
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Otra carga ETL está en ejecución';
        END IF;
        SET SESSION SQL_SAFE_UPDATES = 0;
        SET TRANSACTION ISOLATION LEVEL REPEATABLE READ;
        START TRANSACTION WITH CONSISTENT SNAPSHOT;
    END IF;
    -- Protección para este conjunto histórico: las ocho tablas deben estar
    -- cargadas y pertenecer a una misma extracción. Ejecutar antes el script 04.
    IF EXISTS (
        SELECT MIN(n) FROM (
            SELECT COUNT(*) AS n, COUNT(fecha_carga) AS nf, MIN(fecha_carga) AS fmin, MAX(fecha_carga) AS fmax FROM jardineria_staging_raw.stg_categoria_producto
            UNION ALL
            SELECT COUNT(*) AS n, COUNT(fecha_carga) AS nf, MIN(fecha_carga) AS fmin, MAX(fecha_carga) AS fmax FROM jardineria_staging_raw.stg_cliente
            UNION ALL
            SELECT COUNT(*) AS n, COUNT(fecha_carga) AS nf, MIN(fecha_carga) AS fmin, MAX(fecha_carga) AS fmax FROM jardineria_staging_raw.stg_detalle_pedido
            UNION ALL
            SELECT COUNT(*) AS n, COUNT(fecha_carga) AS nf, MIN(fecha_carga) AS fmin, MAX(fecha_carga) AS fmax FROM jardineria_staging_raw.stg_empleado
            UNION ALL
            SELECT COUNT(*) AS n, COUNT(fecha_carga) AS nf, MIN(fecha_carga) AS fmin, MAX(fecha_carga) AS fmax FROM jardineria_staging_raw.stg_oficina
            UNION ALL
            SELECT COUNT(*) AS n, COUNT(fecha_carga) AS nf, MIN(fecha_carga) AS fmin, MAX(fecha_carga) AS fmax FROM jardineria_staging_raw.stg_pago
            UNION ALL
            SELECT COUNT(*) AS n, COUNT(fecha_carga) AS nf, MIN(fecha_carga) AS fmin, MAX(fecha_carga) AS fmax FROM jardineria_staging_raw.stg_pedido
            UNION ALL
            SELECT COUNT(*) AS n, COUNT(fecha_carga) AS nf, MIN(fecha_carga) AS fmin, MAX(fecha_carga) AS fmax FROM jardineria_staging_raw.stg_producto
        ) lote
        HAVING MIN(n) = 0 OR SUM(n) <> SUM(nf)
            OR NOT (MIN(fmin) <=> MAX(fmax))
    ) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Staging crudo incompleto o con fechas de carga distintas';
    END IF;
    -- Preparación EA3: integrar las tablas crudas (uniones y filtro de negocio).
    -- No se transforma ni se modifica el Staging crudo.
    DELETE FROM jardineria_staging.stg_producto;
    DELETE FROM jardineria_staging.stg_cliente;
    DELETE FROM jardineria_staging.stg_vendedor;
    DELETE FROM jardineria_staging.stg_ventas_crudo;
    DELETE FROM jardineria_staging.stg_ventas;
    INSERT INTO jardineria_staging.stg_producto (ID_producto, CodigoProducto, Nombre_Producto, Id_Categoria, Nombre_Categoria, Proveedor, Precio_Venta)
    SELECT p.ID_producto, p.CodigoProducto, p.nombre, c.Id_Categoria, c.Desc_Categoria, p.proveedor, p.precio_venta
    FROM jardineria_staging_raw.stg_producto p
    JOIN jardineria_staging_raw.stg_categoria_producto c ON p.Categoria = c.Id_Categoria;

    INSERT INTO jardineria_staging.stg_cliente (ID_cliente, Nombre_Cliente, Ciudad, Pais, ID_empleado_rep_ventas)
    SELECT ID_cliente, nombre_cliente, ciudad, pais, ID_empleado_rep_ventas
    FROM jardineria_staging_raw.stg_cliente;

    INSERT INTO jardineria_staging.stg_vendedor (ID_empleado, Nombre_Vendedor, Puesto, Ciudad_Oficina, Pais_Oficina)
    SELECT e.ID_empleado,
           CONCAT(e.nombre, ' ', e.apellido1, IFNULL(CONCAT(' ', e.apellido2), '')),
           e.puesto, o.ciudad, o.pais
    FROM jardineria_staging_raw.stg_empleado e
    JOIN jardineria_staging_raw.stg_oficina o ON e.ID_oficina = o.ID_oficina;

    INSERT INTO jardineria_staging.stg_ventas_crudo (
        ID_detalle_pedido, ID_pedido, ID_producto, ID_cliente, ID_vendedor,
        Fecha_Pedido, Estado_Pedido, Numero_Linea, Cantidad, Precio_Unidad
    )
    SELECT dp.ID_detalle_pedido, p.ID_pedido, dp.ID_producto, p.ID_cliente, c.ID_empleado_rep_ventas,
           p.fecha_pedido, p.estado, dp.numero_linea, dp.cantidad, dp.precio_unidad
    FROM jardineria_staging_raw.stg_detalle_pedido dp
    LEFT JOIN jardineria_staging_raw.stg_pedido p ON dp.ID_pedido = p.ID_pedido
    LEFT JOIN jardineria_staging_raw.stg_cliente c ON p.ID_cliente = c.ID_cliente;

    INSERT INTO jardineria_staging.stg_ventas (
        ID_detalle_pedido, ID_pedido, ID_producto, ID_cliente, ID_vendedor,
        Fecha_Pedido, Cantidad, Precio_Unidad
    )
    SELECT ID_detalle_pedido, ID_pedido, ID_producto, ID_cliente, ID_vendedor,
           Fecha_Pedido, Cantidad, Precio_Unidad
    FROM jardineria_staging.stg_ventas_crudo
    WHERE Estado_Pedido = 'Entregado';


    -- Validar que la preparación conserve los registros del Staging crudo.
    IF (SELECT COUNT(*) FROM jardineria_staging.stg_producto) <> (SELECT COUNT(*) FROM jardineria_staging_raw.stg_producto)
     OR (SELECT COUNT(*) FROM jardineria_staging.stg_cliente) <> (SELECT COUNT(*) FROM jardineria_staging_raw.stg_cliente)
     OR (SELECT COUNT(*) FROM jardineria_staging.stg_vendedor) <> (SELECT COUNT(*) FROM jardineria_staging_raw.stg_empleado)
     OR (SELECT COUNT(*) FROM jardineria_staging.stg_ventas_crudo) <> (SELECT COUNT(*) FROM jardineria_staging_raw.stg_detalle_pedido)
     OR (SELECT COUNT(*) FROM jardineria_staging.stg_ventas) <>
        (SELECT COUNT(*) FROM jardineria_staging.stg_ventas_crudo WHERE Estado_Pedido = 'Entregado')
     OR COALESCE((SELECT SUM(Cantidad * Precio_Unidad) FROM jardineria_staging.stg_ventas_crudo),0) <>
        COALESCE((SELECT SUM(cantidad * precio_unidad) FROM jardineria_staging_raw.stg_detalle_pedido),0)
    THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Preparación incompleta desde Staging crudo'; END IF;

    IF p_independiente THEN
        COMMIT;
        SET SESSION SQL_SAFE_UPDATES = v_safe;
        DO RELEASE_LOCK('jardineria_etl_v3');
    END IF;
END //
DELIMITER ;

CALL sp_extraer_bronce(TRUE);

-- Conteos de las tablas de preparación de EA3.
SELECT 'stg_producto' AS Tabla, COUNT(*) AS Registros FROM stg_producto
UNION ALL SELECT 'stg_cliente', COUNT(*) FROM stg_cliente
UNION ALL SELECT 'stg_vendedor', COUNT(*) FROM stg_vendedor
UNION ALL SELECT 'stg_ventas_crudo', COUNT(*) FROM stg_ventas_crudo
UNION ALL SELECT 'stg_ventas', COUNT(*) FROM stg_ventas;

-- Comparación del Staging crudo con la preparación de EA3.
SELECT 'Productos' AS Tabla, (SELECT COUNT(*) FROM jardineria_staging_raw.stg_producto) AS Staging_Crudo,
       (SELECT COUNT(*) FROM stg_producto) AS Preparacion_EA3
UNION ALL SELECT 'Clientes', (SELECT COUNT(*) FROM jardineria_staging_raw.stg_cliente), (SELECT COUNT(*) FROM stg_cliente)
UNION ALL SELECT 'Empleados', (SELECT COUNT(*) FROM jardineria_staging_raw.stg_empleado), (SELECT COUNT(*) FROM stg_vendedor)
UNION ALL SELECT 'Detalles', (SELECT COUNT(*) FROM jardineria_staging_raw.stg_detalle_pedido), (SELECT COUNT(*) FROM stg_ventas_crudo);
