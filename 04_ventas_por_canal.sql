
USE RetailPro;
GO

-- PREENTREGA 5
-- CONSULTA 4: FACTURACION POR CANAL
-- Une las ventas de Tienda y Online.
-- Agrupa los resultados y calcula el total por canal.

WITH VentasPorCanal AS (

    SELECT
        canal,
        total
    FROM ventas
    WHERE canal = 'Tienda'

    UNION ALL

    SELECT
        canal,
        total
    FROM ventas
    WHERE canal = 'Online'
)

SELECT
    canal,
    SUM(total) AS total_facturado,
    COUNT(*) AS cantidad_pedidos
FROM VentasPorCanal
GROUP BY canal
ORDER BY canal;
