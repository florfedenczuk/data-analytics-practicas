
USE Ventas_Tech_DB;
GO

-- CONSULTA 1: RESUMEN EJECUTIVO MENSUAL

SELECT
    MONTH(fecha_venta) AS mes,
    SUM(cantidad * precio_unitario) AS total_facturado,
    COUNT(*) AS cantidad_pedidos,
    AVG(cantidad * precio_unitario) AS ticket_promedio
FROM dbo.ventas
GROUP BY MONTH(fecha_venta)
ORDER BY mes;

-- CONSULTA 2: RANKING DE PRODUCTOS

SELECT TOP 5
    id_producto,
    SUM(cantidad) AS unidades_vendidas,
    SUM(cantidad * precio_unitario) AS total_facturado
FROM dbo.ventas
GROUP BY id_producto
ORDER BY total_facturado DESC;

-- CONSULTA 3: CLIENTES RECURRENTES

SELECT
    id_cliente,
    COUNT(*) AS cantidad_pedidos,
    SUM(cantidad * precio_unitario) AS total_gastado
FROM dbo.ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1
ORDER BY cantidad_pedidos DESC;

-- CONSULTA 4: PRODUCTOS POR ENCIMA O POR DEBAJO DEL PROMEDIO

WITH facturacion_producto AS (
    SELECT
        id_producto,
        SUM(cantidad * precio_unitario) AS total_facturado
    FROM dbo.ventas
    GROUP BY id_producto
)

SELECT
    id_producto,
    total_facturado,
    CASE
        WHEN total_facturado > (
            SELECT AVG(total_facturado)
            FROM facturacion_producto
        ) THEN 'Por encima'
        WHEN total_facturado < (
            SELECT AVG(total_facturado)
            FROM facturacion_producto
        ) THEN 'Por debajo'
        ELSE 'Igual al promedio'
    END AS comparacion_promedio
FROM facturacion_producto
ORDER BY total_facturado DESC;
-- HALLAZGOS DE NEGOCIO
-- =====================================================

-- 1. El producto 1 genero $3.600 y representa el 55,87% de la facturacion total.

-- 2. Solo dos de seis productos superan el promedio de facturacion de $1.074.-
-- Los productos 1 y 3 concentran el 76,82% de los ingresos totales

-- 3. Los cinco clientes realizaron dos compras cada uno. El cliente 1 fue el de mayor gasto con $2.640 y el cliente 5 con $2.100.