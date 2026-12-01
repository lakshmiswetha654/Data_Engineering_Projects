-- Databricks notebook source
-- check valid rows
SELECT COUNT(*) FROM manufacturing.manufacturing_schema.silver_machines;


SELECT COUNT(*) FROM manufacturing.manufacturing_schema.silver_production;


SELECT COUNT(*) FROM manufacturing.manufacturing_schema.silver_quality_inspections;


SELECT COUNT(*) FROM manufacturing.manufacturing_schema.silver_machine_downtime;


-- COMMAND ----------

-- check rejected rows
SELECT * FROM manufacturing.manufacturing_schema.silver_machines_rejected;


SELECT * FROM manufacturing.manufacturing_schema.silver_production_rejected;


SELECT * FROM manufacturing.manufacturing_schema.silver_quality_inspections_rejected;


SELECT * FROM manufacturing.manufacturing_schema.silver_machine_downtime_rejected;



-- COMMAND ----------

-- Analyze rejection reasons:
SELECT
    validation_reason,
    COUNT(*) AS rejected_records
FROM manufacturing.manufacturing_schema.silver_production_rejected
GROUP BY validation_reason
ORDER BY rejected_records DESC;



-- COMMAND ----------

SELECT
    (SELECT COUNT(*) FROM manufacturing.manufacturing_schema.bronze_production)
        AS bronze_records,


    (SELECT COUNT(*) FROM manufacturing.manufacturing_schema.silver_production)
        AS valid_records,


    (SELECT COUNT(*) FROM manufacturing.manufacturing_schema.silver_production_rejected)
        AS rejected_records;
