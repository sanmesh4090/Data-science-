-- CREATE THE DATABASE --
create database class;
use class;

create table employee(sr_no int primary key,name varchar(20) not null,city varchar(10),salary int,experience int not null);
select * from employee;

insert  into employee values(1,'Aniket','Pune',45000,2),(2,'Raj','Satara',23490,1),(3,'Sam','Nagar',43000,3),(4,'Shubham','Sangli',38000,2),(5,'Deepak','Kolhapur',32000,1);
select * from employee;

select name,experience
from employee;

-- TRUNCATE AND DROP --
truncate employee;

drop table employee;

drop database class;


