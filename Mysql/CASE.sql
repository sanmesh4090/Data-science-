CREATE DATABASE CASE_TOPIC;

USE CASE_TOPIC;


CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    Name VARCHAR(50),
    Gender VARCHAR(10),
    Marks INT,
    City VARCHAR(50)
);

INSERT INTO Students VALUES
(1,'Amit','Male',78,'Pune'),
(2,'Riya','Female',56,'Mumbai'),
(3,'Sahil','Male',91,'Delhi'),
(4,'Kajal','Female',67,'Pune'),
(5,'Rohan','Male',45,'Nashik'),
(6,'Priya','Female',88,'Mumbai'),
(7,'Sameer','Male',73,'Delhi'),
(8,'Sneha','Female',95,'Pune'),
(9,'Jay','Male',62,'Nashik'),
(10,'Ankita','Female',81,'Mumbai'),
(11,'Vikas','Male',55,'Delhi'),
(12,'Pooja','Female',92,'Pune'),
(13,'Harsh','Male',37,'Nashik'),
(14,'Neha','Female',66,'Mumbai'),
(15,'Manoj','Male',59,'Delhi'),
(16,'Shweta','Female',97,'Pune'),
(17,'Yash','Male',84,'Nashik'),
(18,'Divya','Female',48,'Mumbai'),
(19,'Karan','Male',76,'Delhi'),
(20,'Vaishali','Female',53,'Nashik'),
(21,'Aditya','Male',88,'Pune'),
(22,'Trisha','Female',61,'Mumbai'),
(23,'Deepak','Male',94,'Delhi'),
(24,'Sonali','Female',72,'Nashik'),
(25,'Abhishek','Male',69,'Mumbai'),
(26,'Kirti','Female',85,'Pune'),
(27,'Nikhil','Male',41,'Delhi'),
(28,'Komal','Female',77,'Mumbai'),
(29,'Akash','Male',79,'Pune'),
(30,'Bhavana','Female',93,'Delhi'),
(31,'Mahesh','Male',64,'Nashik'),
(32,'Juhi','Female',45,'Pune'),
(33,'Rahul','Male',90,'Mumbai'),
(34,'Mitali','Female',74,'Delhi'),
(35,'Ankit','Male',60,'Nashik'),
(36,'Payal','Female',80,'Mumbai'),
(37,'Suresh','Male',87,'Pune'),
(38,'Naina','Female',52,'Delhi'),
(39,'Raj','Male',71,'Mumbai'),
(40,'Isha','Female',83,'Nashik'),
(41,'Om','Male',96,'Pune'),
(42,'Rekha','Female',68,'Mumbai'),
(43,'Tarun','Male',58,'Delhi'),
(44,'Lavanya','Female',75,'Pune'),
(45,'Sagar','Male',63,'Nashik'),
(46,'Geeta','Female',47,'Delhi'),
(47,'Kushal','Male',89,'Mumbai'),
(48,'Monika','Female',86,'Nashik'),
(49,'Arjun','Male',82,'Mumbai'),
(50,'Tanvi','Female',54,'Pune');


SELECT * FROM STUDENTS;





-- 1. Write an SQL query to display Student Name, Marks and Result. 
-- Result should be "Pass" if Marks > 40, otherwise "Fail".
SELECT *,
CASE
WHEN MARKS >= 40 THEN 'PASS'
ELSE 'FAIL'
END AS RESULT
FROM STUDENTS;

-- 2. Display Student Name, Marks and Performance Category using 
-- CASE: Marks < 50 → "Low", Marks between 50 and 75 → "Medium", Marks > 75 → "High".
SELECT * ,
CASE 
WHEN MARKS <= 50 THEN 'LOW'
WHEN MARKS > 50 AND MARKS < 75 THEN 'MEDIUM'
ELSE 'HIGH'
END AS RESULT
FROM STUDENTS;



-- 3. Display Student Name, Marks and Grade using CASE: > 90 → "A", 80–90 → "B", 
-- 60–79 → "C", < 60 → "D".
SELECT NAME, MARKS, 
CASE 
WHEN Marks >= 90 THEN 'A GRADE'
WHEN MARKS >= 80 AND MARKS < 90 THEN 'B GRADE'
WHEN MARKS > 60 AND MARKS < 79 THEN 'C GRADE'
ELSE 'D GRADE'
END AS GRADES
FROM STUDENTS;
-- 4. Write a query to display Name and Gender Category. If Gender = "Male" print "Boy", 
-- otherwise print "Girl".
SELECT NAME, GENDER , 
CASE 
WHEN GENDER = 'MALE' THEN 'BOY'
ELSE 'GIRL'
END AS GENDER
FROM STUDENTS;

-- 5. Display Student Name and Location Category using CASE. If City is Pune, Mumbai or Nashik print "Maharashtra", otherwise print "Other".
SELECT NAME, CITY,
CASE 
WHEN CITY = 'PUNE' OR CITY='MUMBAI' OR CITY='NASHIK' THEN 'MAHARASHTRA'
ELSE 'OTHER'
END AS STATES
FROM STUDENTS;

-- 6. Display Student Name and Remark. If Marks > 95 print "Topper", otherwise print "--".
SELECT NAME, MARKS,
CASE
WHEN MARKS > 95 THEN 'Topper'
ELSE '--'
END AS REMARK
FROM STUDENTS;

-- 7. Display Student Name and Scholarship Eligibility. If Gender = Female and Marks > 85 print "Scholarship Granted", otherwise print "Not Granted".
SELECT NAME, GENDER, MARKS,
CASE
WHEN GENDER = 'Female' AND MARKS > 85 THEN 'Scholarship Granted'
ELSE 'Not Granted'
END AS STATUS
FROM STUDENTS;

-- 8. Display Student Name and Result Category using CASE. Marks < 40 → "Fail", 40–59 → "Second Class", 60–79 → "First Class", ≥ 80 → "Distinction".
SELECT NAME, MARKS,
CASE
WHEN MARKS < 40 THEN 'FAIL'
WHEN MARKS BETWEEN 40 AND 59 THEN 'SECOND CLASS'
WHEN MARKS BETWEEN 60 AND 79 THEN 'FIRST CLASS'
ELSE 'DISTINCTION'
END AS RESULT_CATEGORY
FROM STUDENTS;

-- 9. Display Student Name and Sports Eligibility. If Marks ≥ 70 print "Eligible for Sports Team", otherwise print "Not Eligible".
SELECT NAME, MARKS,
CASE
WHEN MARKS >= 70 THEN 'ELIGIBLE FOR SPORTS TEAM'
ELSE 'NOT ELIGIBLE'
END AS SPORTS_ELIGIBLITY
FROM STUDENTS;

-- 10. Display Student Name and Residence Type. If City = Pune print "Local Student", otherwise print "Non-Local Student".
SELECT NAME, CITY,
CASE
WHEN CITY = 'PUNE' THEN 'LOCAL STUDENT'
ELSE 'NON-LOCAL STUDENT'
END AS RESIDENCE_TYPE
FROM STUDENTS;

-- 12. Display Student Name and Improvement Message. If Marks < 50 print "Needs Improvement", otherwise print "Good".
SELECT NAME,MARKS,
CASE
WHEN MARKS < 50 THEN 'NEED IMPROVEMENT'
ELSE 'GOOD'
END AS IMPROVEMENT_MESSAGE
FROM STUDENTS;

-- 13. Display Student Name and Special Title. If Gender = Female and Marks > 90 print "Girl Achiever", else if Gender = Male and Marks > 90 print "Boy Achiever", 
-- otherwise print "Normal".
SELECT NAME, GENDER,
CASE
WHEN GENDER= 'FEMALE' AND MARKS > 90 THEN 'GIRL ACHIEVER' 
WHEN GENDER= 'MALE' AND MARKS > 90 THEN 'BOY ACHIEVER'
ELSE 'NORMAL'
END AS SPECIAL_TITLE
FROM STUDENTS;

-- 14. Display Student Name and Evaluation Result. If Marks between 60 and 90 print "Average to Good", otherwise print "Extreme Performance".
SELECT NAME, MARKS,
CASE
WHEN MARKS BETWEEN 60 AND 90 THEN 'AVERAGE TO GOOD'
ELSE 'EXTREAME PERFORMANCE'
END AS EVALUATION_RESULT
FROM STUDENTS;

-- 15. Display Student Name and Emoji-Style Result using CASE. Marks ≥ 80 → VERY HAPPY, Marks between 60 and 79 → HAPPY , 
-- Marks between 40 and 59 → MOOD OFF , Marks < 40 → SAD.
SELECT NAME,MARKS,
CASE
WHEN MARKS >= 80 THEN 'VERY HAPPY'
WHEN MARKS BETWEEN 60 AND 79 THEN 'HAPPY'
WHEN MARKS BETWEEN 40 AND 59 THEN 'MOOD OFF'
ELSE 'SAD'
END AS EMOJI_STYLE
FROM STUDENTS;