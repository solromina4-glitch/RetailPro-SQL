
USE RetailPro;
GO

-- PREENTREGA 5
-- CONSULTA 1: VISTA BASE CON INNER JOIN
-- Combina ventas, clientes y productos.

SELECT
    v.id_venta,
    v.fecha,
    c.id_cliente,
    c.nombre,
    c.apellido,
    p.id_producto,
    p.nombre AS producto,
    dv.cantidad,
    dv.precio_unitario,
    (dv.cantidad * dv.precio_unitario) AS subtotal
FROM ventas v
INNER JOIN clientes c
    ON v.id_cliente = c.id_cliente
INNER JOIN detalle_ventas dv
    ON v.id_venta = dv.id_venta
INNER JOIN productos p
    ON dv.id_producto = p.id_producto
ORDER BY v.id_venta;
