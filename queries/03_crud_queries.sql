
-- HCL SQL Assessment 3
-- Part B: CRUD Operations and Filtering
-- Questions 8 to 17

USE hcl_sql_assessment3;

-- Q8: Employee table creation is available in 01_create_tables.sql

-- Q9: Insert a new employee
INSERT INTO Employee
(Employee_ID, Employee_Name, Department_ID, Salary, City)
VALUES
(7, 'Anil', 101, 48000, 'Hyderabad');

-- Verify Q9
SELECT * FROM Employee WHERE Employee_ID = 7;


-- Q10: Update Ravi's salary to 50000
UPDATE Employee
SET Salary = 50000
WHERE Employee_Name = 'Ravi';

-- Verify Q10
SELECT * FROM Employee WHERE Employee_Name = 'Ravi';


-- Q11: Delete employee with Employee_ID 7
DELETE FROM Employee
WHERE Employee_ID = 7;

-- Verify Q11
SELECT * FROM Employee WHERE Employee_ID = 7;


-- Q12: Employees earning more than 45000
SELECT *
FROM Employee
WHERE Salary > 45000;


-- Q13: Employees from Hyderabad or Vijayawada
SELECT *
FROM Employee
WHERE City IN ('Hyderabad', 'Vijayawada');


-- Q14: Employees earning between 40000 and 60000
SELECT *
FROM Employee
WHERE Salary BETWEEN 40000 AND 60000;


-- Q15: Employees whose names start with P
SELECT *
FROM Employee
WHERE Employee_Name LIKE 'P%';


-- Q16: Employees whose names contain the letter 'a'
SELECT *
FROM Employee
WHERE Employee_Name LIKE '%a%';


-- Q17: Employees without a department
SELECT *
FROM Employee
WHERE Department_ID IS NULL;
