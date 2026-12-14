-- PRE-ENTREGA MÓDULO 4
-- Consultas SQL de negocio
-- Base de datos: Ventas_Tech_DB

-- CONSULTA 1: RESUMEN EJECUTIVO MENSUAL

SELECT
    MONTH(fecha_venta) AS mes,
    SUM(cantidad * precio_unitario) AS total_facturado,
    COUNT(DISTINCT id_venta) AS cantidad_pedidos,
    AVG(cantidad * precio_unitario) AS ticket_promedio
FROM ventas
GROUP BY MONTH(fecha_venta)
ORDER BY mes;


-- CONSULTA 2: RANKING DE PRODUCTOS

SELECT TOP 5
    id_producto,
    SUM(cantidad) AS unidades_vendidas,
    SUM(cantidad * precio_unitario) AS total_facturado
FROM ventas
GROUP BY id_producto
ORDER BY total_facturado DESC;


-- CONSULTA 3: CLIENTES RECURRENTES


SELECT
    id_cliente,
    COUNT(*) AS cantidad_pedidos,
    SUM(cantidad * precio_unitario) AS total_gastado
FROM ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1
ORDER BY cantidad_pedidos DESC;


-- CONSULTA 4: PRODUCTOS POR ENCIMA/DEBAJO DEL PROMEDIO


WITH total_por_producto AS (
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
            FROM total_por_producto
        )
        THEN 'Por encima'
        ELSE 'Por debajo'
    END AS comparacion_promedio
FROM total_por_producto
ORDER BY total_facturado DESC;


-- HALLAZGOS DE NEGOCIO


-- 1. El producto 1 fue el que más facturó, generando $3.600.

-- 2. Los productos 1 y 3 sumaron $4.950 de los $6.444 facturados.

-- 3. Los cinco clientes realizaron dos pedidos cada uno.

-- 4. El cliente 1 fue quien más gastó, con $2.640.
