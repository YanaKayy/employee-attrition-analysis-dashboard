-- Employee Attrition Analysis
-- BigQuery Table: `hr_attrition.hr_attrition_data`
-- 1. View full dataset
SELECT *
FROM `hr_attrition.hr_attrition_data`;
-- 1. Total Attrition
SELECT COUNTIF(Attrition) AS total_attrition
FROM `hr_attrition.hr_attrition_data`;
-- 2. Total Employees
SELECT COUNT(`Employee Number`) AS total_employees
FROM `hr_attrition.hr_attrition_data`;
-- 3. Attrition Rate
SELECT ROUND(
        COUNTIF(Attrition) * 100.0 / COUNT(*),
        2
    ) AS attrition_rate
FROM `hr_attrition.hr_attrition_data`;
-- 4. Average Tenure
SELECT ROUND(AVG(`Years At Company`), 0) AS average_tenure_years
FROM `hr_attrition.hr_attrition_data`;
-- 5. Active Employees
SELECT COUNTIF(Attrition = FALSE) AS active_employees
FROM `hr_attrition.hr_attrition_data`;
-- 6. Attrition by Job Role
SELECT `Job Role`,
    COUNTIF(Attrition) AS attrition_count,
    ROUND(
        COUNTIF(Attrition) * 100.0 / SUM(COUNTIF(Attrition)) OVER(),
        2
    ) AS attrition_percentage
FROM `hr_attrition.hr_attrition_data`
GROUP BY `Job Role`
ORDER BY attrition_count DESC;
-- 7. Attrition by Experience Group
SELECT CASE
        WHEN `Years At Company` BETWEEN 0 AND 1 THEN '0-1'
        WHEN `Years At Company` BETWEEN 2 AND 3 THEN '1-3'
        WHEN `Years At Company` BETWEEN 4 AND 5 THEN '3-5'
        WHEN `Years At Company` BETWEEN 6 AND 10 THEN '5-10'
        WHEN `Years At Company` BETWEEN 11 AND 15 THEN '10-15'
        WHEN `Years At Company` BETWEEN 16 AND 20 THEN '15-20'
        ELSE '20+'
    END AS experience_group,
    COUNTIF(Attrition) AS attrition_count,
    ROUND(
        COUNTIF(Attrition) * 100.0 / SUM(COUNTIF(Attrition)) OVER(),
        2
    ) AS attrition_percentage
FROM `hr_attrition.hr_attrition_data`
GROUP BY experience_group
ORDER BY CASE
        WHEN experience_group = '0-1' THEN 1
        WHEN experience_group = '1-3' THEN 2
        WHEN experience_group = '3-5' THEN 3
        WHEN experience_group = '5-10' THEN 4
        WHEN experience_group = '10-15' THEN 5
        WHEN experience_group = '15-20' THEN 6
        ELSE 7
    END;
-- 8. Attrition by Department
SELECT Department,
    COUNTIF(Attrition) AS attrition_count,
    ROUND(
        COUNTIF(Attrition) * 100.0 / SUM(COUNTIF(Attrition)) OVER(),
        2
    ) AS attrition_percentage
FROM `hr_attrition.hr_attrition_data`
GROUP BY Department
ORDER BY attrition_count DESC;
-- 9. Salary vs Attrition
SELECT CASE
        WHEN `Monthly Income` < 2000 THEN '0K-2K'
        WHEN `Monthly Income` < 5000 THEN '2K-5K'
        WHEN `Monthly Income` < 10000 THEN '5K-10K'
        WHEN `Monthly Income` < 15000 THEN '10K-15K'
        ELSE '15K-20K'
    END AS salary_group,
    COUNTIF(Attrition) AS attrition_count,
    ROUND(
        COUNTIF(Attrition) * 100.0 / SUM(COUNTIF(Attrition)) OVER(),
        2
    ) AS attrition_percentage
FROM `hr_attrition.hr_attrition_data`
GROUP BY salary_group
ORDER BY attrition_count DESC;
-- 10. Tenure vs Attrition
SELECT CASE
        WHEN `Years At Company` BETWEEN 0 AND 1 THEN '0-1'
        WHEN `Years At Company` BETWEEN 2 AND 3 THEN '1-3'
        WHEN `Years At Company` BETWEEN 4 AND 5 THEN '3-5'
        WHEN `Years At Company` BETWEEN 6 AND 10 THEN '5-10'
        WHEN `Years At Company` BETWEEN 11 AND 15 THEN '10-15'
        WHEN `Years At Company` BETWEEN 16 AND 20 THEN '15-20'
        ELSE '20+'
    END AS tenure_group,
    ROUND(COUNTIF(Attrition) * 100.0 / COUNT(*), 2) AS attrition_rate
FROM `hr_attrition.hr_attrition_data`
GROUP BY tenure_group
ORDER BY MIN(`Years At Company`);
-- 11. Attrition by Gender
SELECT Gender,
    COUNTIF(Attrition) AS attrition_count
FROM `hr_attrition.hr_attrition_data`
GROUP BY Gender
ORDER BY attrition_count DESC;