DROP VIEW IF EXISTS vw_rfm_segmented;

CREATE VIEW vw_rfm_segmented AS
WITH ranked AS (
  SELECT
    *,
    NTILE(5) OVER (ORDER BY recency_days ASC)  AS r_score,
    NTILE(5) OVER (ORDER BY frequency_orders DESC) AS f_score,
    NTILE(5) OVER (ORDER BY monetary_revenue_net DESC) AS m_score
  FROM vw_rfm_customer
),
scored AS (
  SELECT
    *,
    (r_score + f_score + m_score) AS rfm_score
  FROM ranked
)
SELECT
  customer_id,
  customer_name,
  customer_segment,
  country,
  city,
  recency_days,
  frequency_orders,
  monetary_revenue_net,
  monetary_gross_profit,
  margin_pct,
  r_score,
  f_score,
  m_score,
  rfm_score,
  CASE
    WHEN rfm_score >= 13 THEN 'VIP'
    WHEN rfm_score BETWEEN 10 AND 12 THEN 'Loyal'
    WHEN rfm_score BETWEEN 7 AND 9 THEN 'At Risk'
    ELSE 'Lost'
  END AS rfm_segment_label
FROM scored;