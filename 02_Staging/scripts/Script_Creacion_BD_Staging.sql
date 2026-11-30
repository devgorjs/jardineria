-- 1. Crear la base de datos Staging 
CREATE DATABASE IF NOT EXISTS jardineria_staging;
USE jardineria_staging;

-- 2. Crear la tabla de Productos
CREATE TABLE stg_producto (
    ID_producto INT,
    CodigoProducto VARCHAR(15),
    Nombre_Producto VARCHAR(70),
    Nombre_Categoria VARCHAR(50),
    Proveedor VARCHAR(50),
    Precio_Venta NUMERIC(15,2)
);

-- 3. Crear la tabla de Clientes
CREATE TABLE stg_cliente (
    ID_cliente INT,
    Nombre_Cliente VARCHAR(50),
    Ciudad VARCHAR(50),
    Pais VARCHAR(50)
);

-- 4. Crear la tabla de Ventas
CREATE TABLE stg_ventas (
    ID_detalle_pedido INT,
    ID_pedido INT,
    ID_producto INT,
    ID_cliente INT,
    Fecha_Pedido DATE,
    Cantidad INT,
    Precio_Unidad NUMERIC(15,2)
);