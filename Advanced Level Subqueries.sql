-- SELECT name
-- FROM employee e
-- WHERE NOT EXISTS (
--     SELECT 1
--     FROM sales s
--     WHERE s.emp_id = e.emp_id
-- );

-- SELECT d.department_name
-- FROM department d
-- JOIN employee e ON d.department_id = e.department_id
-- GROUP BY d.department_name
-- HAVING AVG(e.salary) > 55000;

-- SELECT d.department_name
-- FROM department d
-- JOIN employee e ON d.department_id = e.department_id
-- JOIN sales s ON e.emp_id = s.emp_id
-- GROUP BY d.department_name
-- HAVING SUM(s.sale_amount) > 10000;

-- SELECT e.name, s.sale_amount
-- FROM employee e
-- JOIN sales s ON e.emp_id = s.emp_id
-- ORDER BY s.sale_amount DESC
-- LIMIT 1 OFFSET 1;
USE trail
-- SELECT name
-- FROM employee
-- WHERE salary > (
--     SELECT MAX(sale_amount)
--     FROM sales
-- );




