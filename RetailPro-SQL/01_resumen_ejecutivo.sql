
USE RetailPro;
GO

SELECT
    YEAR(fecha) AS anio,
    MONTH(fecha) AS mes,
    SUM(total) AS total_facturado,
    COUNT(*) AS cantidad_pedidos,
    AVG(total) AS ticket_promedio
FROM ventas
GROUP BY YEAR(fecha), MONTH(fecha)
ORDER BY anio, mes;
