-- Databricks notebook source
SELECT * FROM manufacturing.manufacturing_schema.gold_daily_production;


SELECT * FROM manufacturing.manufacturing_schema.gold_machine_performance;


SELECT * FROM manufacturing.manufacturing_schema.gold_quality_analysis;


SELECT * FROM manufacturing.manufacturing_schema.gold_downtime_analysis;



-- COMMAND ----------

SELECT
    SUM(units_produced) AS silver_total
FROM manufacturing.manufacturing_schema.silver_production;


-- COMMAND ----------

SELECT
    SUM(total_units_produced) AS gold_total
FROM manufacturing.manufacturing_schema.gold_daily_production;


-- COMMAND ----------

SELECT
    SUM(defective_units) AS silver_defective_units,
    SUM(good_units) AS silver_good_units
FROM manufacturing.manufacturing_schema.silver_quality_inspections;


-- COMMAND ----------

SELECT
    SUM(total_defective_units) AS gold_defective_units,
    SUM(total_good_units) AS gold_good_units
FROM manufacturing.manufacturing_schema.gold_quality_analysis;
