CREATE DATABASE healthcare;
USE healthcare;

SELECT COUNT(*) AS total_rows FROM healthcare_dataset;

SELECT Name, Age, Gender, `Date of Admission`, COUNT(*) AS duplicate_count
FROM healthcare_dataset
GROUP BY Name, Age, Gender, `Date of Admission`
HAVING COUNT(*) > 1
LIMIT 10;

SET SQL_SAFE_UPDATES = 0;

UPDATE healthcare_dataset
SET Name = CONCAT(
  UPPER(SUBSTRING(SUBSTRING_INDEX(Name, ' ', 1), 1, 1)),
  LOWER(SUBSTRING(SUBSTRING_INDEX(Name, ' ', 1), 2)),
  ' ',
  UPPER(SUBSTRING(SUBSTRING_INDEX(Name, ' ', -1), 1, 1)),
  LOWER(SUBSTRING(SUBSTRING_INDEX(Name, ' ', -1), 2))
);

SELECT Name FROM healthcare_dataset LIMIT 10;

DELETE FROM healthcare_dataset
WHERE Name IN (
  SELECT * FROM (
    SELECT Name
    FROM healthcare_dataset
    GROUP BY Name, Age, Gender, `Date of Admission`
    HAVING COUNT(*) > 1
  ) AS dupes
);

SELECT Name, Age, Gender, `Date of Admission`, COUNT(*) AS duplicate_count
FROM healthcare_dataset
GROUP BY Name, Age, Gender, `Date of Admission`
HAVING COUNT(*) > 1
LIMIT 10;

SELECT COUNT(*) AS total_rows FROM healthcare_dataset;

SELECT COUNT(*) AS total_rows FROM healthcare_dataset;

SELECT Name, Age, Gender, `Date of Admission`, COUNT(*) AS duplicate_count
FROM healthcare_dataset
GROUP BY Name, Age, Gender, `Date of Admission`
HAVING COUNT(*) > 1
LIMIT 10;

SELECT `Medical Condition`, 
       COUNT(*) AS total_patients,
       ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM healthcare_dataset), 2) AS percentage
FROM healthcare_dataset
GROUP BY `Medical Condition`
ORDER BY total_patients DESC;

SELECT `Medical Condition`,
       ROUND(AVG(`Billing Amount`), 2) AS avg_billing,
       ROUND(MIN(`Billing Amount`), 2) AS min_billing,
       ROUND(MAX(`Billing Amount`), 2) AS max_billing
FROM healthcare_dataset
GROUP BY `Medical Condition`
ORDER BY avg_billing DESC;

SELECT `Admission Type`,
       COUNT(*) AS total_patients,
       ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM healthcare_dataset), 2) AS percentage,
       ROUND(AVG(`Billing Amount`), 2) AS avg_billing
FROM healthcare_dataset
GROUP BY `Admission Type`
ORDER BY total_patients DESC;

SELECT `Insurance Provider`,
       COUNT(*) AS total_patients,
       ROUND(AVG(`Billing Amount`), 2) AS avg_billing,
       ROUND(SUM(`Billing Amount`), 2) AS total_revenue
FROM healthcare_dataset
GROUP BY `Insurance Provider`
ORDER BY total_patients DESC;

SELECT 
  CASE 
    WHEN Age < 18 THEN 'Under 18'
    WHEN Age BETWEEN 18 AND 35 THEN '18-35'
    WHEN Age BETWEEN 36 AND 50 THEN '36-50'
    WHEN Age BETWEEN 51 AND 65 THEN '51-65'
    ELSE 'Above 65'
  END AS age_group,
  COUNT(*) AS total_patients,
  ROUND(AVG(`Billing Amount`), 2) AS avg_billing
FROM healthcare_dataset
GROUP BY age_group
ORDER BY total_patients DESC;

SELECT Gender,
       COUNT(*) AS total_patients,
       ROUND(AVG(`Billing Amount`), 2) AS avg_billing,
       ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM healthcare_dataset), 2) AS percentage
FROM healthcare_dataset
GROUP BY Gender
ORDER BY total_patients DESC;

SELECT Hospital,
       COUNT(*) AS total_patients,
       ROUND(AVG(`Billing Amount`), 2) AS avg_billing,
       COUNT(DISTINCT `Medical Condition`) AS conditions_treated
FROM healthcare_dataset
GROUP BY Hospital
ORDER BY total_patients DESC
LIMIT 10;