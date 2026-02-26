Customer Segmentation (RFM Analysis)
    Project Overview:
        This project implements a full RFM (Recency, Frequency, Monetary) customer segmentation model using SQL and Python to classify customers into business-relevant segments.

    Goal:    
        Identify high-value customers and detect at-risk segments to support targeted marketing strategies and revenue optimization.

    Tech Stack:
        - SQL (Window Functions, CTEs, NTILE)
        - Python (Pandas)
        - SQLite

    Data Model:
        The dataset contains transactional order data including:
            - Customer ID
            - Order Date
            - Revenue
            - Order ID

    Methodology:
        - Recency calculation
        - Frequency aggregation
        - Monetary value computation
        - Scoring via NTILE window functions
        - Customer classification into segments:
            - VIP
            - Loyal
            - At Risk
            - Lost

    How to Run:
        - Load dataset
        - Execute SQL transformation scripts
        - Generate segmentation output

    What This Project Demonstrates:
        - Advanced SQL usage
        - Business-oriented analytics
        - Customer lifecycle analysis
        - KPI-driven segmentation logic
