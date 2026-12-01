# Manufacturing Production & Quality Analytics
### End-to-End Data Engineering Project
Databricks · PySpark · Delta Lake · Lakeflow Spark Declarative Pipelines · Medallion Architecture · Databricks Workflows · AI/BI Dashboard
## 🔎Project Overview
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
![Data Architecture](Images/Manufacturing_architecture.png)
## 🥉Bronze layer: Raw ingestion
- Read all four CSV files using Auto Loader.
- Keep source columns as strings.
- Do not trim or standardize source values.
- Add ingestion_timestamp.
- Add source_file_name.
- Store the results as Delta streaming tables.
## 🥈Silver layer: Cleansing and Validation
- The Silver layer prepares reliable records for analytics.
- For each source, the pipeline creates:
    1. A validated staging table.
    2. A valid records table.
    3. A rejected records table.
- The validated staging table contains all records and a validation status. The valid and rejected tables are created from that staging table.
- This avoids repeating the same cleaning and validation logic in two independent branches.
## 🥇Gold layer :  Manufacturing Analytics
- The Gold layer contains aggregated tables for reporting and dashboard development.
- All Gold tables use validated Silver data.
- Calculate the daily production.
- Machine performance.
- Quality Analysis.
- Downtime Analysis.
- Prepare business-level dataset for reporting.
## 📂 Project Structure

```text
Manufacturing Production & Quality Analytics/
|
├── README.md
├── Data/
     |_ machines.csv
     |_ machine_downtime.csv
     |_ production.csv
     |_ quality_inspection.csv                  # sample dataset
├── ETL pipeline/
     ├── Manufacturing_transformation/
            |__ Bronze_manufacturing.py
            |__ Silver_manufacturing.py
            |__ Gold_manufacturing.py
├── Docs/                      # case study
└── Images/                    # architecture, workspace structure and pipeline lineage
|__ Validation/                # to check the records
      |_ Bronze_validation
      |_ Silver_validation
      |_ Gold_validation
```
## 🔄Project workflow:
![Project workflow](Images/Manufacturing_workflow.png)
## 📈Business Insights
The analytics solutions aims to help manufacturing businesses:
- Identify production trends and performance gaps.
- Monitor defective products and quality variation.
- Identify machines with higher downtime.
- Compare actual production against planned targets.
- Improve operational efficiency and reduce manufacturing losses.
## 🚀Project Outcomes
- Developed a structured data processing workflow.
- Implemented Bronze, Silver, Gold data layers.
- Improved data consistency through transformation and validation.
- Generated production and quality performance metrics.
- Prepared structured datasets for business intelligence and reporting.
## 💡Conclusion
This project demonstrate how data engineering techniques can transform raw manufacturing data into meaningful business insights.
By implementing a scalable data pipeline with databricks, Pyspark, SQL, and Delta Lake, manufacturing organizations can monitor production performance, improve product quality, reduce operational inefficiencies, and make data-driven decisions.
## 👩‍💻Author
**Lakshmi Swetha**
Aspiring Data Engineer | Data Analytics Enthusiast
- Githud:https://github.com/lakshmiswetha654
- LinkedIn:https://www.linkedin.com/in/lakshmi-swetha-211148321/
