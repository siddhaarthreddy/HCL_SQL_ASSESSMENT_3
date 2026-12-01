
-- HCL SQL Assessment 3
-- Part D: Views, Indexes and Constraints
-- Questions 28 to 34

USE hcl_sql_assessment3;

-- Q28: Create a view for employees earning more than 50000
CREATE OR REPLACE VIEW HighSalaryEmployees AS
SELECT
    Employee_ID,
    Employee_Name,
    Department_ID,
    Salary,
    City
FROM Employee
WHERE Salary > 50000;


-- Q29: Retrieve records from the HighSalaryEmployees view
SELECT * FROM HighSalaryEmployees;


-- Q30: Create an index on the City column
CREATE INDEX idx_employee_city
ON Employee(City);

-- Verify the index
SHOW INDEX FROM Employee;


-- Q31: Clustered and Non-Clustered Indexes
-- In MySQL InnoDB, the primary key is the clustered index.
-- Secondary indexes are separate index structures.
-- Example secondary index:
CREATE INDEX idx_employee_name
ON Employee(Employee_Name);


-- Q32: Create a table demonstrating constraints
CREATE TABLE IF NOT EXISTS Employee_Details (
    Employee_ID INT PRIMARY KEY,
    Employee_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Age INT CHECK (Age >= 18),
    Salary DECIMAL(10,2) CHECK (Salary > 0),
    Department_ID INT,
    CONSTRAINT fk_details_department
        FOREIGN KEY (Department_ID)
        REFERENCES Department(Department_ID)
);


-- Verify the table structure
DESC Employee_Details;


-- Q33: ON DELETE CASCADE demonstration

CREATE TABLE IF NOT EXISTS Department_Cascade (
    Department_ID INT PRIMARY KEY,
    Department_Name VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS Employee_Cascade (
    Employee_ID INT PRIMARY KEY,
    Employee_Name VARCHAR(100),
    Department_ID INT,
    FOREIGN KEY (Department_ID)
        REFERENCES Department_Cascade(Department_ID)
        ON DELETE CASCADE
);

INSERT INTO Department_Cascade
VALUES (201, 'Testing');

INSERT INTO Employee_Cascade
VALUES (1, 'Rahul', 201);

DELETE FROM Department_Cascade
WHERE Department_ID = 201;

-- Verify cascading deletion
SELECT * FROM Employee_Cascade;


-- Q33: ON DELETE SET NULL demonstration

CREATE TABLE IF NOT EXISTS Department_SetNull (
    Department_ID INT PRIMARY KEY,
    Department_Name VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS Employee_SetNull (
    Employee_ID INT PRIMARY KEY,
    Employee_Name VARCHAR(100),
    Department_ID INT NULL,
    FOREIGN KEY (Department_ID)
        REFERENCES Department_SetNull(Department_ID)
        ON DELETE SET NULL
);

INSERT INTO Department_SetNull
VALUES (301, 'Development');

INSERT INTO Employee_SetNull
VALUES (2, 'Priya', 301);

DELETE FROM Department_SetNull
WHERE Department_ID = 301;

-- Verify that employee remains with NULL Department_ID
SELECT * FROM Employee_SetNull;


-- Q34: Test foreign key restriction
-- Expected to fail because Department_ID 999 does not exist.
-- Uncomment the following query to test it separately.

/*
INSERT INTO Employee
(Employee_ID, Employee_Name, Department_ID, Salary, City)
VALUES
(8, 'Ramesh', 999, 45000, 'Hyderabad');
*/
