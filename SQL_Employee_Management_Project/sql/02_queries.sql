USE employee_management;

-- 1. Read all employees
SELECT * FROM employees;

-- 2. Select employees with salary greater than 50,000
SELECT full_name, job_title, salary
FROM employees
WHERE salary > 50000
ORDER BY salary DESC;

-- 3. Update an employee's salary (example)
UPDATE employees
SET salary = 64000
WHERE email = 'priya.patil@example.com';

-- 4. Insert a new employee (example)
-- Uncomment to execute:
-- INSERT INTO employees (full_name, email, job_title, salary, hire_date, department_id)
-- VALUES ('Amit Rao', 'amit.rao@example.com', 'Tester', 48000, '2025-01-10', 1);

-- 5. Delete an employee (example; uncomment to execute)
-- DELETE FROM employees WHERE email = 'amit.rao@example.com';

-- 6. INNER JOIN: employee names with department names
SELECT e.employee_id, e.full_name, e.job_title, d.department_name
FROM employees e
INNER JOIN departments d
    ON e.department_id = d.department_id
ORDER BY d.department_name, e.full_name;

-- 7. Department-wise employee count
SELECT d.department_name, COUNT(e.employee_id) AS employee_count
FROM departments d
LEFT JOIN employees e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
ORDER BY employee_count DESC;

-- 8. Average salary in each department
SELECT d.department_name, ROUND(AVG(e.salary), 2) AS average_salary
FROM departments d
JOIN employees e ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;

-- 9. Employees earning above the company average
SELECT full_name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees)
ORDER BY salary DESC;

-- 10. Highest salary in each department
SELECT d.department_name, MAX(e.salary) AS highest_salary
FROM departments d
JOIN employees e ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;

-- 11. Employees hired after 1 January 2023
SELECT full_name, hire_date
FROM employees
WHERE hire_date > '2023-01-01'
ORDER BY hire_date;

-- 12. Find employees and their manager names (self join)
SELECT e.full_name AS employee_name,
       m.full_name AS manager_name
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.employee_id;

-- 13. Departments having more than one employee
SELECT d.department_name, COUNT(*) AS employee_count
FROM departments d
JOIN employees e ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
HAVING COUNT(*) > 1;

-- 14. Second-highest distinct salary
SELECT MAX(salary) AS second_highest_salary
FROM employees
WHERE salary < (SELECT MAX(salary) FROM employees);
