-- Joins in SQL --
use emp;
create table M1(ID INT PRIMARY KEY,NAME VARCHAR(20));
insert into M1 values(101,'ram'),(102,'sham'),(104,'vijay'),(106,'ravan');

drop table M2;
create table M2(ID INT PRIMARY KEY,salary int);
insert into M2 values(101,50000),(102,45000),(103,75000),(105,85000);

select * from M1;
select * from M2;

-- Inner Join --

select M1.ID,M1.NAME,M2.salary from M1
inner join M2
on M1.ID=M2.ID;

-- Left Join --
select * from M1
left join M2
on M1.ID=M2.ID;

-- RIGHT Join --
select * from M1
Right join M2
on M1.ID=M2.ID;

-- Full outer join (Left join  union  right join) --
select * from M1
left join M2
on M1.ID=M2.ID

union

select * from M1
Right join M2
on M1.ID=M2.ID;

-- Cross join --
select Name,Salary from M1
cross join M2
order by Name;

create table T_Shirt(color varchar(10));
insert into T_Shirt values('Blue'),('Red'),('Pink');

create table Size(Size_Name varchar(20));
insert into Size values('Small'),('Mediun'),('Large');

select * from T_Shirt;
select * from Size;

select Color,Size_Name from T_Shirt
cross join Size
order by color;



CREATE DATABASE DAY_4;

USE DAY_4;


CREATE TABLE employees (
    employee_id INT,
    employee_name VARCHAR(50),
    department_id INT
);

INSERT INTO employees VALUES
(1, 'Rahul', 101),
(2, 'Priya', 102),
(3, 'Amit', 103),
(4, 'Sneha', 104),
(5, 'Karan', 105);


CREATE TABLE departments (
    department_id INT,
    department_name VARCHAR(50)
);

INSERT INTO departments VALUES
(101, 'IT'),
(102, 'HR'),
(103, 'Finance'),
(106, 'Marketing'),
(107, 'Sales');


-- INNER JOIN — 5 Questions
-- Display the employee name and department name for all employees who have a matching department.
select employee_name ,department_name from employees 
inner join departments
on employees.department_id=departments.department_id;
-- Display the employee ID, employee name, and department name using INNER JOIN.
select employee_id,employee_name,department_name from employees
inner join departments
on employees.department_id=departments.department_id;
-- Display only the employees who work in the IT department.
SELECT employee_name
FROM employees
INNER JOIN departments
ON employees.department_id = departments.department_id
WHERE departments.department_name = 'IT';

-- Display the employees who work in the HR or Finance department.
SELECT employee_name
FROM employees
INNER JOIN departments
ON employees.department_id = departments.department_id
WHERE departments.department_name in ('Finance','HR');
-- Display the employee name and department ID for employees whose department exists in the departments table
SELECT employee_name, employees.department_id
FROM employees
INNER JOIN departments
ON employees.department_id = departments.department_id;

-- LEFT JOIN — 5 Questions
-- Display all employees along with their department names.
select * from employees
left join departments
on employees.department_id = departments.department_id;
-- Find employees who do not have a matching department.
SELECT employees.employee_name
FROM employees
LEFT JOIN departments
ON employees.department_id = departments.department_id
WHERE departments.department_id IS NULL;
-- Display employee_name, employee_id, and department_name for all employees.
SELECT employees.employee_name,employees.employee_id,departments.department_name
FROM employees
INNER JOIN departments
ON employees.department_id = departments.department_id;




-- 3. RIGHT JOIN — 5 Questions
-- Display all departments along with the employees working in them.
-- Display departments that do not have any employees.
-- Display employee_name and department_name using RIGHT JOIN.

-- FULL OUTER JOIN
-- Display all employees and all departments, including unmatched records.
-- Display employees without departments and departments without employees.

-- CROSS JOIN
-- Display every possible combination of employee_name and department_name.
-- Display employee_name and department_id from both tables using CROSS JOIN.
