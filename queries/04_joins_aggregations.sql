
-- HCL SQL Assessment 3
-- Part C: Joins and Aggregations
-- Questions 18 to 27

USE hcl_sql_assessment3;

-- Q18: INNER JOIN - Employee names with department names
SELECT
    Employee.Employee_Name,
    Department.Department_Name
FROM Employee
INNER JOIN Department
ON Employee.Department_ID = Department.Department_ID;


-- Q19: LEFT JOIN - All employees including those without departments
SELECT
    Employee.Employee_ID,
    Employee.Employee_Name,
    Department.Department_Name
FROM Employee
LEFT JOIN Department
ON Employee.Department_ID = Department.Department_ID;


-- Q20: RIGHT JOIN - All departments including those without employees
SELECT
    Employee.Employee_ID,
    Employee.Employee_Name,
    Department.Department_ID,
    Department.Department_Name
FROM Employee
RIGHT JOIN Department
ON Employee.Department_ID = Department.Department_ID;


-- Q21: FULL OUTER JOIN equivalent using LEFT JOIN, RIGHT JOIN and UNION
SELECT
    Employee.Employee_ID,
    Employee.Employee_Name,
    Department.Department_ID,
    Department.Department_Name
FROM Employee
LEFT JOIN Department
ON Employee.Department_ID = Department.Department_ID

UNION

SELECT
    Employee.Employee_ID,
    Employee.Employee_Name,
    Department.Department_ID,
    Department.Department_Name
FROM Employee
RIGHT JOIN Department
ON Employee.Department_ID = Department.Department_ID;


-- Q22: Employee count for each department
SELECT
    Department.Department_ID,
    Department.Department_Name,
    COUNT(Employee.Employee_ID) AS Employee_Count
FROM Department
LEFT JOIN Employee
ON Department.Department_ID = Employee.Department_ID
GROUP BY
    Department.Department_ID,
    Department.Department_Name;


-- Q23: Average salary for each department
SELECT
    Department.Department_ID,
    Department.Department_Name,
    AVG(Employee.Salary) AS Average_Salary
FROM Department
LEFT JOIN Employee
ON Department.Department_ID = Employee.Department_ID
GROUP BY
    Department.Department_ID,
    Department.Department_Name;


-- Q24: Departments having more than one employee
SELECT
    Department.Department_ID,
    Department.Department_Name,
    COUNT(Employee.Employee_ID) AS Employee_Count
FROM Department
INNER JOIN Employee
ON Department.Department_ID = Employee.Department_ID
GROUP BY
    Department.Department_ID,
    Department.Department_Name
HAVING COUNT(Employee.Employee_ID) > 1;


-- Q25: Maximum and minimum salary
SELECT
    MAX(Salary) AS Maximum_Salary,
    MIN(Salary) AS Minimum_Salary
FROM Employee;


-- Q26: Total salary expenditure by department
SELECT
    Department.Department_ID,
    Department.Department_Name,
    SUM(Employee.Salary) AS Total_Salary
FROM Department
LEFT JOIN Employee
ON Department.Department_ID = Employee.Department_ID
GROUP BY
    Department.Department_ID,
    Department.Department_Name;


-- Q27: Department names and count of employees earning more than 50000
SELECT
    Department.Department_Name,
    COUNT(Employee.Employee_ID) AS Employee_Count
FROM Department
LEFT JOIN Employee
ON Department.Department_ID = Employee.Department_ID
AND Employee.Salary > 50000
GROUP BY
    Department.Department_ID,
    Department.Department_Name;
