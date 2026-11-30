-- EA3 Jardinería | ETL | MySQL 8.0 / 8.4
-- 02. Transformación / Plata
-- Reconstruye las tablas lim_* y la auditoría.
SET NAMES utf8mb4;

USE jardineria_staging;
DROP VIEW IF EXISTS vw_ventas_limpias;
DROP VIEW IF EXISTS vw_ventas_clasificadas;

-- 2. Estructura Plata
DROP TABLE IF EXISTS cat_paises;
CREATE TABLE cat_paises (
    pais_origen VARCHAR(50) PRIMARY KEY,
    pais_estandar VARCHAR(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO cat_paises (pais_origen, pais_estandar) VALUES
('Spain', 'España'),
('España', 'España'),
('USA', 'Estados Unidos'),
('EEUU', 'Estados Unidos'),
('France', 'Francia'),
('Francia', 'Francia'),
('United Kingdom', 'Reino Unido'),
('Inglaterra', 'Reino Unido'),
('Australia', 'Australia'),
('Japón', 'Japón');

DROP TABLE IF EXISTS etl_rechazos;
CREATE TABLE etl_rechazos (
    ID_Rechazo INT AUTO_INCREMENT PRIMARY KEY,
    ID_detalle_pedido INT NOT NULL UNIQUE,
    ID_pedido INT,
    ID_producto INT,
    Estado_Pedido VARCHAR(20),
    Monto_Afectado DECIMAL(15,2) NOT NULL,
    Motivo_Rechazo VARCHAR(150),
    Fecha_Registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS lim_producto;
CREATE TABLE lim_producto (
    ID_producto INT PRIMARY KEY,
    CodigoProducto VARCHAR(15) NOT NULL,
    Nombre_Producto VARCHAR(70) NOT NULL,
    Nombre_Categoria VARCHAR(50) NOT NULL,
    Proveedor VARCHAR(50),
    Precio_Venta DECIMAL(15,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS lim_cliente;
CREATE TABLE lim_cliente (
    ID_cliente INT PRIMARY KEY,
    Nombre_Cliente VARCHAR(50) NOT NULL,
    Ciudad VARCHAR(50) NOT NULL,
    Pais VARCHAR(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS lim_vendedor;
CREATE TABLE lim_vendedor (
    ID_empleado INT PRIMARY KEY,
    Nombre_Vendedor VARCHAR(100) NOT NULL,
    Puesto VARCHAR(50),
    Ciudad_Oficina VARCHAR(30),
    Pais_Oficina VARCHAR(50)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS lim_ventas;
CREATE TABLE lim_ventas (
    ID_Detalle_NK INT PRIMARY KEY,
    ID_Pedido_NK INT NOT NULL,
    ID_Producto_NK INT NOT NULL,
    ID_Cliente_NK INT NOT NULL,
    ID_Vendedor_NK INT NOT NULL,
    ID_Tiempo_SKey INT NOT NULL,
    Fecha_Pedido DATE NOT NULL,
    Cantidad_Vendida INT NOT NULL,
    Precio_Unidad DECIMAL(15,2) NOT NULL,
    Monto_Total DECIMAL(15,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Una sola clasificación por detalle, con prioridad de motivos.
CREATE OR REPLACE VIEW vw_ventas_clasificadas AS
SELECT x.*,
       CASE
         WHEN x.Estado_Pedido IS NULL OR x.Estado_Pedido <> 'Entregado'
           THEN 'Pedido no entregado o sin estado'
         WHEN x.Cantidad IS NULL OR x.Cantidad <= 0
           OR x.Precio_Unidad IS NULL OR x.Precio_Unidad <= 0
           OR x.Fecha_Pedido IS NULL THEN 'Cantidad, precio o fecha inválidos'
         WHEN lp.ID_producto IS NULL OR lc.ID_cliente IS NULL
           OR le.ID_empleado IS NULL THEN 'Dimensión sin correspondencia'
         WHEN x.Posicion > 1 THEN 'Detalle duplicado exacto'
         ELSE NULL
       END AS Motivo_Rechazo
FROM (
    SELECT sv.*,
           ROW_NUMBER() OVER (
             PARTITION BY ID_pedido, ID_producto, ID_cliente, ID_vendedor,
                          Fecha_Pedido, Estado_Pedido, Numero_Linea,
                          Cantidad, Precio_Unidad
             ORDER BY ID_detalle_pedido
           ) AS Posicion
    FROM stg_ventas_crudo sv
) x
LEFT JOIN lim_producto lp ON lp.ID_producto = x.ID_producto
LEFT JOIN lim_cliente lc ON lc.ID_cliente = x.ID_cliente
LEFT JOIN lim_vendedor le ON le.ID_empleado = x.ID_vendedor;

CREATE OR REPLACE VIEW vw_ventas_limpias AS
SELECT ID_detalle_pedido AS ID_Detalle_NK,
       ID_pedido AS ID_Pedido_NK, ID_producto AS ID_Producto_NK,
       ID_cliente AS ID_Cliente_NK, ID_vendedor AS ID_Vendedor_NK,
       CAST(DATE_FORMAT(Fecha_Pedido, '%Y%m%d') AS UNSIGNED) AS ID_Tiempo_SKey,
       Fecha_Pedido, CAST(Cantidad AS UNSIGNED) AS Cantidad_Vendida,
       CAST(Precio_Unidad AS DECIMAL(15,2)) AS Precio_Unidad,
       CAST(Cantidad * Precio_Unidad AS DECIMAL(15,2)) AS Monto_Total
FROM vw_ventas_clasificadas
WHERE Motivo_Rechazo IS NULL;


-- TRUE: fase manual con su propia transacción. FALSE: dentro del ETL completo.
DROP PROCEDURE IF EXISTS sp_transformar_plata;
DELIMITER //
CREATE PROCEDURE sp_transformar_plata(IN p_independiente BOOLEAN)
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
    -- 3.2 Refrescar Plata y auditoría de la carga actual
    DELETE FROM jardineria_staging.etl_rechazos;
    DELETE FROM jardineria_staging.lim_ventas;
    DELETE FROM jardineria_staging.lim_producto;
    DELETE FROM jardineria_staging.lim_cliente;
    DELETE FROM jardineria_staging.lim_vendedor;
    INSERT INTO jardineria_staging.lim_producto (ID_producto, CodigoProducto, Nombre_Producto, Nombre_Categoria, Proveedor, Precio_Venta)
    SELECT 
        ID_producto,
        TRIM(CodigoProducto),
        REPLACE(TRIM(Nombre_Producto), 'Âª', 'ª'),
        CASE TRIM(Nombre_Categoria)
            WHEN 'Herbaceas' THEN 'Herbáceas'
            WHEN 'Aromaticas' THEN 'Aromáticas'
            ELSE TRIM(Nombre_Categoria)
        END,
        TRIM(Proveedor),
        CAST(Precio_Venta AS DECIMAL(15,2))
    FROM jardineria_staging.stg_producto;

    INSERT INTO jardineria_staging.lim_cliente (ID_cliente, Nombre_Cliente, Ciudad, Pais)
    SELECT 
        sc.ID_cliente,
        TRIM(sc.Nombre_Cliente),
        TRIM(sc.Ciudad),
        COALESCE(cp.pais_estandar, NULLIF(TRIM(sc.Pais), ''), 'Sin dato')
    FROM jardineria_staging.stg_cliente sc
    LEFT JOIN jardineria_staging.cat_paises cp ON TRIM(sc.Pais) = cp.pais_origen;

    INSERT INTO jardineria_staging.lim_vendedor (ID_empleado, Nombre_Vendedor, Puesto, Ciudad_Oficina, Pais_Oficina)
    SELECT 
        sv.ID_empleado,
        TRIM(sv.Nombre_Vendedor),
        TRIM(sv.Puesto),
        TRIM(sv.Ciudad_Oficina),
        COALESCE(cp.pais_estandar, TRIM(sv.Pais_Oficina))
    FROM jardineria_staging.stg_vendedor sv
    LEFT JOIN jardineria_staging.cat_paises cp ON TRIM(sv.Pais_Oficina) = cp.pais_origen;

    INSERT INTO jardineria_staging.etl_rechazos (ID_detalle_pedido, ID_pedido, ID_producto,
                              Estado_Pedido, Monto_Afectado, Motivo_Rechazo)
    SELECT ID_detalle_pedido, ID_pedido, ID_producto, Estado_Pedido,
           COALESCE(Cantidad * Precio_Unidad, 0), Motivo_Rechazo
    FROM jardineria_staging.vw_ventas_clasificadas WHERE Motivo_Rechazo IS NOT NULL;

    INSERT INTO jardineria_staging.lim_ventas SELECT * FROM jardineria_staging.vw_ventas_limpias;

    -- Verificar que cada detalle esté en Plata o en rechazos, pero no en ambos.
    IF (SELECT COUNT(*) FROM jardineria_staging.stg_ventas_crudo) <>
       ((SELECT COUNT(*) FROM jardineria_staging.lim_ventas) + (SELECT COUNT(*) FROM jardineria_staging.etl_rechazos))
     OR COALESCE((SELECT SUM(Cantidad * Precio_Unidad) FROM jardineria_staging.stg_ventas_crudo),0) <>
       (COALESCE((SELECT SUM(Monto_Total) FROM jardineria_staging.lim_ventas),0) +
        COALESCE((SELECT SUM(Monto_Afectado) FROM jardineria_staging.etl_rechazos),0))
     OR EXISTS (SELECT 1 FROM jardineria_staging.stg_ventas_crudo b
                LEFT JOIN jardineria_staging.lim_ventas l ON l.ID_Detalle_NK = b.ID_detalle_pedido
                LEFT JOIN jardineria_staging.etl_rechazos r ON r.ID_detalle_pedido = b.ID_detalle_pedido
                WHERE (l.ID_Detalle_NK IS NULL AND r.ID_detalle_pedido IS NULL)
                   OR (l.ID_Detalle_NK IS NOT NULL AND r.ID_detalle_pedido IS NOT NULL))
    THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error de reconciliación Bronce-Plata'; END IF;
    IF p_independiente THEN
        COMMIT;
        SET SESSION SQL_SAFE_UPDATES = v_safe;
        DO RELEASE_LOCK('jardineria_etl_v3');
    END IF;
END //
DELIMITER ;

CALL sp_transformar_plata(TRUE);

-- Perfilado de Bronce y duplicado detectado.
SELECT '1. Productos con espacios sobrantes' AS Hallazgo_Perfilado, COUNT(*) AS Cantidad
FROM stg_producto WHERE CHAR_LENGTH(Nombre_Producto) <> CHAR_LENGTH(TRIM(Nombre_Producto))
UNION ALL
SELECT '2. Categorías sin tilde', COUNT(*) FROM jardineria.categoria_producto
WHERE Desc_Categoria IN ('Herbaceas','Aromaticas')
UNION ALL
SELECT '3. Países distintos en inglés (clientes)', COUNT(DISTINCT Pais) FROM stg_cliente
WHERE Pais IN ('Spain','USA','France','United Kingdom')
UNION ALL
SELECT '4. Líneas no entregadas', COUNT(*) FROM stg_ventas_crudo WHERE Estado_Pedido <> 'Entregado'
UNION ALL
SELECT '5. Duplicados exactos excluidos', COUNT(*) FROM etl_rechazos
WHERE Motivo_Rechazo = 'Detalle duplicado exacto';

-- Evidencia del duplicado original
SELECT * FROM stg_ventas_crudo WHERE ID_pedido = 101 AND ID_producto = 87 ORDER BY ID_detalle_pedido;

-- Conteos de Plata y auditoría.
SELECT 'lim_producto' AS Tabla, COUNT(*) AS Registros FROM lim_producto
UNION ALL SELECT 'lim_cliente', COUNT(*) FROM lim_cliente
UNION ALL SELECT 'lim_vendedor', COUNT(*) FROM lim_vendedor
UNION ALL SELECT 'lim_ventas', COUNT(*) FROM lim_ventas
UNION ALL SELECT 'etl_rechazos', COUNT(*) FROM etl_rechazos;
SELECT Motivo_Rechazo, Estado_Pedido, COUNT(*) AS Registros, SUM(Monto_Afectado) AS Monto
FROM etl_rechazos GROUP BY Motivo_Rechazo, Estado_Pedido;
