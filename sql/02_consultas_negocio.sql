-- 1. Top 10 productos con mayor volumen de ingresos
SELECT 
    p.product_id,
    p.product_name,
    SUM(od.sales) AS total_sales
FROM 
    products p
JOIN 
    order_details od ON p.product_id = od.product_id
GROUP BY 
    p.product_id,
    p.product_name
ORDER BY 
    total_sales DESC
LIMIT 10;


-- 2. Top 5 Clientes VIP (Mayor volumen de compra)
SELECT 
    c.customer_id,
    c.customer_name,
    c.segment,
    SUM(od.sales) AS total_gastado
FROM 
    customers c
JOIN 
    orders o ON c.customer_id = o.customer_id
JOIN 
    order_details od ON o.order_id = od.order_id
GROUP BY 
    c.customer_id,
    c.customer_name,
    c.segment
ORDER BY 
    total_gastado DESC
LIMIT 5;

-- 3. Ventas totales por Categoría y Subcategoría
SELECT 
    p.category,
    p.sub_category,
    SUM(od.sales) AS total_ventas
FROM 
    products p
JOIN 
    order_details od ON p.product_id = od.product_id
GROUP BY 
    p.category,
    p.sub_category
ORDER BY 
    total_ventas DESC;

-- 4. Evolución de ventas año tras año (Crecimiento de la empresa)
SELECT 
    EXTRACT(YEAR FROM o.order_date) AS anio,
    SUM(od.sales) AS ingresos_totales
FROM 
    orders o
JOIN 
    order_details od ON o.order_id = od.order_id
GROUP BY 
    EXTRACT(YEAR FROM o.order_date)
ORDER BY 
    anio ASC;
-- 5. Ingresos totales por Región (Análisis Geográfico)
SELECT 
    o.region,
    SUM(od.sales) AS ventas_totales
FROM 
    orders o
JOIN 
    order_details od ON o.order_id = od.order_id
GROUP BY 
    o.region
ORDER BY 
    ventas_totales DESC;
-- 6. Total de pedidos, ventas y ticket promedio por Segmento de Cliente
SELECT
    c.segment,
    COUNT(DISTINCT o.order_id) AS total_pedidos,
    SUM(od.sales) AS ventas_totales,
    ROUND(SUM(od.sales) / COUNT(DISTINCT o.order_id), 2) AS ticket_promedio
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_details od ON o.order_id = od.order_id
GROUP BY c.segment
ORDER BY ventas_totales DESC;

-- 7. Estacionalidad: ventas totales por mes del año
SELECT
    EXTRACT(MONTH FROM o.order_date) AS num_mes,
    TO_CHAR(o.order_date, 'Month') AS mes,
    SUM(od.sales) AS ventas_totales
FROM orders o
JOIN order_details od ON o.order_id = od.order_id
GROUP BY num_mes, mes
ORDER BY ventas_totales DESC;

-- 8. Logística: días promedio de envío por tipo de servicio
SELECT
    ship_mode,
    COUNT(order_id) AS total_pedidos,
    ROUND(AVG(ship_date - order_date), 2) AS dias_promedio_envio
FROM orders
GROUP BY ship_mode
ORDER BY dias_promedio_envio ASC;

-- 9. Participación porcentual (%) de cada Categoría sobre las ventas totales (Window Function)
SELECT
    p.category,
    SUM(od.sales) AS ventas_categoria,
    ROUND(
        SUM(od.sales) * 100.0 / SUM(SUM(od.sales)) OVER (),
        2
    ) AS porcentaje_participacion
FROM products p
JOIN order_details od ON p.product_id = od.product_id
GROUP BY p.category
ORDER BY ventas_categoria DESC;

-- 10. Top 3 productos más vendidos dentro de cada Categoría (CTE + Ranking)
WITH ventas_producto AS (
    SELECT
        p.category,
        p.product_name,
        SUM(od.sales) AS total_ventas
    FROM products p
    JOIN order_details od ON p.product_id = od.product_id
    GROUP BY p.category, p.product_name
),
ranking_productos AS (
    SELECT
        category,
        product_name,
        total_ventas,
        DENSE_RANK() OVER (PARTITION BY category ORDER BY total_ventas DESC) AS ranking
    FROM ventas_producto
)
SELECT
    category,
    ranking,
    product_name,
    total_ventas
FROM ranking_productos
WHERE ranking <= 3
ORDER BY category, ranking;