-- EA3 Jardinería | ETL | MySQL 8.0 / 8.4
-- 01. Extracción / Bronce
-- No modifica jardineria. Reconstruye las tablas stg_*.
SET NAMES utf8mb4;

CREATE DATABASE IF NOT EXISTS jardineria_staging CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE jardineria_staging;
-- Si existiera un evento anterior, desactivarlo antes de ejecutar esta fase.
DROP VIEW IF EXISTS vw_ventas_limpias;
DROP VIEW IF EXISTS vw_ventas_clasificadas;

-- 1. Estructura Bronce
DROP TABLE IF EXISTS stg_producto;
CREATE TABLE stg_producto (
    ID_producto INT PRIMARY KEY,
    CodigoProducto VARCHAR(15),
    Nombre_Producto VARCHAR(70),
    Id_Categoria INT,
    Nombre_Categoria VARCHAR(50),
    Proveedor VARCHAR(50),
    Precio_Venta DECIMAL(15,2)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS stg_cliente;
CREATE TABLE stg_cliente (
    ID_cliente INT PRIMARY KEY,
    Nombre_Cliente VARCHAR(50),
    Ciudad VARCHAR(50),
    Pais VARCHAR(50),
    ID_empleado_rep_ventas INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS stg_vendedor;
CREATE TABLE stg_vendedor (
    ID_empleado INT PRIMARY KEY,
    Nombre_Vendedor VARCHAR(100),
    Puesto VARCHAR(50),
    Ciudad_Oficina VARCHAR(30),
    Pais_Oficina VARCHAR(50)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS stg_ventas_crudo;
CREATE TABLE stg_ventas_crudo (
    ID_detalle_pedido INT PRIMARY KEY,
    ID_pedido INT,
    ID_producto INT,
    ID_cliente INT,
    ID_vendedor INT,
    Fecha_Pedido DATE,
    Estado_Pedido VARCHAR(15),
    Numero_Linea SMALLINT,
    Cantidad INT,
    Precio_Unidad DECIMAL(15,2)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS stg_ventas;
CREATE TABLE stg_ventas (
    ID_detalle_pedido INT PRIMARY KEY,
    ID_pedido INT,
    ID_producto INT,
    ID_cliente INT,
    ID_vendedor INT,
    Fecha_Pedido DATE,
    Cantidad INT,
    Precio_Unidad DECIMAL(15,2)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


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
    -- 3.1 Refrescar Bronce desde el origen
    DELETE FROM jardineria_staging.stg_producto;
    DELETE FROM jardineria_staging.stg_cliente;
    DELETE FROM jardineria_staging.stg_vendedor;
    DELETE FROM jardineria_staging.stg_ventas_crudo;
    DELETE FROM jardineria_staging.stg_ventas;
    INSERT INTO jardineria_staging.stg_producto (ID_producto, CodigoProducto, Nombre_Producto, Id_Categoria, Nombre_Categoria, Proveedor, Precio_Venta)
    SELECT p.ID_producto, p.CodigoProducto, p.nombre, c.Id_Categoria, c.Desc_Categoria, p.proveedor, p.precio_venta
    FROM jardineria.producto p
    JOIN jardineria.categoria_producto c ON p.Categoria = c.Id_Categoria;

    INSERT INTO jardineria_staging.stg_cliente (ID_cliente, Nombre_Cliente, Ciudad, Pais, ID_empleado_rep_ventas)
    SELECT ID_cliente, nombre_cliente, ciudad, pais, ID_empleado_rep_ventas
    FROM jardineria.cliente;

    INSERT INTO jardineria_staging.stg_vendedor (ID_empleado, Nombre_Vendedor, Puesto, Ciudad_Oficina, Pais_Oficina)
    SELECT e.ID_empleado,
           CONCAT(e.nombre, ' ', e.apellido1, IFNULL(CONCAT(' ', e.apellido2), '')),
           e.puesto, o.ciudad, o.pais
    FROM jardineria.empleado e
    JOIN jardineria.oficina o ON e.ID_oficina = o.ID_oficina;

    INSERT INTO jardineria_staging.stg_ventas_crudo (
        ID_detalle_pedido, ID_pedido, ID_producto, ID_cliente, ID_vendedor,
        Fecha_Pedido, Estado_Pedido, Numero_Linea, Cantidad, Precio_Unidad
    )
    SELECT dp.ID_detalle_pedido, p.ID_pedido, dp.ID_producto, p.ID_cliente, c.ID_empleado_rep_ventas,
           p.fecha_pedido, p.estado, dp.numero_linea, dp.cantidad, dp.precio_unidad
    FROM jardineria.detalle_pedido dp
    LEFT JOIN jardineria.pedido p ON dp.ID_pedido = p.ID_pedido
    LEFT JOIN jardineria.cliente c ON p.ID_cliente = c.ID_cliente;

    INSERT INTO jardineria_staging.stg_ventas (
        ID_detalle_pedido, ID_pedido, ID_producto, ID_cliente, ID_vendedor,
        Fecha_Pedido, Cantidad, Precio_Unidad
    )
    SELECT ID_detalle_pedido, ID_pedido, ID_producto, ID_cliente, ID_vendedor,
           Fecha_Pedido, Cantidad, Precio_Unidad
    FROM jardineria_staging.stg_ventas_crudo
    WHERE Estado_Pedido = 'Entregado';


    -- Validar que las extracciones estén completas.
    IF (SELECT COUNT(*) FROM jardineria_staging.stg_producto) <> (SELECT COUNT(*) FROM jardineria.producto)
     OR (SELECT COUNT(*) FROM jardineria_staging.stg_cliente) <> (SELECT COUNT(*) FROM jardineria.cliente)
     OR (SELECT COUNT(*) FROM jardineria_staging.stg_vendedor) <> (SELECT COUNT(*) FROM jardineria.empleado)
     OR (SELECT COUNT(*) FROM jardineria_staging.stg_ventas_crudo) <> (SELECT COUNT(*) FROM jardineria.detalle_pedido)
    THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Extracción incompleta'; END IF;

    IF p_independiente THEN
        COMMIT;
        SET SESSION SQL_SAFE_UPDATES = v_safe;
        DO RELEASE_LOCK('jardineria_etl_v3');
    END IF;
END //
DELIMITER ;

CALL sp_extraer_bronce(TRUE);

-- Resultado.
SELECT 'stg_producto' AS Tabla, COUNT(*) AS Registros FROM stg_producto
UNION ALL SELECT 'stg_cliente', COUNT(*) FROM stg_cliente
UNION ALL SELECT 'stg_vendedor', COUNT(*) FROM stg_vendedor
UNION ALL SELECT 'stg_ventas_crudo', COUNT(*) FROM stg_ventas_crudo
UNION ALL SELECT 'stg_ventas', COUNT(*) FROM stg_ventas;

-- Verificación de la extracción contra el origen. Diferencias esperadas: cero.
SELECT 'Productos' AS Tabla, (SELECT COUNT(*) FROM jardineria.producto) AS Origen,
       (SELECT COUNT(*) FROM stg_producto) AS Bronce
UNION ALL SELECT 'Clientes', (SELECT COUNT(*) FROM jardineria.cliente), (SELECT COUNT(*) FROM stg_cliente)
UNION ALL SELECT 'Empleados', (SELECT COUNT(*) FROM jardineria.empleado), (SELECT COUNT(*) FROM stg_vendedor)
UNION ALL SELECT 'Detalles', (SELECT COUNT(*) FROM jardineria.detalle_pedido), (SELECT COUNT(*) FROM stg_ventas_crudo);
