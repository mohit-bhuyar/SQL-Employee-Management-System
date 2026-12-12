USE employee_management;

-- A reusable employee/department report
CREATE OR REPLACE VIEW employee_department_view AS
SELECT e.employee_id,
       e.full_name,
       e.email,
       e.job_title,
       e.salary,
       d.department_name,
       d.location
FROM employees e
LEFT JOIN departments d
    ON e.department_id = d.department_id;

-- View usage
SELECT * FROM employee_department_view;

-- Stored procedure: list employees in a department
DROP PROCEDURE IF EXISTS GetEmployeesByDepartment;

DELIMITER //
CREATE PROCEDURE GetEmployeesByDepartment(IN dept_name VARCHAR(80))
BEGIN
    SELECT e.employee_id, e.full_name, e.job_title, e.salary
    FROM employees e
    INNER JOIN departments d
        ON e.department_id = d.department_id
    WHERE d.department_name = dept_name
    ORDER BY e.full_name;
END //
DELIMITER ;

-- Example call
CALL GetEmployeesByDepartment('IT');
