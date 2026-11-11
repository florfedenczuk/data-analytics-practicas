
-- =====================================================
-- PRE-ENTREGA 5: CRUZANDO TABLAS PARA ENRIQUECER EL ANÁLISIS
-- =====================================================

-- Consulta 1: Vista base del proyecto (INNER JOIN)
-- Propósito: integrar ventas, clientes, productos y categorías
-- para obtener una vista completa del negocio.

SELECT
    v.fecha_venta,
    c.id_cliente,
    c.nombre AS nombre_cliente,
    c.email,
    c.ciudad,
    p.id_producto,
    p.nombre_producto,
    cat.nombre_categoria,
    v.cantidad,
    v.precio_unitario,
    (v.cantidad * v.precio_unitario) AS total_venta
FROM dbo.ventas AS v
INNER JOIN dbo.clientes AS c
    ON v.id_cliente = c.id_cliente
INNER JOIN dbo.productos AS p
    ON v.id_producto = p.id_producto
INNER JOIN dbo.categorias AS cat
    ON p.id_categoria = cat.id_categoria
ORDER BY v.fecha_venta;

-- Hallazgo: la vista integra la información de las 10 ventas
-- con los datos de clientes, productos y categorías.


-- Consulta 2: Clientes sin ventas (LEFT JOIN)
-- Propósito: detectar clientes registrados que nunca realizaron compras.

SELECT
    c.nombre,
    c.email,
    c.fecha_registro
FROM dbo.clientes AS c
LEFT JOIN dbo.ventas AS v
    ON c.id_cliente = v.id_cliente
WHERE v.id_cliente IS NULL;

-- Hallazgo: no se encontraron clientes sin compras entre los 5 registrados.
-- CRM no presenta clientes pendientes de activar en esta base de datos.


-- Consulta 3: Productos sin ventas (LEFT JOIN)
-- Propósito: detectar productos del catálogo que no registran ventas.

SELECT
    p.nombre_producto,
    cat.nombre_categoria,
    p.precio
FROM dbo.productos AS p
LEFT JOIN dbo.ventas AS v
    ON p.id_producto = v.id_producto
INNER JOIN dbo.categorias AS cat
    ON p.id_categoria = cat.id_categoria
WHERE v.id_producto IS NULL;

-- Hallazgo: no se encontraron productos sin ventas entre los 6 artículos.
-- El área de producto puede confirmar que todo el catálogo tuvo movimiento.


-- Consulta 4: Consolidado por canal (UNION ALL)
-- Propósito: comparar la facturación de dos períodos de ventas.

SELECT
    canal,
    SUM(total) AS total_canal
FROM (
    SELECT
        fecha_venta,
        cantidad * precio_unitario AS total,
        'Periodo 1' AS canal
    FROM dbo.ventas
    WHERE fecha_venta < '2024-03-11'

    UNION ALL

    SELECT
        fecha_venta,
        cantidad * precio_unitario AS total,
        'Periodo 2' AS canal
    FROM dbo.ventas
    WHERE fecha_venta >= '2024-03-11'
) AS consolidado
GROUP BY canal;

-- Hallazgo: el Periodo 1 facturó $3.620 y el Periodo 2 $2.824.
-- El primer período superó al segundo en $796.
