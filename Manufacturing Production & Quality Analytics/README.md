# Manufacturing Production & Quality Analytics
### End-to-End Data Engineering Project
Databricks · PySpark · Delta Lake · Lakeflow Spark Declarative Pipelines · Medallion Architecture · Databricks Workflows · AI/BI Dashboard
## Project Overview
- This project focuses on building an end-to-end data engineering pipeline for manufacturing production and quality analytics using **Databricks**
- The objective is to transform raw manufacturing data into clean, structured, and analytics-ready dataset to monitor production performance, identify quality issues, and support data-driven business decisions.
- This project follows **Medallion Architecture (Bronze, Silver, Gold)** to organize data processing and ensure data quality throughout the pipeline.
## 🎯Business Problem
The manufacturing company stores its operational data in different files. Production teams manually combine these files to understand production output, machine performance, product quality, and downtime.
Without a centralized data pipeline, businesses may struggle to:
- Monitor daily production performance.
- Identify defective products and quality issues.
- Track machine downtime and operational efficiency.
- Analyze production trends.
- Make informed business decisions.
## 🎯Project Objective
1. Ingest four CSV files into Databricks.
2. Preserve original source data in Bronze.
3. Clean and standardize data in Silver.
4. Apply practical data-quality validation.
5. Separate valid and rejected records.
6. Create Gold analytics tables.
7. Build a Lakeflow SDP pipeline.
8. Orchestrate execution using Databricks Workflows.
9. Build an AI/BI Dashboard.
## 🛠Technologies used
| Technology | Purpose |
|-----------|-------|
| Databricks | Data Engineering Platform |
| PySpark | Data Transformation|
| SQL | Data analysis and querying |
|Medallion Architecture | Data organization | 
| AI/BI Dashboard | Data visualization |
## Data Architecture
[Data Architecture](Images/Manufacturing_architecture.png)


