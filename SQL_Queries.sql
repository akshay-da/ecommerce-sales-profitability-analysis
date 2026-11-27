USE primeor_ecommerce;


-- 1. Top 10 profitable products
SELECT product_name, ROUND(SUM(profit), 2) AS total_profit
FROM orders
GROUP BY product_name
ORDER BY total_profit DESC
LIMIT 10;

-- 2. Top 10 customers by sales
SELECT customer_name, ROUND(SUM(sales), 2) AS total_sales
FROM orders
WHERE customer_name <> 'Unknown'
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;

-- 3. Region-wise total sales
SELECT region , ROUND(SUM(sales),2) AS total_sale
FROM orders
GROUP BY region
ORDER BY total_sale DESC;

-- 4. Category-wise average profit
SELECT category , ROUND(AVG(profit),2) AS avg_profit
FROM orders
GROUP BY category
ORDER BY avg_profit DESC;

-- 5. Highest discount category
SELECT category, ROUND(AVG(discount) * 100, 2) AS avg_discount_pct
FROM orders
GROUP BY category
ORDER BY avg_discount_pct DESC;

-- 6. Orders with negative profit
SELECT order_id, product_name, sales, discount, ROUND(profit, 2) AS profit
FROM orders
WHERE profit < 0
ORDER BY profit ASC;

-- 7. Monthly sales trend
SELECT DATE_FORMAT(order_date, '%Y-%m') AS order_month,
ROUND(SUM(sales), 2) AS total_sales
FROM orders
GROUP BY order_month
ORDER BY order_month ASC;

-- 8. Market-wise revenue analysis
SELECT market,ROUND(SUM(sales), 2) AS total_revenue,ROUND(SUM(profit), 2) AS total_profit
FROM orders
GROUP BY market
ORDER BY total_revenue DESC;

-- 9. Top-performing sub-categories
SELECT sub_category,ROUND(SUM(sales), 2) AS total_sales,ROUND(SUM(profit), 2) AS total_profit
FROM orders
GROUP BY sub_category
ORDER BY total_sales DESC;

-- 10. Ship mode usage analysis
SELECT ship_mode,COUNT(*) AS total_rows,
ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM orders), 2) AS usage_pct,
ROUND(SUM(sales), 2) AS total_sales
FROM orders
GROUP BY ship_mode
ORDER BY total_rows DESC;