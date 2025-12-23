CREATE TABLE employee (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    department_id VARCHAR(3),
    salary INT
);

INSERT INTO employee (emp_id, name, department_id, salary) VALUES
(101, 'Abhishek', 'D01', 62000),
(102, 'Shubham', 'D01', 58000),
(103, 'Priya', 'D02', 67000),
(104, 'Rohit', 'D02', 64000),
(105, 'Neha', 'D03', 72000),
(106, 'Aman', 'D03', 55000),
(107, 'Ravi', 'D04', 60000),
(108, 'Sneha', 'D04', 75000),
(109, 'Kiran', 'D05', 70000),
(110, 'Tanuja', 'D05', 65000);

CREATE TABLE department (
    department_id VARCHAR(3) PRIMARY KEY,
    department_name VARCHAR(50),
    location VARCHAR(50)
);

INSERT INTO department (department_id, department_name, location) VALUES
('D01', 'Sales', 'Mumbai'),
('D02', 'Marketing', 'Delhi'),
('D03', 'Finance', 'Pune'),
('D04', 'HR', 'Bengaluru'),
('D05', 'IT', 'Hyderabad');

CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    emp_id INT,
    sale_amount INT,
    sale_date DATE,
    FOREIGN KEY (emp_id) REFERENCES employee(emp_id)
);

INSERT INTO sales (sale_id, emp_id, sale_amount, sale_date) VALUES
(201, 101, 4500, '2025-01-05'),
(202, 102, 7800, '2025-01-10'),
(203, 103, 6700, '2025-01-14'),
(204, 104, 12000, '2025-01-20'),
(205, 105, 9800, '2025-02-02'),
(206, 106, 10500, '2025-02-05'),
(207, 107, 3200, '2025-02-09'),
(208, 108, 5100, '2025-02-15'),
(209, 109, 3900, '2025-02-20'),
(210, 110, 7200, '2025-03-01');


-- SELECT name
-- FROM employee
-- WHERE salary > (
--     SELECT AVG(salary)
--     FROM employee
-- );

-- SELECT e.name
-- FROM employee e
-- WHERE e.department_id = (
--     SELECT department_id
--     FROM employee
--     GROUP BY department_id
--     ORDER BY AVG(salary) DESC
--     LIMIT 1
-- );

-- SELECT DISTINCT e.name
-- FROM employee e
-- WHERE EXISTS (
--     SELECT 1
--     FROM sales s
--     WHERE s.emp_id = e.emp_id
-- );

-- SELECT e.name, s.sale_amount
-- FROM employee e
-- JOIN sales s
-- ON e.emp_id = s.emp_id
-- ORDER BY s.sale_amount DESC
-- LIMIT 1;

-- SELECT name
-- FROM employee
-- WHERE salary > (
--     SELECT salary
--     FROM employee
--     WHERE name = 'Shubham'
-- ); 


