# E-Commerce Sales Data Engineering Pipeline
## Project Overview:
This project builds an end-to-end e-commerce sales data pipeline using the Medallion Architecture. Daily order-export CSV files are ingested into Databricks, preserved in Bronze, cleaned and validated in Silver, and prepared for business-level aggregations in Gold.
The implementation is being developed using Lakeflow Spark Declarative Pipelines (SDP). Transformations are written in Python/PySpark. SQL may be used optionally for inspection, but is not the primary implementation approach.
## Scope covered by this document
- Bronze: Auto Loader ingestion with ingestion metadata columns.
- Silver: string cleaning, standardization, blank-to-NULL normalization, type conversion and order amount calculation; final tables silver_orders and silver_orders_rejected.
- Gold: delivered-orders preparation plus city, category, product and payment aggregations; order summary and sales summary still to be implemented.
## Technology and Architecture
![Technology and Architecture](Images/E-commerce_architecture.png)
