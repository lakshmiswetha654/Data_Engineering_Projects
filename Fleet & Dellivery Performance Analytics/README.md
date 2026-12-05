# Fleet & Delivery Performance Analytics
### End-to-End Data Engineering Project
### Databricks · PySpark · Delta Lake · Lakeflow Spark Declarative Pipelines · Medallion Architecture · Databricks Workflows · AI/BI Dashboard
## 🎯Project Overview
- A courier company delivers parcels from three hubs in Delhi, Mumbai and Bengaluru. It uses bikes, vans and trucks, and its drivers deliver on city and intercity routes. Drivers, vehicles, routes and deliveries are recorded in four separate CSV files.
- This project builds an automated data pipeline to ingest these files, clean and validate the records, generate delivery and fleet analytics, orchestrate processing, and deliver the results through a dashboard.
## 🧾Business Problem:
A company often misses its promised delivery times. Operations managers combine the files by hand, so three questions stay unanswered:
- Which route usually leads to late delivery?
- Which driver delivery late or fail to delivery the product, weather the experience of the driver matters?
- Which vehicle or vehicle type are late?
## 🎯Objectives:
- Ingest the four CSV files into Databricks platform.
- Preserve the original data into the bronze.
- Clean and standardize the data in silver.
- Separate the clean and rejected rows.
- Apply data-quality validation.
- Create gold tables.
- Build lakeflow spark declarative pipeline.
- Build AI/BI dashboard.
## 🛠Technologies & stack:
| Component | Used for |
|-----------|-----------|
| Databricks | Platform |
| PySpark | Processing and Transformation |
| Delta Lake | Storage |
| Medallion Architecture (Bronze, Silver, Gold) | Architecture |
| Pipeline | Lakeflow Spark Declarative Pipeline |
|Orchestration | Databricks Workflows |
| AI/BI dashboard | Reporting |
## Medallion Architecture:
### 🥉Bronze layer : Raw ingestion
- Read all four source CSV files.
- Autoloader.
- Add ingestion timestamp.
- Add source_file_name.
- Store the results as Delta streaming tables.
### 🥈Silver layer : Cleansing and validation
- Clean and standardize the data type.
- Trim the text and apply casing.
- Count duplicate business keys.
- Apply validation rules.
- Add record_status and validation_reasons.
### 🥇Gold layer : Delivery and Fleet Analytics
- The Gold layer contains aggregated tables for reporting and dashboard development.
- All Gold tables use validated Silver data.
- Four tables are created for analysis:
  1. gold_delivery_performance
  2. gold_route_performance
  3. gold_driver_performance
  4. gold_vehicle_performance.
## ⛓ETL Pipeline
![ETL_Pipeline](Images/Logistics_pipeline_lineage.png)
## 💳Project Structure
```text
Fleet & Delivery Performance Analytics
|
├── README.md
├── Data/
     |_ deliveries.csv
     |_ vehicle.csv
     |_ route.csv
     |_ drivers.csv                  # sample dataset
├── ETL pipeline/
     ├──Transformation/
            |__ Bronze_logistics.py
            |__ Silver_logistics.py
            |__ gold_delivery_performance.py
            |__ gold_vehicle_performance.py
            |__ gold_drivers_performance.py
            |__ gold_route_performance.py
├── Docs/                      # case study
└── Images/                    # architecture, workspace structure and pipeline lineage
|__ Validation/                # to check the records
      
```
## 🔄Project Workflow:
1. Open Databricks.
2. Navigate to Jobs & Pipelines.
3. Select Create Pipeline.
4. Enter the pipeline name: Fleet & Delivery Performance Analytics.
5. Select Python as the pipeline language.
6. Select the target catalog: logistics.
7. Select the target schema: default.
8. Add the Python source file containing all Bronze, Silver and Gold definitions.
9. Select triggered execution for the initial project run.
10. Start the pipeline.
11. Navigate to jobs & pipeline.
12. Selects jobs.
13. Orchestrate the pipeline by creating the tasks to execute while running the pipeline.
14. Build Dashboard using Databricks AI/BI Dashboard.
## 📈Business Insights:
1. How many deliveries were made, and what share arrived on time?
Total **4,291**: 4,154 delivered, 105 failed, **75%** deliveries are arrived on-time.
2. How long are late deliveries delayed on average?
Late deliveries delayed on average **231mins**.
3. Do city or intercity routes cause more delays?
**Intercity** routes causes more delay.
4. How many delays are caused by vehicle breakdowns?
**203** orders are delayed by vehicle breakdown.
5. Does driver experience affect on-time delivery?
**No** driver experience doesn't affect on-time delivery.
## 🔎Project outcomes:
- Created an end-to-end data engineering pipeline.
- Orchestration the pipeline.
- Report and Dashboard
- Business Insights.
## 💡Conclusion:
Through this project I gained hands-on experience on creating the pipeline using medallion architecture and also understand the workflow of data engineer how there convert the raw data into clean and understandable business insights. 
## 👩‍💻Author
**Lakshmi Swetha** Aspiring Data Engineer, Data Analytics enthusiast
- GitHub:https://github.com/lakshmiswetha654
- LinkedIn:https://www.linkedin.com/in/lakshmi-swetha-211148321/


