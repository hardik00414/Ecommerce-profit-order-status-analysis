-- E-commerce Product Profitability & Order Status Analysis
-- Dataset: bigquery-public-data.thelook_ecommerce (BigQuery public dataset)

-- Query 1: Profit per item by category (catalog price minus cost)
SELECT
  category,
  COUNT(*) AS number_of_products,
  ROUND(AVG(retail_price), 2) AS avg_price,
  ROUND(AVG(cost), 2) AS avg_cost,
  ROUND(AVG(retail_price - cost), 2) AS avg_profit_per_item
FROM `bigquery-public-data.thelook_ecommerce.products`
GROUP BY category
ORDER BY avg_profit_per_item DESC;

-- Query 2: Order items and revenue by status
SELECT
  status,
  COUNT(*) AS items,
  ROUND(SUM(sale_price), 2) AS revenue
FROM `bigquery-public-data.thelook_ecommerce.order_items`
GROUP BY status
ORDER BY items DESC;

-- Query 3: Profit per item by department
SELECT
  department,
  COUNT(*) AS number_of_products,
  ROUND(AVG(retail_price - cost), 2) AS avg_profit_per_item
FROM `bigquery-public-data.thelook_ecommerce.products`
GROUP BY department
ORDER BY avg_profit_per_item DESC;
