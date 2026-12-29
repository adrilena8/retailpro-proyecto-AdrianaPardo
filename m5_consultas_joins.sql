-- ══════════════════════════════════════════
-- RetailPro — Consultas con JOINs para el proyecto: Cruzando tablas para enriquecer el análisis
-- Autor: Adriana Elena Pardo Cadenas
-- Fecha: 28/12/2026
-- ══════════════════════════════════════════

-- Consulta 1: Vista general de ventas (INNER JOIN)
-- Propósito: integrar la información de ventas con clientes, productos y categorías
-- para obtener una base de datos que permita analizar el desempeño comercial.

-- Hallazgo: se obtuvieron 10 ventas registradas, con información de los clientes,
-- sus ciudades y las categorías de los productos. Esta información permite analizar
-- las ventas según ubicación geográfica y tipo de producto.

SELECT
    v.id_venta,
    v.fecha_venta,
    v.id_cliente,
    c.nombre,
    c.ciudad,
    p.nombre_producto,
    cat.nombre_categoria,
    v.cantidad,
    v.precio_unitario,
    (v.cantidad * v.precio_unitario) AS total_venta

FROM ventas v

INNER JOIN clientes c
    ON v.id_cliente = c.id_cliente

INNER JOIN productos p
    ON v.id_producto = p.id_producto

INNER JOIN categorias cat
    ON p.id_categoria = cat.id_categoria;

-- Consulta 2: Clientes sin ventas (LEFT JOIN)
-- Propósito: identificar clientes registrados que todavía no realizaron compras,
-- para que el área de CRM pueda implementar acciones de contacto y fidelización.

-- Hallazgo: se identificaron 2 clientes sin compras registradas: Julián Ortiz
-- y Sofía Paz. El área de CRM podría contactarlos para incentivar su primera compra.

SELECT
    c.nombre,
    c.email,
    c.fecha_registro

FROM clientes c

LEFT JOIN ventas v
    ON c.id_cliente = v.id_cliente

WHERE v.id_venta IS NULL;

-- Consulta 3: Productos sin ventas (LEFT JOIN)
-- Propósito: identificar productos del catálogo que no registran ventas,
-- para que el área de producto pueda evaluar su demanda y comercialización.

-- Hallazgo: se identificó 1 producto sin ventas registradas: Webcam HD,
-- perteneciente a la categoría Accesorios, con un precio de $65. El área de
-- producto podría evaluar acciones de promoción o revisar su demanda.

SELECT
    p.nombre_producto,
    cat.nombre_categoria,
    p.precio

FROM productos p

INNER JOIN categorias cat
    ON p.id_categoria = cat.id_categoria

LEFT JOIN ventas v
    ON p.id_producto = v.id_producto

WHERE v.id_venta IS NULL;

-- Consulta 4: Consolidado por período (UNION ALL)
-- Propósito: consolidar las ventas de dos períodos diferentes para comparar
-- los importes generados en cada uno.

-- Hallazgo: el primer período registró ventas por $3.230, mientras que el segundo
-- alcanzó $3.214. El primer período presentó un importe de ventas $16 superior.

SELECT
    canal,
    SUM(total) AS total_canal

FROM (

    SELECT
        fecha_venta,
        cantidad * precio_unitario AS total,
        'Período 1' AS canal
    FROM ventas
    WHERE fecha_venta BETWEEN '2024-03-05' AND '2024-03-09'

    UNION ALL

    SELECT
        fecha_venta,
        cantidad * precio_unitario AS total,
        'Período 2' AS canal
    FROM ventas
    WHERE fecha_venta BETWEEN '2024-03-10' AND '2024-03-15'

) AS consolidado

GROUP BY canal;









  
