- E-commerce Product Profitability & Order Status Analysis (SQL, BigQuery)

- Business question
Which product categories and departments earn the most profit per item, and how many order items end up cancelled or returned?

- Dataset
`bigquery-public-data.thelook_ecommerce` (Google BigQuery public dataset). Tables used: `products` and `order_items`.



- Tools
SQL (Google BigQuery). Charts built in [Google Sheets / BigQuery Visualisation, edit as needed].

- Method
 - Profit per item = `retail_price - cost`, averaged per category or department. This is based on the product catalog, not on actual sales volume.
 - Order status counts come from `order_items`, grouped by `status`.
 - Percentages were calculated from the query results (for example cancelled items / all order items).
 - All queries are in [`queries.sql`](queries.sql).

- Key findings
 1. Outerwear and formalwear earn the most per item.** Outerwear & Coats averages about $81.04 profit per item, Suits & Sport Coats about $75.76 and Blazers & Jackets about $57.48. Socks is lowest at about $8.10.
 2. A big catalog does not mean high profit per item.** Intimates has the most products (2,363) but ranks 22nd of 26 at about $15.78 per item. Tops & Tees (1,868 products) earns about $18.20.
 3. About 1 in 4 order items is cancelled or returned.** Of 181,328 order items, 27,066 (14.9%) were cancelled and 18,186 (10.0%) were returned. Together they account for about $2.69M of $10.77M in item revenue. About half the items (90,103) were still shipped or processing at the time of the data.
 4. Men's products earn slightly more per item.** Men averages about $32.76 per item across 13,131 products, and Women about $29.08 across 15,989 products.

-- Recommendations (hypotheses to test)
 - Cancellations: at 14.9%, cancellations are larger than returns (10.0%). Find out when and why orders are cancelled before changing anything.
 - High-profit categories: test whether promoting outerwear and formalwear lifts total profit, since each sale earns more.
 - Low-profit categories: review pricing or sourcing cost for socks, leggings and underwear, where profit per item is low.
 
-- Charts
 -"Query1_profit_per_item_by_category" and "Query2_Order_items_by_status.jpg"

