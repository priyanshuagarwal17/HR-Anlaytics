-- Create a View
CREATE VIEW DepartmentAttritionSummary AS
SELECT
    Department,
    COUNT(EmployeeNumber) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Attrition_Count
FROM
    hr_alldata
GROUP BY
    Department;

-- How to use the View
SELECT
    Department,
    Total_Employees,
    Attrition_Count,
    (Attrition_Count / Total_Employees) * 100 AS Attrition_Rate_Percentage
FROM
    DepartmentAttritionSummary
ORDER BY
    Attrition_Rate_Percentage DESC;