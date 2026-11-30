-- EA3 Jardinería | ETL | MySQL 8.0 / 8.4
-- 03. Carga / Oro
-- Conserva las dimensiones existentes y recarga los hechos.
SET NAMES utf8mb4;

CREATE DATABASE IF NOT EXISTS jardineria_datamart CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE jardineria_datamart;
CREATE TABLE IF NOT EXISTS Dim_Producto (
    ID_Producto_SKey INT AUTO_INCREMENT PRIMARY KEY,
    ID_Producto_NK INT NOT NULL UNIQUE,
    Codigo_Producto VARCHAR(15) NOT NULL,
    Nombre_Producto VARCHAR(70) NOT NULL,
    Nombre_Categoria VARCHAR(50) NOT NULL,
    Proveedor VARCHAR(50),
    Precio_Venta DECIMAL(15,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS Dim_Cliente (
    ID_Cliente_SKey INT AUTO_INCREMENT PRIMARY KEY,
    ID_Cliente_NK INT NOT NULL UNIQUE,
    Nombre_Cliente VARCHAR(50) NOT NULL,
    Ciudad VARCHAR(50) NOT NULL,
    Pais VARCHAR(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS Dim_Vendedor (
    ID_Vendedor_SKey INT AUTO_INCREMENT PRIMARY KEY,
    ID_Vendedor_NK INT NOT NULL UNIQUE,
    Nombre_Vendedor VARCHAR(100) NOT NULL,
    Puesto VARCHAR(50),
    Ciudad_Oficina VARCHAR(30),
    Pais_Oficina VARCHAR(50)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS Dim_Tiempo (
    ID_Tiempo_SKey INT PRIMARY KEY,
    Fecha_Completa DATE NOT NULL UNIQUE,
    Anio INT NOT NULL,
    Mes INT NOT NULL,
    Nombre_Mes VARCHAR(15) NOT NULL,
    Trimestre INT NOT NULL,
    Dia INT NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS Fact_Ventas (
    ID_Venta_SKey INT AUTO_INCREMENT PRIMARY KEY,
    ID_Tiempo_SKey INT NOT NULL,
    ID_Producto_SKey INT NOT NULL,
    ID_Cliente_SKey INT NOT NULL,
    ID_Vendedor_SKey INT NOT NULL,
    ID_Pedido_NK INT NOT NULL,
    ID_Detalle_NK INT NOT NULL UNIQUE,
    Cantidad_Vendida INT NOT NULL,
    Precio_Unidad DECIMAL(15,2) NOT NULL,
    Monto_Total DECIMAL(15,2) NOT NULL,
    CONSTRAINT fk_ventas_tiempo FOREIGN KEY (ID_Tiempo_SKey) REFERENCES Dim_Tiempo(ID_Tiempo_SKey),
    CONSTRAINT fk_ventas_producto FOREIGN KEY (ID_Producto_SKey) REFERENCES Dim_Producto(ID_Producto_SKey),
    CONSTRAINT fk_ventas_cliente FOREIGN KEY (ID_Cliente_SKey) REFERENCES Dim_Cliente(ID_Cliente_SKey),
    CONSTRAINT fk_ventas_vendedor FOREIGN KEY (ID_Vendedor_SKey) REFERENCES Dim_Vendedor(ID_Vendedor_SKey)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;



-- TRUE: fase manual con su propia transacción. FALSE: dentro del ETL completo.
DROP PROCEDURE IF EXISTS sp_cargar_oro;
DELIMITER //
CREATE PROCEDURE sp_cargar_oro(IN p_independiente BOOLEAN)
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
    -- 3.3 Actualizar dimensiones (SCD 1) y reconstruir hechos
    INSERT INTO Dim_Producto (ID_Producto_NK, Codigo_Producto, Nombre_Producto, Nombre_Categoria, Proveedor, Precio_Venta)
    SELECT ID_producto, CodigoProducto, Nombre_Producto, Nombre_Categoria, Proveedor, Precio_Venta
    FROM jardineria_staging.lim_producto
    ON DUPLICATE KEY UPDATE
        Codigo_Producto = VALUES(Codigo_Producto),
        Nombre_Producto = VALUES(Nombre_Producto),
        Nombre_Categoria = VALUES(Nombre_Categoria),
        Proveedor = VALUES(Proveedor),
        Precio_Venta = VALUES(Precio_Venta);

    INSERT INTO Dim_Cliente (ID_Cliente_NK, Nombre_Cliente, Ciudad, Pais)
    SELECT ID_cliente, Nombre_Cliente, Ciudad, Pais
    FROM jardineria_staging.lim_cliente
    ON DUPLICATE KEY UPDATE
        Nombre_Cliente = VALUES(Nombre_Cliente),
        Ciudad = VALUES(Ciudad),
        Pais = VALUES(Pais);

    INSERT INTO Dim_Vendedor (ID_Vendedor_NK, Nombre_Vendedor, Puesto, Ciudad_Oficina, Pais_Oficina)
    SELECT ID_empleado, Nombre_Vendedor, Puesto, Ciudad_Oficina, Pais_Oficina
    FROM jardineria_staging.lim_vendedor
    ON DUPLICATE KEY UPDATE
        Nombre_Vendedor = VALUES(Nombre_Vendedor),
        Puesto = VALUES(Puesto),
        Ciudad_Oficina = VALUES(Ciudad_Oficina),
        Pais_Oficina = VALUES(Pais_Oficina);

    INSERT INTO Dim_Tiempo (ID_Tiempo_SKey, Fecha_Completa, Anio, Mes, Nombre_Mes, Trimestre, Dia)
    SELECT DISTINCT
        ID_Tiempo_SKey,
        Fecha_Pedido,
        YEAR(Fecha_Pedido),
        MONTH(Fecha_Pedido),
        CASE MONTH(Fecha_Pedido)
            WHEN 1 THEN 'Enero' WHEN 2 THEN 'Febrero' WHEN 3 THEN 'Marzo'
            WHEN 4 THEN 'Abril' WHEN 5 THEN 'Mayo' WHEN 6 THEN 'Junio'
            WHEN 7 THEN 'Julio' WHEN 8 THEN 'Agosto' WHEN 9 THEN 'Septiembre'
            WHEN 10 THEN 'Octubre' WHEN 11 THEN 'Noviembre' WHEN 12 THEN 'Diciembre'
        END,
        QUARTER(Fecha_Pedido),
        DAY(Fecha_Pedido)
    FROM jardineria_staging.lim_ventas
    ORDER BY Fecha_Pedido
    ON DUPLICATE KEY UPDATE Fecha_Completa = VALUES(Fecha_Completa);

    DELETE FROM Fact_Ventas;
    INSERT INTO Fact_Ventas (
        ID_Tiempo_SKey, ID_Producto_SKey, ID_Cliente_SKey, ID_Vendedor_SKey,
        ID_Pedido_NK, ID_Detalle_NK, Cantidad_Vendida, Precio_Unidad, Monto_Total
    )
    SELECT 
        lv.ID_Tiempo_SKey,
        dp.ID_Producto_SKey,
        dc.ID_Cliente_SKey,
        dv.ID_Vendedor_SKey,
        lv.ID_Pedido_NK,
        lv.ID_Detalle_NK,
        lv.Cantidad_Vendida,
        lv.Precio_Unidad,
        lv.Monto_Total
    FROM jardineria_staging.lim_ventas lv
    JOIN Dim_Producto dp ON lv.ID_Producto_NK = dp.ID_Producto_NK
    JOIN Dim_Cliente dc ON lv.ID_Cliente_NK = dc.ID_Cliente_NK
    JOIN Dim_Vendedor dv ON lv.ID_Vendedor_NK = dv.ID_Vendedor_NK
    JOIN Dim_Tiempo dt ON lv.ID_Tiempo_SKey = dt.ID_Tiempo_SKey;


    -- 3.4 Validaciones: cada detalle tiene un destino y los montos cuadran.
    IF (SELECT COUNT(*) FROM jardineria_staging.stg_ventas_crudo) <>
       ((SELECT COUNT(*) FROM jardineria_staging.lim_ventas) + (SELECT COUNT(*) FROM jardineria_staging.etl_rechazos))
     OR (SELECT COUNT(*) FROM jardineria_staging.lim_ventas) <> (SELECT COUNT(*) FROM Fact_Ventas)
     OR COALESCE((SELECT SUM(Cantidad * Precio_Unidad) FROM jardineria_staging.stg_ventas_crudo),0) <>
       (COALESCE((SELECT SUM(Monto_Total) FROM jardineria_staging.lim_ventas),0) +
        COALESCE((SELECT SUM(Monto_Afectado) FROM jardineria_staging.etl_rechazos),0))
     OR COALESCE((SELECT SUM(Monto_Total) FROM jardineria_staging.lim_ventas),0) <>
        COALESCE((SELECT SUM(Monto_Total) FROM Fact_Ventas),0)
     OR EXISTS (SELECT 1 FROM jardineria_staging.stg_ventas_crudo b
                LEFT JOIN jardineria_staging.lim_ventas l ON l.ID_Detalle_NK = b.ID_detalle_pedido
                LEFT JOIN jardineria_staging.etl_rechazos r ON r.ID_detalle_pedido = b.ID_detalle_pedido
                WHERE (l.ID_Detalle_NK IS NULL AND r.ID_detalle_pedido IS NULL)
                   OR (l.ID_Detalle_NK IS NOT NULL AND r.ID_detalle_pedido IS NOT NULL))
     OR EXISTS (SELECT 1 FROM jardineria_staging.lim_ventas l
                LEFT JOIN Fact_Ventas f ON f.ID_Detalle_NK = l.ID_Detalle_NK
                WHERE f.ID_Detalle_NK IS NULL OR f.Monto_Total <> l.Monto_Total
                  OR f.Cantidad_Vendida <> l.Cantidad_Vendida
                  OR f.Precio_Unidad <> l.Precio_Unidad)
    THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error de reconciliación ETL'; END IF;
    IF p_independiente THEN
        COMMIT;
        SET SESSION SQL_SAFE_UPDATES = v_safe;
        DO RELEASE_LOCK('jardineria_etl_v3');
    END IF;
END //
DELIMITER ;

CALL sp_cargar_oro(TRUE);

-- Resultados.
SELECT 'Dim_Producto' AS Tabla, COUNT(*) AS Registros FROM Dim_Producto
UNION ALL SELECT 'Dim_Cliente', COUNT(*) FROM Dim_Cliente
UNION ALL SELECT 'Dim_Vendedor', COUNT(*) FROM Dim_Vendedor
UNION ALL SELECT 'Dim_Tiempo', COUNT(*) FROM Dim_Tiempo
UNION ALL SELECT 'Fact_Ventas', COUNT(*) FROM Fact_Ventas;
