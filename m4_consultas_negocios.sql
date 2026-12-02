 -- entregable 4 consultas en SQL

 -- Resumen ejecutivo mensual 

 
SELECT
MONTH(fecha_venta) AS mes,
SUM(cantidad * precio_unitario) AS total_facturado,
COUNT(id_venta) AS cantidad_pedidos,
AVG(cantidad * precio_unitario) AS ticket_promedio
FROM ventas
GROUP BY MONTH(fecha_venta)
ORDER BY mes;




-- ranking de productos (top 5 )

SELECT TOP (5)
id_producto,
SUM(cantidad) AS unidades_vendidas,
SUM(cantidad * precio_unitario) AS total_facturado
FROM ventas
GROUP BY id_producto
ORDER BY SUM(cantidad * precio_unitario) DESC;



--clientes recurrentes 

SELECT
id_cliente,
COUNT(*) AS cantidad_pedidos,
SUM(cantidad * precio_unitario) AS total_gastado
FROM ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1
ORDER BY cantidad_pedidos DESC, total_gastado DESC;



-- productos por encima o por debajo del promedio

WITH facturacion_por_producto AS (
SELECT id_producto,
SUM(cantidad * precio_unitario) AS total_facturado
FROM ventas
GROUP BY id_producto),
promedio_facturacion AS (
SELECT
AVG(total_facturado) AS promedio_total_por_producto
FROM facturacion_por_producto)
SELECT
fp.id_producto,
fp.total_facturado,
CAST(pf.promedio_total_por_producto AS DECIMAL(18, 2)) AS promedio_facturacion_por_producto,
CASE
WHEN fp.total_facturado > pf.promedio_total_por_producto THEN 'Por encima'
ELSE 'Por debajo'
END AS comparacion_con_el_promedio
FROM facturacion_por_producto AS fp
CROSS JOIN promedio_facturacion AS pf
ORDER BY fp.total_facturado DESC;

-- bloque de hallasgos 

-- En marzo de 2024 se facturaron 6.444 pesos en 10 pedidos con un tiket promedio de 644.40.

-- El id_producto 1 es el que mayor ventas genero con 3 unidades venidas y un total facturado de 3.600 junto con el id_producto 3 con 1.350.00.

-- Encontramos 5 clientes que realizaron mas de un pedido con un maximo de dos pedidos donde el cliente con id_cliente 1 genero el mayor gaasto acomulado.

