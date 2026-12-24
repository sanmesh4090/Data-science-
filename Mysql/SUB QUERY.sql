CREATE DATABASE company_db;

USE company_db;


CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    position VARCHAR(50),
    salary INT,
    joining_date DATE
);


INSERT INTO employees VALUES
(1,'Amit Sharma','IT','Developer',55000,'2021-01-15'),
(2,'Priya Patel','HR','HR Executive',42000,'2020-11-20'),
(3,'Rahul Verma','Finance','Accountant',48000,'2019-07-10'),
(4,'Sneha Kulkarni','IT','Data Analyst',60000,'2022-03-05'),
(5,'Rohit Singh','Sales','Sales Manager',52000,'2021-09-12'),
(6,'Neha Joshi','HR','Recruiter',40000,'2023-01-18'),
(7,'Vikas Mehta','IT','Developer',58000,'2020-05-30'),
(8,'Anjali Desai','Marketing','SEO Specialist',45000,'2021-06-25'),
(9,'Karan Shah','Finance','Financial Analyst',62000,'2018-08-14'),
(10,'Pooja Nair','IT','Tester',39000,'2022-02-10'),
(11,'Suresh Patil','Admin','Office Manager',47000,'2019-03-21'),
(12,'Riya Kapoor','IT','Developer',54000,'2020-12-01'),
(13,'Aditya Rao','Sales','Sales Executive',43000,'2021-04-19'),
(14,'Meena Iyer','Finance','Accountant',51000,'2018-10-10'),
(15,'Nikhil Jain','IT','System Admin',56000,'2019-09-15'),
(16,'Kavita Sharma','Marketing','Content Writer',41000,'2022-05-12'),
(17,'Arjun Gupta','IT','Data Scientist',75000,'2021-07-22'),
(18,'Divya Reddy','HR','HR Manager',68000,'2017-11-30'),
(19,'Manoj Kumar','Sales','Sales Executive',42000,'2020-06-18'),
(20,'Shweta Mishra','IT','UI Designer',47000,'2023-02-01'),
(21,'Deepak Yadav','Finance','Auditor',53000,'2019-01-09'),
(22,'Pallavi Patil','Marketing','Digital Marketer',46000,'2021-03-17'),
(23,'Varun Khanna','IT','Developer',59000,'2020-04-25'),
(24,'Tanvi Shah','HR','Recruiter',40500,'2022-07-13'),
(25,'Gaurav Singh','Sales','Sales Manager',61000,'2018-06-29'),
(26,'Rakesh Jain','Admin','Supervisor',44000,'2019-12-11'),
(27,'Komal Mehta','Marketing','Social Media Manager',47000,'2021-08-19'),
(28,'Sanjay Patel','Finance','Accountant',50000,'2017-05-16'),
(29,'Aarti Kulkarni','IT','Tester',38500,'2023-01-10'),
(30,'Nitin Sharma','IT','Developer',62000,'2020-09-22'),
(31,'Ritu Verma','HR','HR Executive',41500,'2021-11-11'),
(32,'Prakash Nair','Sales','Sales Executive',43000,'2019-02-02'),
(33,'Yogesh Patil','IT','System Engineer',57000,'2018-07-07'),
(34,'Kiran Desai','Marketing','Brand Manager',65000,'2017-03-14'),
(35,'Sonal Kapoor','Finance','Financial Analyst',63000,'2019-10-05'),
(36,'Harish Gupta','Admin','Clerk',36000,'2022-04-28'),
(37,'Bhavna Shah','IT','Developer',56000,'2020-01-20'),
(38,'Ajay Singh','Sales','Sales Executive',44000,'2021-02-16'),
(39,'Lata Joshi','HR','HR Manager',70000,'2016-12-30'),
(40,'Rohan Mehta','IT','Data Analyst',61000,'2022-09-09'),
(41,'Nisha Reddy','Marketing','SEO Specialist',45500,'2020-03-13'),
(42,'Akash Sharma','Finance','Accountant',49500,'2019-05-23'),
(43,'Seema Patil','Admin','Office Assistant',35000,'2023-01-05'),
(44,'Vivek Kumar','IT','Developer',64000,'2021-06-06'),
(45,'Preeti Iyer','HR','Recruiter',41000,'2022-08-18'),
(46,'Mohit Khanna','Sales','Sales Manager',67000,'2018-04-24'),
(47,'Rashmi Desai','Marketing','Content Writer',42000,'2020-10-10'),
(48,'Ankit Jain','Finance','Auditor',55000,'2019-06-12'),
(49,'Pankaj Yadav','IT','System Admin',58000,'2018-11-01'),
(50,'Swati Gupta','IT','Data Scientist',78000,'2021-12-15');


SELECT * FROM employees;

DELETE FROM EMPLOYEES
WHERE EMP_ID = 1;

COMMIT;

ROLLBACK;

SELECT distinct DEPARTMENT
FROM EMPLOYEES;


SELECT * FROM EMPLOYEES -- SECOND HIGHEST SALARY
ORDER BY SALARY DESC
LIMIT 1
OFFSET 1;


SELECT * FROM employees;
-- SUB QUERY

-- FIND THE SECOND HIGHEST SALARY

-- 1. Employees whose salary is greater than the average salary
SELECT * FROM EMPLOYEES
WHERE SALARY > (SELECT AVG(SALARY) FROM EMPLOYEES)
ORDER BY SALARY;

-- 2. Employee name and salary greater than minimum salary
SELECT EMP_NAME, SALARY FROM EMPLOYEES
WHERE SALARY > (SELECT MIN(SALARY) FROM EMPLOYEES)
ORDER BY SALARY;

-- 3. Employees whose salary is equal to maximum salary.
SELECT * FROM EMPLOYEES
WHERE SALARY = (SELECT MAX(SALARY) FROM EMPLOYEES);

-- 4.Employees working in the same department as 'PRIYA PATEL'
SELECT * FROM EMPLOYEES
WHERE DEPARTMENT = (SELECT DEPARTMENT FROM EMPLOYEES WHERE EMP_NAME = 'PRIYA PATEL');

-- 5. Find employees who joined before Arjun Gupta.
SELECT * FROM EMPLOYEES
WHERE JOINING_DATE > (SELECT JOINING_DATE FROM EMPLOYEES WHERE EMP_NAME='ARJUN GUPTA' );


-- 8. Departments that have more employees than HR
SELECT DEPARTMENT, COUNT(DEPARTMENT) FROM EMPLOYEES
GROUP BY DEPARTMENT
HAVING  COUNT(DEPARTMENT) > (SELECT COUNT(DEPARTMENT) FROM EMPLOYEES WHERE DEPARTMENT = 'HR');

-- 8. Employees who earn more than the average salary of IT department
SELECT DEPARTMENT,EMP_NAME, AVG(SALARY) FROM EMPLOYEES
GROUP BY DEPARTMENT,EMP_NAME
HAVING AVG(SALARY)> (SELECT AVG(SALARY) FROM EMPLOYEES WHERE DEPARTMENT = 'IT');

-- 8. Employees whose salary is below the average salary of Finance department
SELECT EMP_NAME, AVG(SALARY) FROM EMPLOYEES
WHERE SALARY < (SELECT AVG(SALARY) FROM EMPLOYEES WHERE DEPARTMENT = 'FINANCE');

-- 5. Employees whose salary is greater than 'Priya Patel'
SELECT * FROM EMPLOYEES 
WHERE SALARY > (SELECT SALARY FROM EMPLOYEES WHERE EMP_NAME = 'PRIYA PATEL');

-- 6. Newest employee(s) in the company
SELECT * FROM EMPLOYEES
WHERE JOINING_DATE = (SELECT MAX(JOINING_DATE) FROM EMPLOYEES);

-- 6. Employees whose salary is higher than the average salary of the IT department
SELECT * FROM EMPLOYEES
WHERE SALARY > (SELECT AVG(SALARY) FROM EMPLOYEES WHERE DEPARTMENT = 'IT')
ORDER BY SALARY;

-- 7. Employees who have the same position as 'Riya Kapoor'
SELECT * FROM EMPLOYEES
WHERE POSITION = (SELECT POSITION FROM EMPLOYEES WHERE EMP_NAME = 'RIYA KAPOOR');

-- 8. Second highest salary
SELECT * FROM EMPLOYEES
ORDER BY SALARY DESC
LIMIT 1
OFFSET 1;

SELECT MAX(SALARY) AS SECOND FROM EMPLOYEES
WHERE SALARY < (SELECT MAX(SALARY) FROM EMPLOYEES);

-- 9. Employees whose salary is less than average salary of Finance department
SELECT * FROM EMPLOYEES
WHERE SALARY < (SELECT AVG(SALARY) FROM EMPLOYEES WHERE DEPARTMENT = 'FINANCE')
ORDER BY SALARY;