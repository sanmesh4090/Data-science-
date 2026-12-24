CREATE DATABASE DATA;
use DATA;
CREATE TABLE Patients (
    PatientID INT PRIMARY KEY,
    PatientName VARCHAR(50),
    Age INT,
    Gender VARCHAR(10),
    Disease VARCHAR(50),
    Doctor VARCHAR(50),
    City VARCHAR(50),
    BillAmount DECIMAL(10,2)
);

INSERT INTO Patients VALUES
(1, 'Amit', 25, 'Male', 'Diabetes', 'Dr. Sharma', 'Pune', 12000),
(2, 'Priya', 32, 'Female', 'Fever', 'Dr. Patel', 'Mumbai', 3000),
(3, 'Rahul', 45, 'Male', 'Heart Disease', 'Dr. Sharma', 'Delhi', 45000),
(4, 'Sneha', 29, 'Female', 'Diabetes', 'Dr. Khan', 'Pune', 15000),
(5, 'Vikas', 50, 'Male', 'Cancer', 'Dr. Patel', 'Mumbai', 80000),
(6, 'Neha', 22, 'Female', 'Fever', 'Dr. Sharma', 'Delhi', 2500),
(7, 'Rohit', 35, 'Male', 'Asthma', 'Dr. Khan', 'Pune', 10000),
(8, 'Anjali', 40, 'Female', 'Cancer', 'Dr. Patel', 'Mumbai', 75000),
(9, 'Karan', 28, 'Male', 'Diabetes', 'Dr. Sharma', 'Delhi', 11000),
(10, 'Pooja', 38, 'Female', 'Heart Disease', 'Dr. Khan', 'Pune', 50000),
(11, 'Arjun', 31, 'Male', 'Fever', 'Dr. Patel', 'Mumbai', 3500),
(12, 'Meera', 27, 'Female', 'Asthma', 'Dr. Sharma', 'Delhi', 9000),
(13, 'Suresh', 55, 'Male', 'Cancer', 'Dr. Khan', 'Pune', 90000),
(14, 'Kavya', 24, 'Female', 'Diabetes', 'Dr. Patel', 'Mumbai', 13000),
(15, 'Manoj', 48, 'Male', 'Heart Disease', 'Dr. Sharma', 'Delhi', 48000),
(16, 'Riya', 30, 'Female', 'Fever', 'Dr. Khan', 'Pune', 2800),
(17, 'Deepak', 42, 'Male', 'Asthma', 'Dr. Patel', 'Mumbai', 9500),
(18, 'Nisha', 36, 'Female', 'Cancer', 'Dr. Sharma', 'Delhi', 85000),
(19, 'Ajay', 33, 'Male', 'Diabetes', 'Dr. Khan', 'Pune', 14000),
(20, 'Simran', 26, 'Female', 'Fever', 'Dr. Patel', 'Mumbai', 3200);

select * from patients;


-- Count the number of patients for each disease.
select disease,count(*) as patients_count
from patients
group by disease;

-- Find the average bill amount for each disease.
select disease,avg(BillAmount)
from patients
group by disease;
 
-- Find the total bill amount collected by each doctor.
select Doctor,sum(BillAmount)
from patients
group by Doctor;

-- Count the number of patients treated by each doctor.
select Doctor,count(*)
from patients
group by Doctor;

-- Find the maximum bill amount for each disease.
select disease,max(BillAmount)
from patients
group by disease;

-- Find the minimum bill amount for each disease.
select disease,min(BillAmount)
from patients
group by disease;

-- Show the average age of patients grouped by gender.
select Gender,avg(Age)
from patients
group by Gender;

-- Count the number of patients in each city.
SELECT City, COUNT(*) 
FROM patients
GROUP BY City;

-- Find the total bill amount generated from each city.
SELECT City, SUM(BillAmount) AS Total_Bill
FROM Patients
GROUP BY City;

-- Display diseases having more than 3 patients using GROUP BY and HAVING.
SELECT Disease, COUNT(*) AS Patients_Count
FROM Patients
GROUP BY Disease
HAVING COUNT(*) > 3;

-- Display the top 5 patients with the highest bill amounts.
SELECT *
FROM Patients
ORDER BY BillAmount DESC
LIMIT 5;
-- Display the first 3 patient records.
SELECT *
FROM Patients
LIMIT 3;
-- Show the top 7 youngest patients.
SELECT *
FROM Patients
ORDER BY Age ASC
LIMIT 7;
-- Display 5 patient records after skipping the first 5 records.
SELECT *
FROM Patients
LIMIT 5 OFFSET 5;
-- Display all patients whose age is between 25 and 40.
select * 
from Patients
where Age between 25 and 40;
-- Display all patients whose bill amount is between 10,000 and 50,000.
select * 
from Patients
where BillAmount between 10000 and 50000;
-- Show all patients whose names start with the letter 'A'.
select *
from Patients
where PatientName like 'A%';
-- Display patients whose names end with the letter 'a'.
select *
from Patients
where PatientName like '%a';
-- Show patients whose city is either Pune or Mumbai using the IN operator.
select *
from Patients
where City in('Pune','Mubai');
-- Display patients who are suffering from Diabetes, Cancer, or Asthma using the IN operator.
select *
from Patients
where Disease in('Diabetes','Cancer','Asthma');

-- Find all patients whose bill amount is greater than 20,000.
select *
from Patients
where BillAmount>20000;

-- Display patients whose age is less than 30 years.
select *
from Patients
where Age<30;


-- Show all patients whose age is greater than 35 and bill amount is greater than 15,000.
select *
from Patients
where Age>35 and BillAmount>15000;
-- Find patients who are from Delhi and suffering from Fever.
select *
from Patients
where City='Delhi' and Disease='Fever';
-- Display patients who are suffering from Cancer or Heart Disease.
select *
from Patients
where Disease in ('Cancer','Heart Disease');
-- Show all patients sorted by bill amount in ascending order.
select * 
from Patients
order by BillAmount desc;
-- Display all patients sorted by age in descending order.
select * 
from Patients
order by Age desc;