-- Healthcare Staffing and Scheduling Analysis
-- Author: Rao Ferguson

-- 1. View employee records
SELECT *
FROM Healthcare_Employee_Data
WHERE employee_id != 'Total';

-- 2. Employee count and total payroll
SELECT COUNT(*) AS employee_count,
SUM(total_pay) AS total_payroll
FROM Healthcare_Employee_Data
WHERE employee_id != 'Total';

-- 3. Payroll by department
SELECT department,
SUM(total_pay) AS department_payroll
FROM Healthcare_Employee_Data
WHERE employee_id != 'Total'
GROUP BY department
ORDER BY department_payroll DESC;

-- 4. Overtime analysis by department
SELECT department,
SUM(overtime_hours) AS total_overtime_hours,
SUM(overtime_pay) AS total_overtime_pay
FROM Healthcare_Employee_Data
WHERE employee_id != 'Total'
GROUP BY department
ORDER BY total_overtime_hours DESC;

-- 5. Employees working overtime
SELECT employee_name,
department,
job_title,
overtime_hours,
overtime_pay
FROM Healthcare_Employee_Data
WHERE overtime_hours > 0
AND employee_id != 'Total'
ORDER BY overtime_hours DESC;
