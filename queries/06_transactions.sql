
-- HCL SQL Assessment 3
-- Part E: Transactions and ACID
-- Questions 35 to 40

USE hcl_sql_assessment3;

-- Q35: Create Accounts table
CREATE TABLE IF NOT EXISTS Accounts (
    Account_ID INT PRIMARY KEY,
    Account_Name VARCHAR(50) NOT NULL,
    Balance DECIMAL(10,2) NOT NULL
);

-- Insert sample account records
INSERT IGNORE INTO Accounts
(Account_ID, Account_Name, Balance)
VALUES
(1, 'Account A', 20000),
(2, 'Account B', 10000);

-- Display initial balances
SELECT * FROM Accounts;


-- Q35: Transfer 5000 from Account A to Account B
START TRANSACTION;

UPDATE Accounts
SET Balance = Balance - 5000
WHERE Account_ID = 1;

UPDATE Accounts
SET Balance = Balance + 5000
WHERE Account_ID = 2;

COMMIT;

-- Verify final balances
SELECT * FROM Accounts;


-- Q36: COMMIT example
START TRANSACTION;

UPDATE Accounts
SET Balance = 18000
WHERE Account_ID = 1;

COMMIT;

SELECT * FROM Accounts;


-- Q36: ROLLBACK example
START TRANSACTION;

UPDATE Accounts
SET Balance = 10000
WHERE Account_ID = 1;

ROLLBACK;

-- Verify that the uncommitted update was cancelled
SELECT * FROM Accounts;


-- Q37: ACID properties
-- Atomicity: All operations succeed or none are applied.
-- Consistency: Database remains in a valid state.
-- Isolation: Concurrent transactions do not interfere improperly.
-- Durability: Committed changes remain permanently saved.


-- Q38: Dirty Read demonstration
-- Execute in Session 1:
-- START TRANSACTION;
-- UPDATE Accounts SET Balance = 12000 WHERE Account_ID = 1;
--
-- Execute in Session 2:
-- SET SESSION TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
-- SELECT * FROM Accounts WHERE Account_ID = 1;
--
-- Return to Session 1:
-- ROLLBACK;


-- Q39: READ COMMITTED isolation level
SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;

-- SERIALIZABLE isolation level
-- Use when stricter transaction isolation is required.
SET SESSION TRANSACTION ISOLATION LEVEL SERIALIZABLE;


-- Q40: Rollback when an update fails
START TRANSACTION;

UPDATE Accounts
SET Balance = Balance - 2000
WHERE Account_ID = 1;

-- Cancel uncommitted changes
ROLLBACK;

-- Verify previous committed balance
SELECT * FROM Accounts;
