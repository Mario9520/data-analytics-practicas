--Consulta 1 - Vista base del proyecto (INNER JOIN)

SELECT
v.fecha_venta,
v.id_cliente,
c.nombre AS nombre_cliente,
c.ciudad,
p.nombre_producto AS descripcion_producto,
cat.nombre_categoria AS categoria_producto,
v.cantidad,
v.precio_unitario,
CAST(v.cantidad * v.precio_unitario AS DECIMAL(12,2)) AS total_venta
FROM ventas AS v
INNER JOIN clientes AS c
ON v.id_cliente = c.id_cliente
INNER JOIN productos AS p
ON v.id_producto = p.id_producto
INNER JOIN categorias AS cat
ON p.id_categoria = cat.id_categoria
ORDER BY v.fecha_venta, v.id_venta;
-- esta consulta devuevle 10 ventas, todas estan asociados entre si cliente, producto y ctegoria


--Consulta 2 — Clientes sin ventas (LEFT JOIN) 


SELECT
c.nombre AS nombre_cliente,
c.email,
c.fecha_registro
FROM clientes AS c
LEFT JOIN ventas AS v
ON c.id_cliente = v.id_cliente
WHERE v.id_venta IS NULL;
-- esta consulta no devuelve filas por que los 5 clientes de la database estan al menos una vez en la tabla ventas


-- Productos sin ventas (LEFT JOIN) 

SELECT
p.nombre_producto,
cat.nombre_categoria AS categoria,
p.precio
FROM productos AS p
INNER JOIN categorias AS cat
ON p.id_categoria = cat.id_categoria
LEFT JOIN ventas AS v
ON p.id_producto = v.id_producto
WHERE v.id_venta IS NULL;
GO
--esta consulta no devuelve filas los seis productos cargados aparecen al menos una vez en la tabla ventas.



--CONSULTA 4 - CONSOLIDADO POR ORIGEN (UNION ALL)

WITH ventas_por_origen AS (
SELECT
'Ventas del 1 al 10 de marzo' AS origen,
cantidad * precio_unitario AS total_venta
FROM ventas
WHERE fecha_venta >= '2024-03-01'
AND fecha_venta <  '2024-03-11'

UNION ALL
SELECT
'Ventas del 11 al 31 de marzo' AS origen,
cantidad * precio_unitario AS total_venta
FROM ventas
WHERE fecha_venta >= '2024-03-11'
AND fecha_venta <  '2024-04-01')
SELECT
origen,
CAST(SUM(total_venta) AS DECIMAL(12,2)) AS total_facturado
FROM ventas_por_origen
GROUP BY origen
ORDER BY origen;
-- esta consulta arrja las ventas del 1 al 10 de marzo suman 3620.00 y las del 11 al 31 de marzo suman 2824.00. La facturación total es 6444.00.
