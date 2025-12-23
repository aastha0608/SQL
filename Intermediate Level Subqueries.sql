USE trial
-- SELECT name
-- FROM employee
-- WHERE department_id = (
--     SELECT department_id
--     FROM employee
--     WHERE name = 'Abhishek'
-- );

-- SELECT DISTINCT d.department_name
-- FROM department d
-- JOIN employee e
-- ON d.department_id = e.department_id
-- WHERE e.salary > 60000;

-- SELECT d.department_name
-- FROM department d
-- JOIN employee e ON d.department_id = e.department_id
-- JOIN sales s ON e.emp_id = s.emp_id
-- WHERE s.sale_amount = (
--     SELECT MAX(sale_amount)
--     FROM sales
-- );

-- SELECT DISTINCT e.name
-- FROM employee e
-- JOIN sales s ON e.emp_id = s.emp_id
-- WHERE s.sale_amount > (
--     SELECT AVG(sale_amount)
--     FROM sales
-- );

-- SELECT SUM(s.sale_amount) AS total_sales
-- FROM employee e
-- JOIN sales s ON e.emp_id = s.emp_id
-- WHERE e.salary > (
--     SELECT AVG(salary)
--     FROM employee
-- );



