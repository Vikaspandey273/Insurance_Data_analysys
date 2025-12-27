CREATE DATABASE IF NOT EXISTS insurance_db;
USE insurance_db;

-- View data
SELECT * FROM insurance;

-- Total records
SELECT COUNT(*) AS total_records FROM insurance;

-- Missing values
SELECT
    SUM(CASE WHEN age IS NULL THEN 1 ELSE 0 END) AS age_nulls,
    SUM(CASE WHEN sex IS NULL THEN 1 ELSE 0 END) AS sex_nulls,
    SUM(CASE WHEN bmi IS NULL THEN 1 ELSE 0 END) AS bmi_nulls,
    SUM(CASE WHEN children IS NULL THEN 1 ELSE 0 END) AS children_nulls,
    SUM(CASE WHEN smoker IS NULL THEN 1 ELSE 0 END) AS smoker_nulls,
    SUM(CASE WHEN region IS NULL THEN 1 ELSE 0 END) AS region_nulls,
    SUM(CASE WHEN charges IS NULL THEN 1 ELSE 0 END) AS charges_nulls
FROM insurance;

-- Average charges by smoker
SELECT smoker, ROUND(AVG(charges),2) AS avg_charges
FROM insurance
GROUP BY smoker;

-- Region-wise charges
SELECT region, ROUND(AVG(charges),2) AS avg_charges
FROM insurance
GROUP BY region;

-- BMI category analysis
SELECT
    CASE
        WHEN bmi < 18.5 THEN 'Underweight'
        WHEN bmi BETWEEN 18.5 AND 24.9 THEN 'Normal'
        WHEN bmi BETWEEN 25 AND 29.9 THEN 'Overweight'
        ELSE 'Obese'
    END AS bmi_category,
    ROUND(AVG(charges),2) AS avg_charges
FROM insurance
GROUP BY bmi_category;

-- Top high charges
SELECT *
FROM insurance
ORDER BY charges DESC
LIMIT 5;