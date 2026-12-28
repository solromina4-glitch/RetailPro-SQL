
SELECT TOP 5
    dv.id_producto,
    SUM(dv.cantidad) AS unidades_vendidas,
    SUM(dv.cantidad * dv.precio_unitario) AS total_facturado
FROM detalle_ventas dv
GROUP BY dv.id_producto
ORDER BY total_facturado DESC;
