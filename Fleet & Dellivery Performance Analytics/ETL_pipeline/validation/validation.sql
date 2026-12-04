-- Databricks notebook source
SELECT COUNT(*)
FROM logistics.logistic_schema.bronze_drivers;


SELECT COUNT(*)
FROM logistics.logistic_schema.bronze_vehicles;


SELECT COUNT(*)
FROM logistics.logistic_schema.bronze_routes;


SELECT COUNT(*)
FROM logistics.logistic_schema.bronze_deliveries;


-- COMMAND ----------

SELECT
    source_file_name,
    ingestion_timestamp,
    COUNT(*) AS total_records
FROM logistics.logistic_schema.bronze_deliveries
GROUP BY
    source_file_name,
    ingestion_timestamp;


-- COMMAND ----------

-- check valid rows
SELECT COUNT(*) FROM logistics.logistic_schema..silver_drivers;


SELECT COUNT(*) FROM logistics.logistic_schema.silver_vehicles;


SELECT COUNT(*) FROM logistics.logistic_schema.silver_routes;


SELECT COUNT(*) FROM logistics.logistic_schema.silver_deliveries;


-- COMMAND ----------

-- check invalid rows
SELECT * FROM logistics.logistic_schema.silver_drivers_rejected;


SELECT * FROM logistics.logistic_schema.silver_vehicles_rejected;


SELECT * FROM logistics.logistic_schema.silver_routes_rejected;


SELECT * FROM logistics.logistic_schema.silver_deliveries_rejected;
SELECT
    validation_reason,
    COUNT(*) AS rejected_records
FROM logistics.logistic_schema.silver_deliveries_rejected
GROUP BY validation_reason
ORDER BY rejected_records DESC;



-- COMMAND ----------

SELECT
    (SELECT COUNT(*) FROM logistics.logistic_schema.bronze_deliveries)
        AS bronze_records,


    (SELECT COUNT(*) FROM logistics.logistic_schema.silver_deliveries)
        AS valid_records,


    (SELECT COUNT(*) FROM logistics.logistic_schema.silver_deliveries_rejected)
        AS rejected_records;


-- COMMAND ----------

SELECT *
FROM logistics.default.gold_delivery_performance
LIMIT 20;


SELECT *
FROM logistics.logistic_schema.gold_route_performance
LIMIT 20;


SELECT *
FROM logistics.logistic_schema.gold_driver_performance
LIMIT 20;


SELECT *
FROM logistics.logistic_schema.gold_vehicle_performance
LIMIT 20;


-- COMMAND ----------

-- check delivery reconciliation
SELECT
    COUNT(*) AS silver_deliveries
FROM logistics.logistic_schema.silver_deliveries;


SELECT
    SUM(total_deliveries) AS gold_deliveries
FROM logistics.logistic_schema.gold_delivery_performance;



-- COMMAND ----------

SELECT
    COUNT(*) AS silver_deliveries
FROM logistics.logistic_schema.silver_deliveries;


SELECT
    SUM(total_deliveries) AS gold_route
FROM logistics.logistic_schema.gold_route_performance;

-- COMMAND ----------

-- check late delivery reconciliationj
SELECT
    COUNT(*) AS silver_late_deliveries
FROM logistics.logistic_schema.silver_deliveries
WHERE delivery_status = 'DELIVERED'
  AND actual_delivery_time > promised_delivery_time;


SELECT
    SUM(late_deliveries) AS gold_late_deliveries
FROM logistics.logistic_schema.gold_delivery_performance;



-- COMMAND ----------

SELECT
    COUNT(*) AS silver_late_deliveries
FROM logistics.logistic_schema.silver_deliveries
WHERE delivery_status = 'DELIVERED'
  AND actual_delivery_time > promised_delivery_time;


SELECT
    SUM(late_deliveries) AS gold_late_deliveries
FROM logistics.logistic_schema.gold_route_performance;


-- COMMAND ----------

