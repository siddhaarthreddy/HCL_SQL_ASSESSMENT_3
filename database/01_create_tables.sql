
-- SQL Assessment 3
-- Database and Table Creation

CREATE DATABASE IF NOT EXISTS hcl_sql_assessment3;

USE hcl_sql_assessment3;

-- 1. Create Department table
CREATE TABLE IF NOT EXISTS Department (
    Department_ID INT PRIMARY KEY,
    Department_Name VARCHAR(50) NOT NULL UNIQUE
);

-- 2. Create Employee table
CREATE TABLE IF NOT EXISTS Employee (
    Employee_ID INT PRIMARY KEY,
    Employee_Name VARCHAR(100) NOT NULL,
    Department_ID INT NULL,
    Salary DECIMAL(10,2) NOT NULL,
    City VARCHAR(50),
    CONSTRAINT fk_employee_department
        FOREIGN KEY (Department_ID)
        REFERENCES Department(Department_ID)
        ON DELETE SET NULL
);

-- 3. Create Project table
CREATE TABLE IF NOT EXISTS Project (
    Project_ID INT PRIMARY KEY,
    Project_Name VARCHAR(100) NOT NULL,
    Department_ID INT NOT NULL,
    Budget DECIMAL(12,2) NOT NULL,
    CONSTRAINT fk_project_department
        FOREIGN KEY (Department_ID)
        REFERENCES Department(Department_ID)
);
