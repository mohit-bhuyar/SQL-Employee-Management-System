# Employee Management System — MySQL SQL Project

A beginner-friendly database project demonstrating relational database design and common SQL operations.

## Features
- Department and employee tables with primary/foreign keys
- Sample employee and department records
- CRUD examples
- JOIN queries
- GROUP BY and aggregate reports
- Subqueries
- A view for employee/department reporting
- A stored procedure to list employees by department

## Requirements
- MySQL 8.0+
- MySQL Workbench (recommended) or MySQL command-line client

## How to run in MySQL Workbench
1. Open MySQL Workbench and connect to your local MySQL server.
2. Open `sql/01_schema_and_data.sql` and execute the entire script.
3. Open `sql/02_queries.sql` and execute queries individually or as a script.
4. Optional: run `sql/03_procedure_and_view.sql` to create the view and stored procedure.

## Suggested practice
Try changing the sample data, then run the reports again. Practice writing your own queries for:
- Employees earning more than the company average
- Department-wise average salary
- Employees hired in a selected year
- Departments with more than one employee
- The second-highest salary

## Project structure
- `sql/01_schema_and_data.sql` — creates database, tables, and sample records
- `sql/02_queries.sql` — CRUD, joins, aggregates, and subqueries
- `sql/03_procedure_and_view.sql` — view and stored procedure

## Resume description
**Employee Management System | MySQL**
Designed a relational employee database using MySQL with department and employee tables, primary and foreign key constraints, and sample data. Implemented CRUD operations, joins, aggregate reports, subqueries, views, and a stored procedure to retrieve department-wise employee information.
