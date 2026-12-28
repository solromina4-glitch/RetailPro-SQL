
SELECT
    v.id_cliente,
    c.nombre,
    c.apellido,
    COUNT(*) AS cantidad_compras,
    SUM(v.total) AS total_comprado
FROM ventas v
INNER JOIN clientes c
    ON v.id_cliente = c.id_cliente
GROUP BY
    v.id_cliente,
    c.nombre,
    c.apellido
HAVING COUNT(*) > 1
ORDER BY cantidad_compras DESC;
