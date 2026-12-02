--Q1. How many total orders were placed?

SELECT COUNT(*) AS total_orders
FROM orders;

--Q2: What is the distribution of order statuses?
SELECT order_status, COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

--Q3: Calculate total sales revenue
SELECT  SUM(price) as total_sales 
from order_items;

--Q4: Calculate Average Order Value (AOV).
SELECT  ROUND(SUM(price)/COUNT(DISTINCT order_id),2)  as avg_order_value 
FROM  order_items;

--Q5: Which months generated the highest sales revenue?
SELECT
    EXTRACT(YEAR FROM o.order_purchase_timestamp) AS year,
    EXTRACT(MONTH FROM o.order_purchase_timestamp) AS month,
    ROUND(SUM(oi.price), 2) AS monthly_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    EXTRACT(YEAR FROM o.order_purchase_timestamp),
    EXTRACT(MONTH FROM o.order_purchase_timestamp)
ORDER BY monthly_revenue DESC;

--Q6: What is the monthly sales trend?
SELECT TO_CHAR(o.order_purchase_timestamp, 'YYYY-MM') AS month,
       ROUND(SUM(oi.price), 2) AS monthly_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    TO_CHAR(o.order_purchase_timestamp, 'YYYY-MM')
ORDER BY month;

--Q7: What is the average customer review score?
SELECT ROUND(AVG(review_score), 2) AS average_review_score
FROM order_reviews;

--Q8: How many customers gave negaive ratings (1 or 2)?
SELECT COUNT(*) as negative_rating
from order_reviews
WHERE review_score IN (1,2);


--Q9: What percentage of reviews are negative?
SELECT  ROUND(COUNT(*) FILTER(WHERE review_score IN (1,2))*100.0/count(*),2) AS  percentage
FROM order_reviews


--Q10: Which product categories have the lowest customer ratings?
SELECT
    ct.product_category_name_english AS category,
    ROUND(AVG(r.review_score), 2) AS average_rating,
    COUNT(*) AS total_reviews
FROM order_reviews r
JOIN order_items oi
    ON r.order_id = oi.order_id
JOIN products p
    ON oi.product_id = p.product_id
JOIN category_translation ct
    ON p.product_category_name = ct.product_category_name
GROUP BY ct.product_category_name_english
ORDER BY average_rating ASC
LIMIT 10;

--Q11: Does late delivery affect customer ratings?
SELECT
    CASE
        WHEN o.order_delivered_customer_date >
             o.order_estimated_delivery_date
        THEN 'Late Delivery'
        ELSE 'On-Time Delivery'
    END AS delivery_status,
	ROUND(AVG(r.review_score), 2) AS average_rating,
    COUNT(*) AS total_reviews
FROM orders o
JOIN order_reviews r
    ON o.order_id = r.order_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
  AND o.order_estimated_delivery_date IS NOT NULL
GROUP BY delivery_status
ORDER BY average_rating ASC;

--Q12: Which sellers have the lowest customer ratings?
SELECT
    oi.seller_id,
    ROUND(AVG(r.review_score), 2) AS average_rating,
    COUNT(*) AS total_reviews
FROM order_reviews r
JOIN order_items oi
    ON r.order_id = oi.order_id
GROUP BY oi.seller_id
HAVING COUNT(*) >= 20  --it's excluded the seller which don't have more tht than 19 totalreview 
ORDER BY average_rating ASC
LIMIT 10;

--Q13: Which sellers have the most delayed deliveries? 
SELECT
    oi.seller_id,
    COUNT(*) AS total_orders,
    COUNT(*) FILTER (
        WHERE o.order_delivered_customer_date >
              o.order_estimated_delivery_date
    ) AS late_orders
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY oi.seller_id
HAVING COUNT(*) >= 20
ORDER BY late_orders DESC
LIMIT 10;

--Q14: What percentage of orders were delivered late?
SELECT
    COUNT(*) FILTER (
        WHERE order_delivered_customer_date >
              order_estimated_delivery_date
    ) * 100.0 / COUNT(*) AS late_delivery_percentage
FROM orders
WHERE order_status = 'delivered'
AND order_delivered_customer_date IS NOT NULL
AND order_estimated_delivery_date IS NOT NULL;

--Q15: What is the average delivery time in days?

SELECT ROUND(AVG(
             order_delivered_customer_date::DATE -
            order_purchase_timestamp::DATE),2) AS average_delivery_days
FROM orders
WHERE order_status = 'delivered' 
AND order_delivered_customer_date IS NOT NULL;

--Q16: Which states have the highest percentage of late deliveries?
SELECT c.customer_state,
       COUNT(*) as total_order,
	   COUNT(*) FILTER (WHERE o.order_delivered_customer_date >
                              o.order_estimated_delivery_date) as late_delivery ,
	 ROUND(COUNT(*) FILTER  (WHERE o.order_delivered_customer_date >
                              o.order_estimated_delivery_date) * 100.0 / COUNT(*) ,2) AS Late_delivery_percentage
FROM orders o
JOIN customers c
 ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
  AND o.order_estimated_delivery_date IS NOT NULL
GROUP BY  c.customer_state
ORDER BY late_delivery_percentage DESC
LIMIT 10;			  

--Q17: Which sellers have the highest number of delayed deliveries?
SELECT
    oi.seller_id,
	COUNT(DISTINCT o.order_id) AS total_orders,
       COUNT(DISTINCT o.order_id) FILTER (
        WHERE o.order_delivered_customer_date >
              o.order_estimated_delivery_date
    ) AS late_orders
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
  AND o.order_estimated_delivery_date IS NOT NULL
GROUP BY oi.seller_id
HAVING COUNT(DISTINCT o.order_id) >= 20
ORDER BY late_orders DESC
LIMIT 10;

--Q18: How many orders were cancelled or unavailable?
SELECT order_status,
       COUNT(*) as total_order
from orders
WHERE order_status IN ('canceled', 'unavailable')
GROUP BY order_status
ORDER BY total_order DESC;

--Q19: Which product categories generate the highest sales revenue?
SELECT
    ct.product_category_name_english AS category,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
JOIN category_translation ct
    ON p.product_category_name = ct.product_category_name
GROUP BY ct.product_category_name_english
ORDER BY total_revenue DESC
LIMIT 10;

--Q20: Which product categories have the highest number of orders?
SELECT
    ct.product_category_name_english AS category,
    ROUND(count(DISTINCT oi.order_id), 2) AS total_order
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
JOIN category_translation ct
    ON p.product_category_name = ct.product_category_name
GROUP BY ct.product_category_name_english
ORDER BY total_order DESC
LIMIT 10;

--Q21: Which individual products generate the highest revenue?
SELECT
    oi.product_id,
    ct.product_category_name_english AS category,
    ROUND(SUM(oi.price), 2) AS total_revenue,
    COUNT(DISTINCT oi.order_id) AS total_orders
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
JOIN category_translation ct
    ON p.product_category_name = ct.product_category_name
GROUP BY
    oi.product_id,
    ct.product_category_name_english
		
ORDER BY total_revenue DESC
LIMIT 10;

--Q22: Which product categories have high sales but low customer ratings?
WITH category_revenue AS (
    SELECT
        p.product_category_name,
        SUM(oi.price) AS total_revenue
    FROM order_items oi
    JOIN products p
        ON oi.product_id = p.product_id
    GROUP BY p.product_category_name
),
category_ratings AS (
    SELECT
        p.product_category_name,
        AVG(r.review_score) AS average_rating
    FROM order_reviews r
    JOIN order_items oi
        ON r.order_id = oi.order_id
    JOIN products p
        ON oi.product_id = p.product_id
    GROUP BY p.product_category_name
)
SELECT
    ct.product_category_name_english AS category,
    ROUND(cr.total_revenue, 2) AS total_revenue,
    ROUND(cra.average_rating, 2) AS average_rating
FROM category_revenue cr
JOIN category_ratings cra
    ON cr.product_category_name = cra.product_category_name
JOIN category_translation ct
    ON cr.product_category_name = ct.product_category_name
WHERE cra.average_rating < 4
ORDER BY cr.total_revenue DESC;

--Q23: Which product categories have the highest average freight costs?
SELECT
    ct.product_category_name_english AS category,
    ROUND(AVG(oi.freight_value), 2) AS average_freight,
    ROUND(SUM(oi.freight_value), 2) AS total_freight
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
JOIN category_translation ct
    ON p.product_category_name = ct.product_category_name
GROUP BY ct.product_category_name_english
ORDER BY average_freight DESC
LIMIT 10;

--Q24: Which sellers generate the highest sales revenue?
SELECT
    seller_id,
    ROUND(SUM(price), 2) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders
FROM order_items
GROUP BY seller_id
ORDER BY total_revenue DESC
LIMIT 10;

--Q25: Which sellers have the highest number of orders?
SELECT
    seller_id,
    COUNT(DISTINCT order_id) AS total_orders
FROM order_items
GROUP BY seller_id
ORDER BY total_orders DESC
LIMIT 10;

--Q26: Which sellers have the lowest customer ratings?
SELECT
    oi.seller_id,
    ROUND(AVG(r.review_score), 2) AS average_rating,
    COUNT(DISTINCT r.review_id) AS total_reviews
FROM order_reviews r
JOIN order_items oi
    ON r.order_id = oi.order_id
GROUP BY oi.seller_id
HAVING COUNT(DISTINCT r.review_id) >= 20
ORDER BY average_rating ASC
LIMIT 10;

--Q27: Which regions have the highest freight costs?
SELECT
    c.customer_state,
    ROUND(SUM(oi.freight_value), 2) AS total_freight,
    ROUND(AVG(oi.freight_value), 2) AS average_freight
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_state
ORDER BY total_freight DESC
LIMIT 10;

--Q28: What is the total freight value for all orders?
SELECT
    ROUND(SUM(freight_value), 2) AS total_freight_value
FROM order_items;

--Q29: What is the total product value of cancelled orders?
SELECT
    COUNT(DISTINCT o.order_id) AS cancelled_orders,
    ROUND(SUM(oi.price), 2) AS cancelled_product_value
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'canceled';

--Q30: Which states have the highest number of cancelled orders?
SELECT   c.customer_state,
    COUNT(DISTINCT o.order_id) AS cancelled_orders
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'canceled'
GROUP BY c.customer_state
order by cancelled_orders DESC;

