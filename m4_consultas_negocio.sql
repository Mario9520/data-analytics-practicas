 -- entregable 4 consultas en SQL

 -- Este módulo contiene consultas SQL para analizar la información comercial de la empresa retail pro con la base de datos ventas_tech_db. 
 -- El trabajo se realiza únicamente sobre la tabla ventas, utilizando los identificadores de clientes y productos,
 
 -- Cómo ejecutar el archivo

--  1. Ejecutar primero el script del Módulo 3 para crear la base de datos y cargar los registros.
--  2. Abrir m4_consultas_negocio.sql en SSMS o Azure Data Studio.
--  3. Ejecutar el archivo completo. La instrucción USE ventas_tech_db selecciona la base de datos de trabajo.
--  4. Revisar los resultados de cada bloque SELECT en la herramienta SQL.
--  Importante: el script utiliza GO y TOP, elementos de la sintaxis de SQL Server. No debe ejecutarse sin adaptaciones en PostgreSQL o MySQL.
 
 
 -- Resumen ejecutivo mensual 

 
SELECT
MONTH(fecha_venta) AS mes,
SUM(cantidad * precio_unitario) AS total_facturado,
COUNT(id_venta) AS cantidad_pedidos,
AVG(cantidad * precio_unitario) AS ticket_promedio
FROM ventas
GROUP BY MONTH(fecha_venta)
ORDER BY mes;




-- ranking top 5 de productos 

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

-- Bloque de hayazgos 

-- En marzo de 2024 se facturaron 6.444 pesos en 10 pedidos con un ticket promedio de 644.40.

-- El id_producto 1 es el que mayor ventas genero con 3 unidades venidas y un total facturado de 3.600 junto con el id_producto 3 con 1.350.00.

-- Encontramos 5 clientes que realizaron mas de un pedido con un maximo de dos pedidos donde el cliente con id_cliente 1 genero el mayor gasto acomulado.

