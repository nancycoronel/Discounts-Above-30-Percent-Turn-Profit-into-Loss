//Exploration
--Total orders
SELECT  COUNT(DISTINCT order_id) AS total_orders
FROM  dbo.orders_
--50000 ROWS and 24857 ORDERS

-- Total Sales
SELECT  SUM(sales)/1000000.0  AS sales_in_mill
FROM  dbo.orders_
--11.8 Mill

-- Total Sold Products
SELECT  COUNT(DISTINCT Product_ID) AS products
FROM  dbo.Products_table
--2077 products sold

--Avg Discount
SELECT  (SUM(discount * sales) / SUM(sales)) AS weighted_discount
FROM  dbo.orders_
--14% avg weighted discount

--lowest and highest weighted discount that the company gives.
WITH WeightedDiscounts AS (
SELECT  product_id, 
        SUM(discount * sales) / SUM(sales) AS weighted_discount
FROM   dbo.orders_
GROUP BY  product_id
)
SELECT  MIN(weighted_discount) AS min_weighted_discount,
        MAX(weighted_discount) AS max_weighted_discount
FROM  WeightedDiscounts
--0% to 80%

--AOV
SELECT  SUM(sales) / COUNT(DISTINCT order_id) AS aov
FROM  dbo.orders_
--$472 per order

--Date range
SELECT  DISTINCT YEAR(order_date) AS years
FROM  dbo.orders_
--2020 to 2023

--discount bands comparison
WITH OrderLevel AS (
SELECT  order_id,
        SUM(sales) AS total_sales,
        SUM(profit) AS total_profit,
        SUM(quantity) AS total_units,
        SUM(discount * sales) / NULLIF(SUM(sales), 0) AS order_discount
FROM  dbo.orders_
GROUP BY  order_id
),
Banded AS (
SELECT  *,
        CASE WHEN order_discount = 0 THEN '0%'
              WHEN order_discount <= 0.2 THEN '1-20%'
              WHEN order_discount <= 0.3 THEN '21-30%'
              WHEN order_discount <= 0.5 THEN '31-50%'
              ELSE '50%+' 
        END AS discount_band
FROM  OrderLevel
)
SELECT  discount_band,
        COUNT(*) AS orders,
        AVG(total_units * 1.0) AS avg_units_per_order,
        AVG(total_sales) AS avg_order_value,
        CAST(100.0 * SUM(total_profit) / NULLIF(SUM(total_sales), 0) AS DECIMAL(5,1)) AS margin_pct,
        AVG(total_profit) AS avg_profit_per_order
FROM  Banded
GROUP BY  discount_band
ORDER BY  MIN(order_discount);
--1. Units per order are flat (3.77-3.89) in every band: discounts don't make customers buy more.
--2. AOV rises to $729 at 31-50% with flat quantity, so it's product mix (pricier items), not discount-driven.
--3. Margin falls 29% -> 17.5% -> 1.2% -> -22.3% -> -96.9% as discounts rise; 21-30% is break-even.
--4. Profit per order goes from 68to-112; every order above 30% loses money.
--5. 50%+ band has lowest AOV ($176): looks like clearance of low-priced items.
--Discounts above 20% add no volume and destroy margin.

--How many unprofitable orders recieve above 20% discount?
WITH OrderWeightedTotals AS (
SELECT  order_id,
        SUM(profit) AS total_profit,
        SUM(sales) AS total_sales,
        (SUM(discount * sales) / NULLIF(SUM(sales), 0)) AS order_weighted_discount
FROM  dbo.orders_
GROUP BY  order_id
)
SELECT  COUNT(DISTINCT CASE WHEN total_profit < 0 THEN order_id END) AS unprofitable_overdiscounted_orders,
        COUNT(DISTINCT order_id) AS overdiscounted_orders,
        CAST(100.0 * COUNT(DISTINCT CASE WHEN total_profit < 0 THEN order_id END) / NULLIF(COUNT(DISTINCT order_id), 0) AS DECIMAL(5,1)) AS true_weighted_pct_negative
FROM  OrderWeightedTotals
WHERE	  rder_weighted_discount > 0.20; 
--55% of orders with a >20% discount are actively destroying margin.
--3,115 unprofitable orders out of 5,611 total orders with >20% discount.
--High-volume discounting past 20% is failing to scale profit.

--How much profit was lost?
WITH	OrderWeightedTotals AS (
SELECT  order_id,
        SUM(profit) AS total_profit,
        SUM(sales) AS total_sales,
        (SUM(discount * sales) / NULLIF(SUM(sales), 0)) AS order_weighted_discount
FROM  dbo.orders_
GROUP BY  order_id
)
SELECT  SUM( CASE WHEN total_profit < 0 THEN total_profit END) AS unprofitable_overdiscounted__orders
FROM  OrderWeightedTotals
WHERE  order_weighted_discount > 0.20; 
--$522,141 loss of profit across orders with discounts over 20%

--category performance
SELECT  P.Category,
        (SUM(o.discount * o.sales) / SUM(o.sales)) AS weighted_discount,
        SUM(o.sales)/1000 AS sales,
        COUNT(DISTINCT o.order_id) AS orders,
        (SUM(o.profit) / SUM(o.sales)) AS margins,
        SUM(o.profit)/1000 AS profit
FROM  dbo.orders_ o
LEFT JOIN  dbo.Products_table p 
ON  o.product_id = p.Product_ID
WHERE  p.category IS NOT NULL 
GROUP BY  p.Category
ORDER BY  sales DESC
--Technology has the highest sales (4359K), margins(17.5%) and profit ($758K) while having the least discount at 13% 
--Furniture has the highest discount at 17% while seeing the lowest sales (3648K),orders(8739)and profit(90.2K) 
--Office Supplies have the highest order placed (18555) while having the highest margins (18%) at only 15% discounting
--This suggest that overdiscounting does not guarantee high sales, while lower discounts show improvement in sales and profit margins
