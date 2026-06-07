SELECT 
    v.id_venta,
    c.nombre AS cliente,
    c.correo,
    p.nombre AS producto,
    c.ciudad AS ciudad_cliente,
    vend.nombre AS vendedor
FROM normalizacion.ventas v
INNER JOIN normalizacion.clientes c ON v.id_cliente = c.id_cliente
INNER JOIN normalizacion.vendedores vend ON v.id_vendedor = vend.id_vendedor
INNER JOIN normalizacion.detalle_ventas dv ON v.id_venta = dv.id_venta
INNER JOIN normalizacion.productos p ON dv.id_producto = p.id_producto
ORDER BY v.id_venta, p.nombre;
