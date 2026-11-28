create database employee;
use employee;

create table departments (
department_id int ,
department_name varchar(100));

insert into departments values
(101,'Administration'),
(102,'Sales'),
(103,'Marketing'),
(104,'Operations'),
(105,'IT');

select * from departments;

create table location (
location_id int ,
location varchar(30));

insert into location values
(2035,'Mumbai'),
(2036,'Pune'),
(2037,'Kochi'),
(2038,'Hyderabad'),
(2039,'Chennai');

select * from location;

create table employees (
employee_id int ,
employee_name varchar(50) ,
gender enum('m','f') ,
age int ,
hire_date date ,
designation varchar(1000) ,
department_id int ,
location_id int ,
salary decimal(10.2));

insert into employees values
(5001,'Ann','f',26,'2022-06-10','Marketing_Executive',103,2038,30000.00),
(5002,'Joyal','m',29,'2022-04-20','Sales_Manager',102,2037,35000.00),
(5003,'Parvati','f',24,'2026-08-05','Sales_Admin',102,2037,27000.00),
(5004,'Adarsh','m',29,'2023-04-30','Operations_Head',104,2036,35000.00),
(5005,'Anju','f',27,'2025-09-15','FrontOffice_Executive',101,2039,25000.00),
(5006,'Kartik','m',28,'2023-05-10','Software_Tester',105,2035,35000.00),
(5007,'Firoz','m',29,'2026-09-07','Admin_Executive',101,2039,30000.00),
(5008,'Alex','m',30,'2025-10-05','Software_Developer',105,2038,40000.00);

select * from employees;

-- Alter is used to modify the existing structure in a table --

alter table employees
add email varchar(100);

set sql_safe_updates = 0;
update employees
set email = 'ann@gmail.com' where employee_id = 5001;

update employees
set email = 'joyal@gmail.com' where employee_id = 5002;

update employees
set email = 'parvati@gmail.com' where employee_id = 5003;

update employees
set email = 'adarsh@gmail.com' where employee_id = 5004;

update employees
set email = 'anju@gmail.com' where employee_id = 5005;

update employees
set email = 'kartik@gmail.com' where employee_id = 5006;

update employees
set email = 'firoz@gmail.com' where employee_id = 5007;

update employees
set email = 'alex@gmail.com' where employee_id = 5008;

select * from employees;

alter table employees
modify column designation varchar(2000);

alter table employees
drop column age;

alter table employees
rename column hire_date to date_of_joining;

rename table departments to departments_info;
select * from departments_info;

rename table location to locations;
select * from locations;

-- Truncate  deletes the entire row from a table without changing the structure--

truncate table employees;
select * from employees;

/*Drop - Permanently deletes the table/ database or column and all rows inside it*/

drop table employees;
drop database employee;

create database if not exists employee;
use employee;

/*A primary key is a constraint that uniquely identifies 
each record (row) in a database table*/

/*Unique constraint ensures that all values in a column—or a combination of columns are distinct 
across every row in a table*/

create table departments (
department_id int primary key ,
department_name varchar(100) unique);

insert into departments values
(101,'Administration'),
(102,'Sales'),
(103,'Marketing'),
(104,'Operations'),
(105,'IT');

select * from departments;

/*Auto-increment in SQL automatically generates a unique sequential number whenever 
a new record is inserted into a table*/

/*Not Null  is a constraint to prevent empty values in a column*/

create table location (
location_id int auto_increment primary key ,
location varchar(30) not null);

insert into location (location) values
('Mumbai'),
('Pune'),
('Kochi'),
('Hyderabad'),
('Chennai');

select * from location;

/*Check constraint limits the values that can be placed in a column by enforcing 
a specific boolean condition*/

create table employees (
employee_id int primary key ,
employee_name varchar(50) not null ,
gender enum('m','f') ,
age int check(age>=18),
hire_date date default(current_date()) ,
designation varchar(1000) ,
department_id int ,
location_id int ,
salary decimal(10.2));

insert into employees values
(5001,'Ann','f',26,current_date(),'Marketing_Executive',103,2038,30000.00),
(5002,'Joyal','m',29,current_date(),'Sales_Manager',102,2037,35000.00),
(5003,'Parvati','f',24,current_date(),'Sales_Admin',102,2037,27000.00),
(5004,'Adarsh','m',29,current_date(),'Operations_Head',104,2036,35000.00),
(5005,'Anju','f',27,current_date(),'FrontOffice_Executive',101,2039,25000.00),
(5006,'Kartik','m',28,current_date(),'Software_Tester',105,2035,35000.00),
(5007,'Firoz','m',29,current_date(),'Admin_Executive',101,2039,30000.00),
(5008,'Alex','m',30,current_date(),'Software_Developer',105,2038,40000.00);

select * from employees;

/*A foreign key is a column (or group of columns) in one table that links to the 
primary key (or a unique key) of another table*/

alter table employees
add  foreign key(department_id)
references departments(department_id);

alter table employees
add  foreign key(location_id)
references location(location_id);

select * from departments;
select * from location;

set sql_safe_updates=0;
update employees set location_id = 1 where location_id = 2035;
update employees set location_id = 2 where location_id = 2036;
update employees set location_id = 3 where location_id = 2037;
update employees set location_id = 4 where location_id = 2038;
update employees set location_id = 5 where location_id = 2039;

select * from employees;


