-- Employee Management System
-- MySQL 8.0+

CREATE DATABASE IF NOT EXISTS employee_management;
USE employee_management;

DROP VIEW IF EXISTS employee_department_view;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(80) NOT NULL UNIQUE,
    location VARCHAR(80) NOT NULL
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    job_title VARCHAR(80) NOT NULL,
    salary DECIMAL(10,2) NOT NULL CHECK (salary >= 0),
    hire_date DATE NOT NULL,
    department_id INT,
    manager_id INT NULL,
    CONSTRAINT fk_employee_department
        FOREIGN KEY (department_id) REFERENCES departments(department_id),
    CONSTRAINT fk_employee_manager
        FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
        ON DELETE SET NULL
);

INSERT INTO departments (department_name, location) VALUES
('IT', 'Nagpur'),
('HR', 'Pune'),
('Finance', 'Mumbai'),
('Sales', 'Nagpur');

INSERT INTO employees
(full_name, email, job_title, salary, hire_date, department_id, manager_id)
VALUES
('Aarav Sharma', 'aarav.sharma@example.com', 'IT Manager', 85000, '2021-04-12', 1, NULL),
('Priya Patil', 'priya.patil@example.com', 'Java Developer', 62000, '2022-06-20', 1, 1),
('Rahul Verma', 'rahul.verma@example.com', 'SQL Developer', 58000, '2023-01-15', 1, 1),
('Sneha Deshmukh', 'sneha.deshmukh@example.com', 'HR Manager', 70000, '2020-09-01', 2, NULL),
('Karan Mehta', 'karan.mehta@example.com', 'HR Executive', 42000, '2023-03-10', 2, 4),
('Isha Kulkarni', 'isha.kulkarni@example.com', 'Accountant', 52000, '2022-11-05', 3, NULL),
('Vikram Singh', 'vikram.singh@example.com', 'Sales Executive', 45000, '2024-02-18', 4, NULL),
('Neha Joshi', 'neha.joshi@example.com', 'Sales Executive', 47000, '2023-08-22', 4, 7);

-- Verify inserted data
SELECT * FROM departments;
SELECT * FROM employees;
