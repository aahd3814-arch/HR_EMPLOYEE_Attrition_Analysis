-- 1. Overall HR KPIs (Total Employees, Attrition Count, Attrition Rate %, Avg Age, Avg Income)
SELECT 
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate_pct,
    ROUND(AVG(Age), 1) AS avg_age,
    ROUND(AVG(MonthlyIncome), 2) AS avg_monthly_income
FROM wa_fn_usec__hr_employee_attrition;

-- 2. Attrition Rate by Department
SELECT 
    Department,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate_pct
FROM wa_fn_usec__hr_employee_attrition
GROUP BY Department
ORDER BY attrition_rate_pct DESC;

-- 3. Impact of OverTime on Attrition
SELECT 
    OverTime,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate_pct
FROM wa_fn_usec__hr_employee_attrition
GROUP BY OverTime;

-- 4. Monthly Income Comparison (Attrition: Yes vs No)
SELECT 
    Attrition,
    COUNT(*) AS employee_count,
    ROUND(AVG(MonthlyIncome), 2) AS avg_income,
    MIN(MonthlyIncome) AS min_income,
    MAX(MonthlyIncome) AS max_income
FROM wa_fn_usec__hr_employee_attrition
GROUP BY Attrition;

-- 5. Attrition Rate by Job Role
SELECT 
    JobRole,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate_pct
FROM wa_fn_usec__hr_employee_attrition
GROUP BY JobRole
ORDER BY attrition_rate_pct DESC;