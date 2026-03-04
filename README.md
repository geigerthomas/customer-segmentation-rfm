Customer Segmentation (RFM Analysis)

   Project Overview:
        This project implements a customer segmentation analysis using the RFM model (Recency, Frequency, Monetary).  
        The goal is to transform transactional order data into actionable customer segments that support marketing, retention, and revenue optimization strategies.
        
   Goal:
        - Identifying high-value customers
        - Detecting customers at risk of churn
        - Supporting targeted marketing strategies
        - Enabling data-driven customer lifecycle management

   Tech Stack:
        - Python (pandas, sqlite3)
        - SQL (SQLite)
        - Git
        - Window Functions (NTILE)
        - CTEs and aggregations

   Data Model:
        The dataset contains transactional order data including:
          - customer_id
          - order_id
          - order_date
          - revenue

        The RFM metrics are calculated as:
          - Recency: days since last purchase
          - Frequency: number of orders per customer
          - Monetary: total revenue per customer

   Pipeline:
          1. Load transactional dataset
          2. Aggregate order data per customer
          3. Calculate RFM metrics:
               - Recency
               - Frequency
               - Monetary
          4. Score customers using window functions
          5. Assign customer segments based on score combinations
          6. Generate final segmentation output

   Key Business Insights:
          The segmentation reveals clear differences in customer value and engagement:

               - VIP Customers: generate a large share of revenue
               - Loyal Customers: purchase frequently but with moderate order value
               - At Risk Customers: previously purchased but show declining engagement
               - Lost Customers: have not purchased for a long period

          This allows companies to prioritize marketing and retention efforts.

   Recommendations:
          - Target VIP customers with loyalty rewards
          - Upsell to Loyal customers through product recommendations
          - Launch retention campaigns for At Risk customers
          - Re-engagement campaigns for Lost customers

   How to run:
          1. Load the dataset into the SQLite database
          2. Execute SQL scripts to compute RFM metrics
          3. Run the Python scripts for data processing
          4. Generate the final customer segmentation output

   Project Structure:
          customer-segmentation-rfm
          │
          ├── data
          │ └── raw
          │
          ├── python
          │ ├── data_processing.py
          │
          ├── sql
          │ ├── rfm_analysis.sql
          │
          ├── README.md
          └── .gitignore

   What this project demonstrates:
         - Business-oriented data analysis
         - Customer lifecycle analytics
         - Advanced SQL techniques (CTEs, Window Functions)
         - Transformation of raw transactional data into strategic insights
         - Integration of SQL and Python in a data pipeline

   Next Steps:
         - Integration with a marketing automation system
         - Visualization of segments in a BI dashboard
         - Predictive churn modeling
         - Automated segmentation pipeline using orchestration tools