# E-Commerce Sales Data Engineering Pipeline
## Project Overview:
This project builds an end-to-end e-commerce sales data pipeline using the Medallion Architecture. Daily order-export CSV files are ingested into Databricks, preserved in Bronze, cleaned and validated in Silver, and prepared for business-level aggregations in Gold.
The implementation is being developed using Lakeflow Spark Declarative Pipelines (SDP). Transformations are written in Python/PySpark. SQL may be used optionally for inspection, but is not the primary implementation approach.
## Scope covered by this document
- Bronze: Auto Loader ingestion with ingestion metadata columns.
- Silver: string cleaning, standardization, blank-to-NULL normalization, type conversion and order amount calculation; final tables silver_orders and silver_orders_rejected.
- Gold: delivered-orders preparation plus city, category, product and payment aggregations; order summary and sales summary still to be implemented.
## Technology and Architecture
![Technology and Architecture](Images/E-Commerce_architecture.png)
## Technology stack
| Component | Used for |
|-----------|-----------|
| Databricks Free Edition | Development and Execution Platform |
| Lakeflow Spark Declarative Pipeline | Declarative definition and management of pipeline tables |
| Apache Spark/ PySpark | Transformation logic (Python) |
| Auto Loader (cloudFiles) | Incremental file ingestion from the landing folder |
| Delta tables | Storage, managed by the Lakeflow pipeline |
| Unity Catalog volume | Landing location for CSV files |
## Medallion layer summary
### Bronze layer:
- Raw source records with ingestion metadata.
- Table: bronze_orders_sdp
### Silver layer:
- Cleaned, standardized, typed, validated records.
- Table: Silver_orders_sdp, silver_orders_typed
### Gold layer:
- Business aggregates and KPIs.
- Tables: gold_city_sales, gold_category_sales, gold_product_sales, gold_payment_analysis, gold_order_summary, gold_sales_summary
## Project Workflow:
1. Ingest CSV file into Databricks.
2. Preserve original source data in Bronze.
3. Clean and standardize data in Silver.
4. Apply practical data-quality validation.
5. Separate valid and rejected records.
6. Create Gold analytics tables.
7. Build a Lakeflow SDP pipeline.
8. Orchestrate execution using Databricks Workflows.
9. Build an AI/BI Dashboard.
## Project Structure:
``` text
E-Commerce Sales Data Engineering Pipeline/
|
├── README.md
├── Data/
     |_ e-commerce.csv                  # sample dataset
├── ETL pipeline/
     ├── Transformation/
            |__ bronze_orders_sdp.py
            |__ silver_orders_sdp.py
            |__ gold_category_sales.py
            |__ gold_city_sales.py
            |__ gold_payment_analysis.py
            |__ gold_product_sales.py
            |__ gold_delivered_orders.py
└── Images/                    # architecture, workspace structure and pipeline lineage
|__ Dashboards/                # dashboards
```

## Business insights:
This project helps the organizations:
- identify the sales with respect to category, city, product, payment etc.
- Monitor the sales per city and category.
- used to identify the city with high and low sales.
- used to change the business plan to increase the revenue of the organization.
- Compared actual sales with planned sales.
- Improve the operational efficiency and reduce losses.
## Project outcome:
- Developed a structured data processing workflow.
- Implemented Bronze, Silver, Gold data layers.
- Improved data consistency through transformation and validation.
- Generated sales metrics.
- Prepared structured datasets for business intelligence and reporting.
## Conclusion:
It is a beginner level project to understand the work of data engineer how he change the raw data into meaningful business insights. By implementing data pipeline with databricks, PySpark, and Delta Lake. By this the organization can monitor the sales, and improve the product quality, and also make data-driven decisions.
## Author:
**Lakshmi Swetha** Aspiring Data Engineer | Data Analytics Enthusiast
- GitHub:https://github.com/lakshmiswetha654/Data_Engineering_Projects/tree/main/E-Commerce%20Sales%20Data%20Engineering%20Pipeline
- LinkedIn:https://www.linkedin.com/in/lakshmi-swetha-211148321/
