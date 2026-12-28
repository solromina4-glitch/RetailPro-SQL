
WITH FacturacionProductos AS (
    SELECT
        id_producto,
        SUM(cantidad * precio_unitario) AS total_facturado
    FROM detalle_ventas
    GROUP BY id_producto
),
PromedioProductos AS (
    SELECT
        AVG(total_facturado) AS promedio_general
    FROM FacturacionProductos
)

SELECT
    fp.id_producto,
    fp.total_facturado,
    pp.promedio_general,
    CASE
        WHEN fp.total_facturado > pp.promedio_general
            THEN 'Por encima'
        ELSE 'Por debajo'
    END AS clasificacion
FROM FacturacionProductos fp
CROSS JOIN PromedioProductos pp
ORDER BY fp.total_facturado DESC;
