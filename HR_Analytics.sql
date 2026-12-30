DROP TABLE IF EXISTS hr_employees;
CREATE TABLE hr_employees (
    "Age" INT,
    "Attrition" VARCHAR(10),
    "BusinessTravel" VARCHAR(50),
    "DailyRate" INT,
    "Department" VARCHAR(100),
    "DistanceFromHome" INT,
    "Education" INT,
    "EducationField" VARCHAR(100),
    "EmployeeCount" INT,
    "EmployeeNumber" INT PRIMARY KEY,
    "EnvironmentSatisfaction" INT,
    "Gender" VARCHAR(20),
    "HourlyRate" INT,
    "JobInvolvement" INT,
    "JobLevel" INT,
    "JobRole" VARCHAR(100),
    "JobSatisfaction" INT,
    "MaritalStatus" VARCHAR(30),
    "MonthlyIncome" INT,
    "MonthlyRate" INT,
    "NumCompaniesWorked" INT,
    "Over18" VARCHAR(5),
    "OverTime" VARCHAR(10),
    "PercentSalaryHike" INT,
    "PerformanceRating" INT,
    "RelationshipSatisfaction" INT,
    "StandardHours" INT,
    "StockOptionLevel" INT,
    "TotalWorkingYears" INT,
    "TrainingTimesLastYear" INT,
    "WorkLifeBalance" INT,
    "YearsAtCompany" INT,
    "YearsInCurrentRole" INT,
    "YearsSinceLastPromotion" INT,
    "YearsWithCurrManager" INT
);
DROP TABLE IF EXISTS hr_employees;

CREATE TABLE hr_employees (
    age INT,
    attrition VARCHAR(10),
    businesstravel VARCHAR(50),
    dailyrate INT,
    department VARCHAR(100),
    distancefromhome INT,
    education INT,
    educationfield VARCHAR(100),
    employeecount INT,
    employeenumber INT PRIMARY KEY,
    environmentsatisfaction INT,
    gender VARCHAR(20),
    hourlyrate INT,
    jobinvolvement INT,
    joblevel INT,
    jobrole VARCHAR(100),
    jobsatisfaction INT,
    maritalstatus VARCHAR(30),
    monthlyincome INT,
    monthlyrate INT,
    numcompaniesworked INT,
    over18 VARCHAR(5),
    overtime VARCHAR(10),
    percentsalaryhike INT,
    performancerating INT,
    relationshipsatisfaction INT,
    standardhours INT,
    stockoptionlevel INT,
    totalworkingyears INT,
    trainingtimeslastyear INT,
    worklifebalance INT,
    yearsatcompany INT,
    yearsincurrentrole INT,
    yearssincelastpromotion INT,
    yearswithcurrmanager INT
);
SELECT * FROM hr_employees LIMIT 1;
SELECT * FROM hr_employees;
-- HR ANALYTICS PROJECT
-- 1. Total Employees
SELECT COUNT(*) AS total_employees
FROM hr_employees;

-- 2. Employees Left
SELECT COUNT(*) AS employees_left
FROM hr_employees
WHERE attrition = 'Yes';

-- 3. Active Employees
SELECT COUNT(*) AS active_employees
FROM hr_employees
WHERE attrition = 'No';

-- 4. Attrition Rate
SELECT ROUND(237 * 100.0 / 1470, 2) AS attrition_rate;
-- 5. Department-wise Attrition
SELECT department, COUNT(*)
FROM hr_employees
WHERE attrition = 'Yes'
GROUP BY department;

-- 6. Gender-wise Attrition
SELECT gender, COUNT(*)
FROM hr_employees
WHERE attrition = 'Yes'
GROUP BY gender;

-- 7. Age Group-wise Attrition
SELECT
CASE
    WHEN age BETWEEN 18 AND 25 THEN '18-25'
    WHEN age BETWEEN 26 AND 35 THEN '26-35'
    WHEN age BETWEEN 36 AND 45 THEN '36-45'
    WHEN age BETWEEN 46 AND 55 THEN '46-55'
    ELSE '56+'
END AS age_group,
COUNT(*)
FROM hr_employees
WHERE attrition = 'Yes'
GROUP BY age_group
ORDER BY age_group;
-- 8. Job Role-wise Attrition
SELECT jobrole, COUNT(*)
FROM hr_employees
WHERE attrition = 'Yes'
GROUP BY jobrole
ORDER BY COUNT(*) DESC;

-- 9. Overtime-wise Attrition
SELECT overtime, COUNT(*)
FROM hr_employees
WHERE attrition = 'Yes'
GROUP BY overtime;

-- 10. Business Travel-wise Attrition
SELECT businesstravel, COUNT(*)
FROM hr_employees
WHERE attrition = 'Yes'
GROUP BY businesstravel;

-- 11. Marital Status-wise Attrition
SELECT maritalstatus, COUNT(*)
FROM hr_employees
WHERE attrition = 'Yes'
GROUP BY maritalstatus;
-- 12. Average Age - Left vs Stayed
SELECT attrition, ROUND(AVG(age), 2) AS average_age
FROM hr_employees
GROUP BY attrition;

-- 13. Average Monthly Income - Left vs Stayed
SELECT attrition, ROUND(AVG(monthlyincome), 2) AS avg_income
FROM hr_employees
GROUP BY attrition;

-- 14. Average Years at Company - Left vs Stayed
SELECT attrition, ROUND(AVG(yearsatcompany), 2) AS avg_years
FROM hr_employees
GROUP BY attrition;

-- 15. Job Satisfaction-wise Attrition
SELECT jobsatisfaction, COUNT(*)
FROM hr_employees
WHERE attrition = 'Yes'
GROUP BY jobsatisfaction
ORDER BY jobsatisfaction;

-- 16. Work-Life Balance-wise Attrition
SELECT worklifebalance, COUNT(*)
FROM hr_employees
WHERE attrition = 'Yes'
GROUP BY worklifebalance
ORDER BY worklifebalance;
-- 17. Average Distance from Home - Left vs Stayed
SELECT attrition, ROUND(AVG(distancefromhome), 2) AS avg_distance
FROM hr_employees
GROUP BY attrition;

-- 18. Top 5 Job Roles with Highest Average Monthly Income
SELECT jobrole, ROUND(AVG(monthlyincome), 2) AS avg_income
FROM hr_employees
GROUP BY jobrole
ORDER BY avg_income DESC
LIMIT 5;