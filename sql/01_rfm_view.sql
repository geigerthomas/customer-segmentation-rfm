DROP VIEW IF EXISTS vw_rfm_customer;

CREATE VIEW vw_rfm_customer AS
WITH base AS (
  SELECT
    customer_id,
    customer_name,
    segment AS customer_segment,
    country,
    city,
    order_id,
    order_date,
    revenue_net,
    gross_profit
  FROM vw_order_enriched
),
cust AS (
  SELECT
    customer_id,
    MAX(order_date) AS last_order_date,
    COUNT(DISTINCT order_id) AS frequency_orders,
    SUM(revenue_net) AS monetary_revenue_net,
    SUM(gross_profit) AS monetary_gross_profit
  FROM base
  GROUP BY customer_id
),
ref AS (

  SELECT MAX(order_date) AS ref_date FROM base
)
SELECT
  c.customer_id,
  d.customer_name,
  d.customer_segment,
  d.country,
  d.city,
  c.last_order_date,
  CAST(julianday(r.ref_date) - julianday(c.last_order_date) AS INTEGER) AS recency_days,
  c.frequency_orders,
  ROUND(c.monetary_revenue_net, 2) AS monetary_revenue_net,
  ROUND(c.monetary_gross_profit, 2) AS monetary_gross_profit,
  ROUND(c.monetary_gross_profit * 1.0 / NULLIF(c.monetary_revenue_net, 0), 4) AS margin_pct
FROM cust c
JOIN (
  SELECT DISTINCT customer_id, customer_name, customer_segment, country, city
  FROM base
) d ON d.customer_id = c.customer_id
CROSS JOIN ref r;