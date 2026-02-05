-- Query 1: Overall Business KPIs
SELECT
  COUNT(DISTINCT o.order_id) AS total_orders,
  COUNT(DISTINCT o.customer_id) AS total_customers,
  ROUND(SUM(p.payment_value), 2) AS total_revenue
FROM `steel-spirit-460412-f8.olist_ecommerce.orders` o
JOIN `steel-spirit-460412-f8.olist_ecommerce.payments` p
ON o.order_id = p.order_id;

-- Query 2: Monthly Revenue Trend
SELECT
  FORMAT_DATE('%Y-%m', DATE(o.order_purchase_timestamp)) AS month,
  ROUND(SUM(p.payment_value), 2) AS revenue
FROM `steel-spirit-460412-f8.olist_ecommerce.orders` o
JOIN `steel-spirit-460412-f8.olist_ecommerce.payments` p
ON o.order_id = p.order_id
GROUP BY month
ORDER BY month;

-- Query 3: Revenue by Product Category
SELECT
  pr.product_category_name,
  ROUND(SUM(p.payment_value), 2) AS revenue
FROM `steel-spirit-460412-f8.olist_ecommerce.order_items` oi
JOIN `steel-spirit-460412-f8.olist_ecommerce.products` pr
ON oi.product_id = pr.product_id
JOIN `steel-spirit-460412-f8.olist_ecommerce.payments` p
ON oi.order_id = p.order_id
GROUP BY pr.product_category_name
ORDER BY revenue DESC;

-- Query 4: Payment Method Analysis
SELECT
  payment_type,
  COUNT(*) AS transactions,
  ROUND(SUM(payment_value), 2) AS revenue
FROM `steel-spirit-460412-f8.olist_ecommerce.payments`
GROUP BY payment_type
ORDER BY revenue DESC;

-- Query 5: Customers by State
SELECT
  customer_state,
  COUNT(DISTINCT customer_id) AS total_customers
FROM `steel-spirit-460412-f8.olist_ecommerce.customers`
GROUP BY customer_state
ORDER BY total_customers DESC;
