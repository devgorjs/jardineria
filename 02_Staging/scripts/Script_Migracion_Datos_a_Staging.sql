USE jardineria_staging;

-- Insertar los productos cruzando con su categoría
INSERT INTO stg_producto (ID_producto, CodigoProducto, Nombre_Producto, Nombre_Categoria, Proveedor, Precio_Venta)
SELECT 
    p.ID_producto, 
    p.CodigoProducto, 
    p.nombre, 
    c.Desc_Categoria, 
    p.proveedor, 
    p.precio_venta
FROM jardineria.producto p
JOIN jardineria.Categoria_producto c ON p.Categoria = c.Id_Categoria;

-- Insertar los clientes
INSERT INTO stg_cliente (ID_cliente, Nombre_Cliente, Ciudad, Pais)
SELECT 
    ID_cliente, 
    nombre_cliente, 
    ciudad, 
    pais
FROM jardineria.cliente;

-- Insertar las ventas (Solo los pedidos entregados)
INSERT INTO stg_ventas (ID_detalle_pedido, ID_pedido, ID_producto, ID_cliente, Fecha_Pedido, Cantidad, Precio_Unidad)
SELECT 
    dp.ID_detalle_pedido, 
    p.ID_pedido, 
    dp.ID_producto, 
    p.ID_cliente, 
    p.fecha_pedido, 
    dp.cantidad, 
    dp.precio_unidad
FROM jardineria.detalle_pedido dp
JOIN jardineria.pedido p ON dp.ID_pedido = p.ID_pedido
WHERE p.estado = 'Entregado';