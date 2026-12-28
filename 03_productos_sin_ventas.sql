
USE RetailPro;
GO

-- PREENTREGA 5
-- CONSULTA 3: PRODUCTOS SIN VENTAS
-- Identifica productos que no aparecen en ninguna venta.

SELECT
    p.id_producto,
    p.nombre,
    p.categoria,
    p.precio
FROM productos p
LEFT JOIN detalle_ventas dv
    ON p.id_producto = dv.id_producto
WHERE dv.id_producto IS NULL;
