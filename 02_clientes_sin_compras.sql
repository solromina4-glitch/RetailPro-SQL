
USE RetailPro;
GO

-- PREENTREGA 5
-- CONSULTA 2: CLIENTES SIN COMPRAS
-- Identifica clientes que no tienen ventas registradas.

SELECT
    c.id_cliente,
    c.nombre,
    c.apellido,
    c.email
FROM clientes c
LEFT JOIN ventas v
    ON c.id_cliente = v.id_cliente
WHERE v.id_venta IS NULL;
