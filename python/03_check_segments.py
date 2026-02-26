import sqlite3
from pathlib import Path
import pandas as pd

ROOT = Path(__file__).resolve().parents[1]
DB_PATH = ROOT / "data" / "processed" / "profitability.sqlite"

conn = sqlite3.connect(DB_PATH)

df = pd.read_sql_query("""
SELECT rfm_segment_label,
       COUNT(*) AS customers,
       ROUND(AVG(monetary_revenue_net),2) AS avg_revenue,
       ROUND(AVG(recency_days),1) AS avg_recency_days
FROM vw_rfm_segmented
GROUP BY rfm_segment_label
ORDER BY customers DESC;
""", conn)

conn.close()
print(df.to_string(index=False))