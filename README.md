NAME : N.SIDDHARTHA REDDY


UNIVERSITY ID : 2300031045

\# HCL Training – SQL Assessment 3



\## Project Overview



This project is part of my HCL SQL Assessment 3. It focuses on practising SQL queries and understanding how relational databases work using MySQL.



I created a database named `hcl\_sql\_assessment3` and worked with Department, Employee and Project tables. I also practised inserting, updating, deleting and retrieving records, along with joins, aggregate functions, views, indexes, constraints and transactions.



\## Technologies Used



\- MySQL 8.0

\- MySQL Command Line Client

\- SQL



\## Database Details



\*\*Database Name:\*\* `hcl\_sql\_assessment3`



\*\*Tables:\*\*

\- Department

\- Employee

\- Project

\- Employee\_Details

\- Accounts



Additional tables are used to demonstrate `ON DELETE CASCADE` and `ON DELETE SET NULL`.



\## Project Structure



```text

SQL-Assessment-3/

│

├── README.md

│

├── database/

│   ├── 01\_create\_tables.sql

│   └── 02\_insert\_sample\_data.sql

│

├── queries/

│   ├── 03\_crud\_queries.sql

│   ├── 04\_joins\_aggregations.sql

│   ├── 05\_views\_indexes\_constraints.sql

│   └── 06\_transactions.sql

│

└── screenshots/

```



\## Assessment Topics Covered



\### Part A – Relational Database Concepts

\- Relational database concepts

\- Primary keys and foreign keys

\- Normalization

\- Referential integrity

\- Database relationships



\### Part B – CRUD Operations and Filtering

\- CREATE, INSERT, UPDATE and DELETE

\- SELECT with WHERE

\- IN and BETWEEN

\- LIKE pattern matching

\- NULL value filtering



\### Part C – Joins and Aggregations

\- INNER JOIN

\- LEFT JOIN

\- RIGHT JOIN

\- FULL OUTER JOIN equivalent using UNION

\- GROUP BY and HAVING

\- COUNT, SUM, AVG, MAX and MIN



\### Part D – Views, Indexes and Constraints

\- Views

\- Index creation

\- Clustered and non-clustered indexes

\- PRIMARY KEY, NOT NULL and UNIQUE

\- CHECK and FOREIGN KEY constraints

\- ON DELETE CASCADE and ON DELETE SET NULL



\### Part E – Transactions and ACID

\- START TRANSACTION

\- COMMIT and ROLLBACK

\- ACID properties

\- Dirty reads

\- Transaction isolation levels



\## How to Run the Project



1\. Install MySQL 8.0.

2\. Open MySQL Command Line Client.

3\. Execute `database/01\_create\_tables.sql`.

4\. Execute `database/02\_insert\_sample\_data.sql`.

5\. Execute the required SQL scripts from the `queries` folder.

6\. Check the query outputs in MySQL.



Run the sample data script only once on a fresh database to avoid duplicate primary-key errors.



\## Learning Outcome



Through this assessment, I gained practical experience in writing SQL queries, managing relational databases, retrieving information from multiple tables, applying constraints and understanding transaction management.



I also practised verifying query results using sample data.



\## Screenshot Evidence



The `screenshots` folder contains evidence of database creation, table creation, SQL query execution, joins, aggregations and transaction operations.



\## Conclusion



This assessment helped me improve my understanding of MySQL and relational database management through practical SQL exercises.

