CREATE DATABASE StudentDB;

USE StudentDB;

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Age INT,
    Gender VARCHAR(10),
    Course VARCHAR(50),
    City VARCHAR(50)
);

INSERT INTO Students VALUES
(1,'Aarav','Sharma',20,'Male','BCA','Pune'),
(2,'Ananya','Patil',21,'Female','BBA','Mumbai'),
(3,'Rohan','Singh',22,'Male','BCA','Delhi'),
(4,'Priya','Gupta',20,'Female','BCom','Pune'),
(5,'Karan','Mehta',23,'Male','MBA','Ahmedabad'),
(6,'Sneha','Joshi',21,'Female','BCA','Nagpur'),
(7,'Rahul','Yadav',22,'Male','BBA','Lucknow'),
(8,'Pooja','Patel',20,'Female','BCom','Surat'),
(9,'Vikas','Verma',24,'Male','MBA','Jaipur'),
(10,'Neha','Reddy',21,'Female','BCA','Hyderabad'),
(11,'Arjun','Kumar',20,'Male','BCA','Pune'),
(12,'Isha','Nair',22,'Female','MBA','Kochi'),
(13,'Manish','Jain',21,'Male','BBA','Indore'),
(14,'Kavya','Rao',20,'Female','BCA','Bengaluru'),
(15,'Amit','Shah',23,'Male','MBA','Mumbai'),
(16,'Riya','Kapoor',19,'Female','BCom','Delhi'),
(17,'Siddharth','Mishra',22,'Male','BCA','Kanpur'),
(18,'Meera','Das',21,'Female','BBA','Kolkata'),
(19,'Nikhil','Chopra',24,'Male','MBA','Chandigarh'),
(20,'Divya','Saxena',20,'Female','BCA','Pune'),
(21,'Aditya','Roy',21,'Male','BCom','Kolkata'),
(22,'Simran','Kaur',22,'Female','MBA','Amritsar'),
(23,'Yash','Pandey',20,'Male','BCA','Varanasi'),
(24,'Tanvi','Kulkarni',21,'Female','BBA','Pune'),
(25,'Harsh','Malhotra',23,'Male','MBA','Delhi'),
(26,'Naina','Bansal',20,'Female','BCA','Jaipur'),
(27,'Deepak','Tiwari',22,'Male','BCom','Lucknow'),
(28,'Shreya','Mohan',21,'Female','BBA','Chennai'),
(29,'Abhishek','Soni',24,'Male','MBA','Bhopal'),
(30,'Aditi','Deshmukh',20,'Female','BCA','Pune'),
(31,'Rakesh','Pillai',21,'Male','BCA','Kochi'),
(32,'Mansi','Agarwal',22,'Female','MBA','Noida'),
(33,'Varun','Bhatia',20,'Male','BBA','Delhi'),
(34,'Nidhi','Garg',21,'Female','BCom','Gurgaon'),
(35,'Akash','Dubey',23,'Male','MBA','Kanpur'),
(36,'Payal','Singh',20,'Female','BCA','Patna'),
(37,'Mohit','Arora',21,'Male','BBA','Ludhiana'),
(38,'Sakshi','Jha',22,'Female','MBA','Ranchi'),
(39,'Rajat','Seth',20,'Male','BCom','Chandigarh'),
(40,'Komal','Bhatt',21,'Female','BCA','Dehradun'),
(41,'Ankit','Rawat',22,'Male','BCA','Pune'),
(42,'Preeti','Mishra',20,'Female','BBA','Allahabad'),
(43,'Gaurav','Khanna',23,'Male','MBA','Delhi'),
(44,'Sonal','Yadav',21,'Female','BCom','Lucknow'),
(45,'Nitin','Ahuja',20,'Male','BCA','Jaipur'),
(46,'Ruchi','Sinha',22,'Female','MBA','Patna'),
(47,'Pranav','Joshi',21,'Male','BBA','Nagpur'),
(48,'Swati','Menon',20,'Female','BCA','Bengaluru'),
(49,'Hemant','Gupta',24,'Male','MBA','Indore'),
(50,'Tanya','Kapoor',21,'Female','BCom','Mumbai');

select * from child;
alter table child
add column Mark INT default 0;

alter table child
drop column mark;

alter table child
rename column StudentID to Roll_No;

alter table students
rename child;

INSERT INTO child VALUES
(51, 'Aniket', 'Varape', 21, 'Male', 'BTech', 'Kolhapur');


-- update
update child
set mark = 90
where roll_no =1;

update child
set  course = 'B-tech'
where roll_no = 2;

select * from child;

-- delete
delete from child
where roll_no = 51;

select * from child
where course ='BBA';

delete from child
where course = 'BBA';

set sql_safe_updates =0;


select * from child;
-- Insert a student with ID 51, name Ritesh Kumar, age 22, gender Male, course BCA, city Pune.
INSERT INTO child VALUES 
(51, 'Ritesh', 'Kumar', 22, 'Male', 'BCA', 'Pune');
DESC child;

-- Insert a student with ID 52, name Pallavi Sharma, age 20, gender Female, course BBA, city Delhi.
insert into child values
(52, 'Pallavi', 'Sharma', 20, 'Female', 'BBA', 'Delhi');

-- Insert three new student records in a single query.
insert into child values
(53, 'Sanket', 'Sharma', 21, 'Male', 'MBA', 'Pune'),
(54, 'Saurabh', 'Patil', 20, 'Male', 'BSC', 'Kolhapur'),
(55,'Sanmesh','Jadhav',23,'Male','Btech','Kolhapur');

-- Insert a student whose course is MBA and city is Bengaluru.
insert into child values
(56,'Sanmesh','Jadhav',23,'Male','MBA','Bengaluru');

-- Insert a student with ID 57 and age 19.
INSERT INTO child
VALUES
(57, 'Amit', 'Patil', 19, 'Male', 'BCA', 'Mumbai');

-- Update the city of the student with StudentID 10 to Pune.
update child
set city = 'Pune'
where roll_no =10;

SELECT * FROM child
WHERE Roll_No = 10;


-- Change the course of the student with StudentID 25 from MBA to MCA.
update child
set course = 'MCA'
where Roll_no=25;

SELECT * FROM child
WHERE Roll_No = 25;

-- Increase the age of all students enrolled in BCA by 1 year.
SET SQL_SAFE_UPDATES = 0;
UPDATE child
SET Age = Age + 1
WHERE Course = 'BCA';

SELECT * FROM child
WHERE Course = 'BCA';

-- Update the city of all students from Delhi to New Delhi.
UPDATE child
SET City = 'New Delhi'
WHERE City = 'Delhi';

-- Change the gender of the student with StudentID 40 to Female.
UPDATE child
SET Gender = 'Female'
WHERE Roll_No = 40;

SELECT * FROM child
WHERE Roll_No = 40;



-- Delete the student whose StudentID is 50.
delete from child
where roll_no =50;

-- Delete all students whose city is Jaipur.
delete from child
where city='Jaipur'

-- Delete all students whose age is greater than 23.
delete FROM child
WHERE Age > 23;


-- Delete all students enrolled in the BCom course.
delete from child
where course ='Bcom'

-- Delete all records from the Students table without deleting the table itself.
DELETE FROM child;