USE Ventas_Tech_DB;

--Consulta 1 - Resumen ejecutivo mensual 

SELECT
MONTH(fecha_venta) AS mes,
SUM(cantidad * precio_unitario) AS total_facturado,
COUNT(*) AS cantidad_pedidos,
AVG(cantidad * precio_unitario) AS ticket_promedio
FROM ventas
GROUP BY MONTH(fecha_venta)
ORDER BY mes ASC;

--Consulta 2 - Ranking de productos
SELECT TOP (5)
id_producto,
SUM(cantidad) AS unidades_vendidas,
    SUM(cantidad * precio_unitario) AS total_facturado
FROM ventas
GROUP BY id_producto
ORDER BY total_facturado DESC;

--Consulta 3 - Clientes recurrentes

SELECT
    id_cliente,
    COUNT(*) AS cantidad_pedidos,
    SUM(cantidad * precio_unitario) AS total_gastado
FROM ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1
ORDER BY total_gastado DESC;

--Consulta 4 - Productos por encima o por debajo del promedio
WITH facturacion_por_producto AS (
    SELECT
        id_producto,
        SUM(cantidad * precio_unitario) AS total_facturado
    FROM ventas
    GROUP BY id_producto
)

SELECT
    id_producto,
    total_facturado,
    CASE
        WHEN total_facturado > (
            SELECT AVG(total_facturado)
            FROM facturacion_por_producto
        )
        THEN 'Por encima'
        ELSE 'Por debajo'
    END AS comparacion_promedio
FROM facturacion_por_producto
ORDER BY total_facturado DESC;

--Bloque de cierre - Hallazgos

--1-El producto 1 fue el que más facturó,
--ya que generó $3.600,00, que representa casi el 
--55,9% de la facturación total.

--2-Los cinco clientes realizaron dos compras,
--por lo que el 100% de los clientes registrados
--en las ventas analizadas se pueden considerar
--como recurrentes.

--3-Los productos 1 y 3 generaron, entre ambos,
--$4.950, lo que equivale al 76,8% de la facturación total,
--lo cual evidencia una distribución desigual de los ingresos
--entre los productos.











