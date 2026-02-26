import sqlite3
from pathlib import Path
import pandas as pd

ROOT = Path(__file__).resolve().parents[1]
DB_PATH = ROOT / "data" / "processed" / "profitability.sqlite"

conn = sqlite3.connect(DB_PATH)
df = pd.read_sql_query("""
SELECT customer_name, recency_days, frequency_orders, monetary_revenue_net, margin_pct
FROM vw_rfm_customer
ORDER BY monetary_revenue_net DESC
LIMIT 10;
""", conn)
conn.close()

print(df.to_string(index=False))