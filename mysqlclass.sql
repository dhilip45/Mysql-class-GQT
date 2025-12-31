-- database creation
-- sysntax : create database db_name
-- sysntax : create schema sch_name;

create database 12_gqt_db_1;
create database 12_gqt_db_12;

create schema 12_gqt_2_db_1;

create database gqt_db_1;
create database gqt_db_2;
create database gqt_db_3;
create database 123_gqt_db_123;

create database gqt;

-- viewing the created database
show databases;

-- view the databases using wild cards / patterns matching
-- it is supported by like clause.
-- the diffreent wild cards are:
-- % = zero are any no.of characters
-- _ = one and only one character

show databases like 'gqt%';
show databases like '12%';
show databases like '%gqt%';
show databases like 'gqt_db__';
show databases like 'gqt_db___';

-- selecting the database
-- systax : use db_name;

use gqt_db_1;

-- deleting the databases
-- sysntax : drop database db_name; 

drop database 12_gqt_db_1;
drop database 12_gqt_db_12;
drop schema 12_gqt_2_db_1;

use gqt;

-- creating the database table
/* sysntax:
create table table_name (
col_1 data_type constrains,
col_1 data_type constrains,
.
.
.
.
col_n data_type constrains
additional constraction
*/

create table employee (
id int not null auto_increment primary key,
name varchar(100) not null,
company varchar(100),
salary int,
experience int,
phone bigint  unique,
email varchar(100) default 'tech@company.com');

-- unique : it will be ensure that the column doesnot have duplicate
-- not null : the colmun cant have a null values
-- auto_increment it will be increment the values of the column by 1
-- primary key : its unique identify key

-- viewing all tables inside the specific database table
show tables;

-- viewing the all stucture of the specific database table

describe employee;

create table stud (
id int not null auto_increment primary key,
name varchar(100) not null,
college varchar(100),
 fees int,
class int,
phone bigint  unique,
email varchar(100) default 'college@company.com');
 show tables;
 describe stud;
 use gqt;
 
 -- ading new column to an exiting table
 /*
 sysntax :
 
 alter table table_name
 add column column_name data_type constract
 after|first column_name;
 */
 
 alter table employee
 add column dob date after name;
 
 alter table employee
 add column city varchar(100) after experience,
 add column state varchar(100) after city,
 add column country varchar(100) default 'India' after state,
 add column pincode int after country;
 
 show tables;
 describe employee;
 
 -- renaming the column of the exiting database table
 
 /*
 sysmtax
 
 alter table table_name
 rename column old_col_name to new_col_name;
 */
 
 alter table employee
 rename column id to emp_id,
 rename column name to emp_name,
 rename column dob to emp_dob,
 rename column company to emp_company,
 rename column salary to emp_salary,
 rename column experience to emp_experience,
 rename column city to emp_city,
 rename column state to emp_state,
 rename column country to emp_country,
 rename column pincode to emp_pincode,
 rename column phone to emp_phone,
 rename column email to emp_email;
 
 describe employee;
 
 -- change the name of the table
 /*
 alter table table_name
 rename to new_table_name;
 */

 alter table employee
 rename to employee_dtl;
 
 describe employee_dtl;
 
 
-- change the position of the columns
/*
syntax 
alter table table_name
modify column data_type constrains after|first column_name
*/

alter table employee_dtl
modify column emp_phone bigint unique after emp_experience,
modify column emp_email  varchar(100) default 'test@company' after emp_phone;

describe employee_dtl;

-- change the datatype of the column
/*
syntax 
alter table tanle_name 
modify column column_name data_type constrains after | first column_name
*/
alter table employee_dtl
modify column emp_pincode varchar(100) not null;
describe employee_dtl;

-- change the all varchar size is 200
alter table employee_dtl
modify column emp_name varchar(200),
modify column emp_company varchar(200),
modify column emp_email varchar(200),
modify column emp_city varchar(200),
modify column emp_state varchar(200),
modify column emp_country varchar(200),
modify column emp_pincode varchar(200);

describe employee_dtl;
-- renaming a column from databse table

/*
syntax
alter table table_name
drop column column_name;
*/

alter table employee_dtl
add column test1 int  first;

describe employee_dtl;

alter table employee_dtl
drop column test1;
describe employee_dtl;


-- rename the stud to student_dtl; 
alter table stud
 rename to student_dtl;
 
 describe student_dtl;

/*
 sysmtax
 
 alter table table_name
 rename column old_col_name to new_col_name;
 */
 
 alter table student_dtl
 rename column id to student_id,
 rename column name to student_name,
 rename column college to student_college,
 rename column fees to student_fees,
 rename column class to student_class,
 rename column phone to student_phone_no,
 rename column email to suudent_email;
 
 describe student_dtl;
 
 CREATE TABLE `gqt`.`cricketer` (
  `cricketer_id` INT NOT NULL,
  `cricketer_name` VARCHAR(45) NOT NULL,
  `cricketer_phone` INT NULL,
  `cricketer_age` INT NOT NULL,
  PRIMARY KEY (`cricketer_id`),
  UNIQUE INDEX `cricketer_phone_UNIQUE` (`cricketer_phone` ASC) VISIBLE);
describe cricketer;


describe employee_dtl;
-- inserting the data into the database table
-- Approach 1:
-- synstax : insert into table_name values(val1,val2,...valn);
INSERT INTO employee_dtl VALUES
(1, 'Akshay', '2000-09-12', 'TCS', 15000, 2, 8792828716,
 'akshay@tcs.in', 'mysore', 'karnataka', 'india', 577716);
 
 INSERT INTO employee_dtl VALUES
(4, 'Arun', '2001-07-25', 'TCS', 44000, 3, 9845673212,
 'arun@wipro.in', 'mysore', 'karnataka', 'india', 572123);
 
 update employee_dtl set emp_email = 'Arun@tcs.in'
where emp_id = 4;

INSERT INTO employee_dtl VALUES
(2, 'Anu', '2000-09-22', 'Wipro', 30000, 1, 7686756455,
 'anuz@wipro.in', 'mysore', 'karnataka', 'india', 577723),
(3, 'Asha', '2000-09-21', 'Wipro', 34000, 1, 983475455,
 'asha@wipro.in', 'mysore', 'karnataka', 'india', 575723);


-- Approach 2: 
-- syntax into the table_name(col1_name,colmn2_name....colmnn_name);
INSERT INTO employee_dtl (
  emp_id, emp_name, emp_dob, emp_company, emp_salary, emp_experience,
  emp_phone, emp_email, emp_city, emp_state, emp_country, emp_pincode
) VALUES
(12, 'Tejeswini', '2003-08-06', 'TCS', 30000, 1, 9897676562,
 'tejeswini@tcs.in', 'Orgol', 'AP', 'India', 523201);
 
INSERT INTO employee_dtl (
  emp_id, emp_name, emp_dob, emp_company, emp_salary, emp_experience,
  emp_phone, emp_email, emp_city, emp_state, emp_country, emp_pincode
) VALUES
(13, 'Raji', '2003-09-07', 'Wipro', 70000, 4, 9891755162,
 'raji@wipro.in', 'Bagaluru', 'Karnataka', 'India', 523453);

INSERT INTO employee_dtl (
  emp_experience, emp_phone, emp_email, emp_city, emp_state, emp_country, emp_pincode,
  emp_id, emp_name, emp_dob, emp_company, emp_salary
) VALUES
(1, 9159722773, 'tarun@tcs.in', 'Coorg', 'AP', 'India', 577453,
 14, 'Arun', '2004-09-08', 'TCS', 32000);
 
 select * from employee_dtl;

INSERT INTO employee_dtl (
  emp_pincode, emp_name, emp_experience, emp_phone, emp_email, emp_city,
  emp_state, emp_dob, emp_country, emp_salary, emp_id, emp_company
) VALUES
(676089, 'Nandana', 2, 7867564522, 'nandana@wipro.in', 'Kolicode',
 'Kerala', '2004-09-15', 'India', 150000, 7, 'Wipro'),
(676089, 'Nandhini', 3, 7854664522, 'nandhini@wipro.in', 'Kolicode',
 'Kerala', '2002-10-14', 'India', 640000, 8, 'Wipro'),
(639107, 'Naveen', 2, 9345412809, 'naveen@tcs.in', 'kakinada',
 'AP', '2003-06-10', 'India', 64000, 4, 'TCS'),
 (639101, 'Naveenkumar', 3, 9345445451, 'naveenkumar@tcs.in', 'kakinada',
 'AP', '2003-06-10', 'India', 65000, 5, 'TCS');
 

select * from employee_dtl;

-- update statment
-- syntax : update table_name set value
-- update table_name set value where condition

set sql_safe_updates = false;
update employee_dtl set emp_salary = emp_salary + 1000;
 select * from employee_dtl;

update employee_dtl set emp_salary = emp_salary +2000
where emp_company = 'TCS';
 select * from employee_dtl;

update employee_dtl set emp_name = 'Akshay kumar'
where emp_id = 1;

-- creating a database table form a exiting table
-- sysntax create table table_name as
-- select col1_name1, col2_name.....coln_name
-- from table_name where condition

create table employee_temp as select * from employee_dtl;
create table employee_temp1 as select * from employee_dtl;
create table employee_temp2 as select * from employee_dtl;

select * from employee_temp2;


-- delete statment
-- sysntax delete from table_name -- delete all the data
-- delete from table_name where condition


set sql_safe_updates = false;
delete from employee_temp where emp_id=9;

delete from employee_temp;

-- truncating the table
truncate table employee_temp2;


-- droping the table 
drop table employee_temp1;

-- fetching all the data from a table
select * from employee_dtl;
select * from employee_temp1;
describe employee_dtl;

-- 1)write a query to featch a all deatail for the employee from the employee table

select * from employee_dtl;

-- 2)write a query print the name ,data of birth ,phone no, email of the employee from the employee table?
  select emp_name,emp_dob,emp_phone,emp_email from employee_dtl;

-- 3)write a query to print the deatils of the employee who has the id = 6

select * from employee_dtl where emp_id = 3;

-- 4)write a query to print the detais of the employee who works for TCS

select * from employee_dtl where emp_company = 'TCS';
select * from employee_dtl where emp_company like 'TCS';

-- 5)write a query to print the details employee who is from karnataka
select * from employee_dtl where emp_state = 'karnataka';
select * from employee_dtl where emp_state like 'karnataka';
	
-- 6)write a query to print the details of the employee who has the salary less than 50000 

select * from employee_dtl where emp_salary < '50000';

-- 7)write a query to print the deatails of the employee who born first jan 2001

select * from employee_dtl where emp_dob  >'2001-01-01';

-- 8)write a query to print the deatails of the employee who born first jan before 2001
select * from employee_dtl where emp_dob <'2001-01-01';

-- 9)write a query to print the deatails of the employee whos name contains the letter M
select * from employee_dtl where emp_name like '%M%';

-- 10)write a query to list down all the companys name uniqey

SELECT DISTINCT emp_company
FROM employee_dtl;


-- 11) write a query to print intage of the employee who has the email id received from wipro.in

select * from employee_dtl where emp_email like '%wipro.in';

-- 12)write a query to print the deatails of the employee 
-- whos phone no ends with 2?

select * from employee_dtl where emp_phone like '%2';

-- 13)write a query to find the details of 
-- the employee who works for ameazon and is from AP?

select * from employee_dtl where emp_company like 'TCS' and emp_state like 'Ap';

-- 14)write a query to print details of the employee whos phone no start with 9 or 8?
select * from employee_dtl where emp_phone like '9%' or emp_phone like '%8' ;

-- 15)write a query to print the deatails of 
-- the employee whos name starts with the vowel?

select * from employee_dtl where emp_name like 'a%' or emp_name like 'e%' or
emp_name like 'i%' or emp_name like 'o%' or emp_name like 'u%' ;

-- 16)write a query to print the deatails of 
-- the employee whos names ends with the vowel?

select * from employee_dtl where (emp_name like '%a' or emp_name like '%e' or
emp_name like '%i' or emp_name like '%o' or emp_name like '%u' );

-- 17)write a query to print the deatails of 
-- the employee who's name starts and ends with vowel?

SELECT *
FROM employee_dtl
WHERE 
(
    emp_name LIKE 'a%' OR
    emp_name LIKE 'e%' OR
    emp_name LIKE 'i%' OR
    emp_name LIKE 'o%' OR
    emp_name LIKE 'u%' OR
    emp_name LIKE 'A%' OR
    emp_name LIKE 'E%' OR
    emp_name LIKE 'I%' OR
    emp_name LIKE 'O%' OR
    emp_name LIKE 'U%'
)
AND
(
    emp_name LIKE '%a' OR
    emp_name LIKE '%e' OR
    emp_name LIKE '%i' OR
    emp_name LIKE '%o' OR
    emp_name LIKE '%u' OR
    emp_name LIKE '%A' OR
    emp_name LIKE '%E' OR
    emp_name LIKE '%I' OR
    emp_name LIKE '%O' OR
    emp_name LIKE '%U'
);

-- 18)write a query to print the name of 
-- the company without where the company name does not start with vowel?

select * from employee_dtl where emp_company not like '%a' and emp_company not like '%e' and

emp_company not like '%i' and emp_company not like '%o' and emp_company not like '%u' ;

-- 19)write a query to print the deatails of the employee whos either kerala or karnataka

select * from employee_dtl where emp_state like 'kerala' or emp_state like 'karnataka';

-- 21)write a query to display the details of 
-- the employee who has a salary rangeing "bettween MEANS >=" use 30 to 35000
-- ddl stature dml  
select * from employee_dtl;
select * from employee_dtl where emp_salary >=30000 and  emp_salary <=37000;
select * from employee_dtl where emp_salary between 30000 and 35000;

-- 22)write a query to increase the salary of the employee who have the expreence more than 2 years by 5%

update employee_dtl set emp_salary = emp_salary + (emp_salary * 0.05)
where emp_experience >2; 
select * from employee_dtl;

-- 23)write a query to match the bellow scnario
-- after a one year of analualy wipro and tcs have desided to increace the salary 
-- of the employee by 10% taking in to consideration of the increaced expreance in the current financial year.  
-- select (emp_salary * 0.10) as inceasedsalary from employee_dtl 
-- where emp_experience >2;
-- select * from employee_dtl;
update employee_dtl set emp_experience = emp_experience +1;
update employee_dtl set emp_salary = emp_salary + (emp_salary * 0.1)
where emp_company in ('TCS','Wipro')and emp_experience >2;
	
-- 25)only those to have expreecne for more then 2 years are entired for the apprial
select * from employee_dtl where emp_experience <2;
select * from employee_dtl where emp_experience >2;
-- 26)write a query to diaplay all the unique cities form the emploeee table
 select DISTINCT emp_company from employee_dtl;      

-- 27)write a query to display the name of the employee who were born bitween 2000 and 2002

select * from employee_dtl where emp_dob >='2000-01-01' and  emp_dob <='2002-12-31';

-- 28 write a query to  diaplay the details of the employee who has the hight salary
select
	emp_salary
from employee_dtl
order by emp_salary desc
limit 1 offset 1;

select
 max(emp_salary)
from employee_dtl;

select
 min(emp_salary)
from employee_dtl;

 select * from employee_dtl where emp_id=3;
 select * from employee_dtl;

-- 16/08/2025
-- Aggregate function
-- 5 - diff function 
-- MIN(column) : it will find the lowest value in specified column
-- MAX(column) : it will find the high value in specified column
	-- AVG(column) : it will find the average of all value in specified column
-- SUM(column) : it will find the sum of all value in specified column
-- COUNT(column) : it will find the total number of  value in specified column


-- write a query to find the hight salary of an employee from empoloyee table
select max(emp_salary) as emp_salary
from employee_dtl;
select * from employee_dtl;

-- write a query to find the lowest salary of an employee from empoloyee table
select min(emp_salary) as emp_salary
from employee_dtl;
select * from employee_dtl;

-- write a query to find the average salary of an employee table

select avg(emp_salary) as avg_salary
from employee_dtl;
select * from employee_dtl;

-- write a query to find the count total no of employee in the table employe table

select count(emp_id) as emp_count 
from employee_dtl;

-- sum of the ALL THE salary of employees from emp table

select sum(emp_salary) as emp_salary
from employee_dtl;

-- write a query to find the details of the employee who has the first hight salary

select * from employee_dtl 
where emp_salary = (select max(emp_salary) from employee_dtl);


-- write a query to find the details of the employee how has the first lowest salary
select * from employee_dtl
where emp_salary = (select min(emp_salary) from employee_dtl);
-- write a query to find the details of the employee who has the second hightest salary
select * from employee_dtl
where emp_salary = (select max(emp_salary) from employee_dtl
where emp_salary < (select max(emp_salary) from employee_dtl));
-- write a query to find the details of the employee who has the second lowest salary
select * from employee_dtl
where emp_salary = (select min(emp_salary) from employee_dtl
where emp_salary > (select min(emp_salary) from employee_dtl));
-- write a query to find the details of the employee who has the third lowest salary

select * from employee_dtl
where emp_salary = (select min(emp_salary) from employee_dtl
where emp_salary > (select min(emp_salary) from employee_dtl
where emp_salary > (select min(emp_salary) from employee_dtl)));

-- write a query to find the details of the employee who has the third hightest salary
select * from employee_dtl
where emp_salary = (select max(emp_salary) from employee_dtl
where emp_salary < (select max(emp_salary) from employee_dtl
where emp_salary < (select max(emp_salary) from employee_dtl)));
-- write a query to find the details of the employee who has a salry more than the avg salary
-- of all the employees

select * from employee_dtl
where emp_salary > (select avg(emp_salary) from employee_dtl);
 
 -- ddl, dql, set sql_safe_update purpose, alter query are each 25 times
 
-- ORDER by clasuse 
-- it is used to sort the data based on a specific column either insert
-- ascending  or descending order
-- to indicate ascending order we make use of asc keyword
-- to indicate descending order we make use of desc keyword
-- if  we don't sepcify the ascending or descending order it will by default
-- consider ascending order


-- write a query to print the employee details where employee with hightest salary is
select * from employee_dtl
order by emp_salary asc;

select * from employee_dtl
order by emp_salary desc;

-- write a query to print the employee details in ascending order of their names

select * from employee_dtl
order by emp_name;

 -- write  query to count the total no of employee in each company

 select emp_city, count(emp_id)
 from employee_dtl
 group by emp_city;
 
 -- write a query to count the total no of employee  in each city
  select emp_city, count(emp_id)
 from employee_dtl
 group by emp_city;

 -- write a query to count the total no of employee in each state

  select emp_state, count(emp_id)
 from employee_dtl
 group by emp_state;
 -- write a query to totall sum of given to the employee each company
 select emp_company, sum(emp_salary) as sum_salary
 from employee_dtl
 group by emp_company;

 -- write a query to find the average of the salary from each company
 select emp_company, avg(emp_salary) as avg_salary
 from employee_dtl
 group by emp_company;
-- write a query to find the total no of employees in each company where the company is not starting from  "T"
select emp_company,count(emp_id)as emp_count
from employee_dtl
group by emp_company
having emp_company not like 't%';

select emp_company,count(emp_id)as emp_count
from employee_dtl
where emp_company not like 't%';


-- write a query to find the total no of employees in each company where the company is tcs or wipro 
select emp_company,count(emp_id) as emp_count
from employee_dtl
where emp_company not in('tcs','wipro')
group by emp_company;

-- write a query to display the name of the company which has more than to employee
 select emp_company,count(emp_id) as emp_count
from employee_dtl
group by emp_company
having emp_count>2;
 
 
 -- group by clause
 -- it a clause which helps to combine the column data into groups and apply
 -- the aggregate function on then to find an appropriate results
 -- consition by groupby clause;
 -- 1) we cannot use any other columns other then the column used in the query
 -- 2) we cannot use where clause after group by
 -- 3) we can make use of having clause after group by which applies condition
 -- only on such column which are primited by group by
 -- 4) we cannot use having clause without group by
 
 -- waq to display the details of the employee who hsd the highest
select * from employee_dtl
order by emp_salary desc
limit 1;

 -- waq to display the details of the employee who had  the first lowest salary
select * from employee_dtl
order by emp_salary asc
limit 1;

 -- waq to display the details of the employee who has  the second highest salary
select * from employee_dtl
order by emp_salary desc
limit 1
offset 1;
-- write a query to find the details of the employee who has the second lowest salary
select * from employee_dtl
order by emp_salary desc
limit 1
offset 2;


-- write a query to find the details of the employee who has the third lowest salary

select * from employee_dtl
order by emp_salary desc
limit 2
offset 3;

-- view---virtual table

-- A view is like virtual table which is similar to the original table
-- Any changes that it done on the view will direct reflection
-- on the tables as well and voice versa

create view view_1
as select emp_id,emp_name
from employee_dtl;

select * from view_1;

create view view_2
as select emp_id,emp_name, emp_company,emp_salary
from employee_dtl where emp_salary > 35000;
select * from view_2;


update view_2 set emp_salary=emp_salary+2000;
update employee_dtl set emp_salary=emp_salary-2000;

select * from view_2;
select * from employee_dtl;

-- 17-08-2025
-- deleting the view
drop view view_1;

-- Function in MySQL 
-- WAQ to print the ASCII value of the specified char
select ascii('A');
select ascii('a');

-- WAQ to print the char of the specified ascii values
select cast(char(65) as char);

-- WAQ to concst one string to anothrt string
select concat(emp_company,'-company') from employee_dtl;

-- WAQ to conver the given string to uppercase
select upper('ragu');
select upper(emp_name) from employee_dtl;

-- WAQ to conver the given string tolowercase
select lower('RAGU');
select lower(emp_name) from employee_dtl;

-- WAQ to remove all the white spacec in the begining and end the string
select trim('             goog morning           ');

-- WAQ to remove all the white spacec in the begining the string
select ltrim('             goog morning           ');

-- WAQ to remove all the white spacec in the Ending the string
select rtrim('             goog morning           ');

-- WAQ to reverse the given string
select reverse('RAMANA');
select reverse(emp_name) from employee_dtl;

-- WAQ to  replace a sub-string or a character in the given string
select replace('hello good morning','o','@');
select replace('hello hai good','hai','good');

-- waq to print the specified number of charcter fromm the begining of the
select left('hello hai',3);

-- waq to print the substring from the given srting

select substring('hello morning',5);
select substring('hello good moring',6,12);  

-- waq to print the given string for the specified number of times
select replicate('hello word',5);

-- waq to print the sin value of the given data
select sin(90);

-- waq to print the cos value of the given data
select cos(90);

-- waq to print the tan value of the given data
select tan(90);

-- waq to print the cot value of the given data
select cot(90);

-- waq to print the asin value of the given data
select asin(90);

-- waq to print the acos value of the given data
select acos(90);

-- waq to print the atan value of the given data
select atan(90);
-- waq to print the log value of the given data
select log(1);

-- waq to print the log10 value of the given data
select log10(1);

-- waq to print the square root of the given data
select sqrt(200);

-- waq to print the square root of the given data
select power(200,100);

-- waq to print convert the degree to radius
select radians(90);

-- waq to print convert the radius to radius
select degrees(90);

-- waq to round of the given floating point to specified numbers of the data
select round(degrees(1.23456),5);
select round(123.456,3);

-- waq to find the current date and time

select now();
select current_timeStamp();

-- waq to find the current date
select current_date();


-- waq to find the current time

select current_time();

-- waq to find the date from the timestamp
select data(now());
select date(current_timestamp());

-- waq to find the day from the given date
select day('2021-01-24');
select day(now());
select day(current_timestamp());
select day(curdate());
select dayname(emp_dob) as birth_day from employee_dtl;

-- waq to find the month from the given date

select month('2021-01-24');
select month(now());
select month(current_timestamp());
select month(curdate());
select month(emp_dob) as birth_day from employee_dtl;

select monthname(current_timestamp());
select monthname(curdate());
select monthname(emp_dob) as birth_day from employee_dtl;

-- waq to find the date which is 10 days from current date

select current_date() + interval 10 day;

-- waq to find the date with is 3 month from current date

SELECT CURRENT_DATE + INTERVAL 3 MONTH;

-- waq to find the date with is 16 year from current date

select current_date() + interval 16 year;

-- waq to find the name of the day which is 66 days from current date
SELECT DAYNAME(CURRENT_DATE + INTERVAL 66 DAY);


-- waq to find the hour from the current time

select hour('11:22:22');
select hour(now());
select hour(current_timeststamp()); 
select hour(curtime());

-- waq to find the minitues from the currernt time

select minitue('11:22:22');
select minitue(now());
select minitue(current_timeststamp()); 
select minitue(curtime());


-- waq to find the second from the current time
select second('11:22:22');
select second(now());
select second(current_timeststamp()); 
select second(curtime());

-- waq to find the time which is 33 minutes from the current time

Select current_time() + interval 33 minute;

-- waq to find the time which is 13  hours from current time

Select current_time() + interval 13 hour;

-- waq to find the time which is 33  minitues from current time

Select current_time() + interval 33 second;

-- waq to find the time which is 390 minutes from current time

Select current_time() + interval 390 hour;


-- Stored Procedeure
-- Create a proc to view all the details of employee


-- waq to create a proc which will take the 
-- employee id as the parameter and display all the details of the employee

-- combinig column
-- 23-08-25
-- JOINS
-- these are the facility procided to by sql to 
-- merge the contents of the two more tables
-- 5 importetn join
-- 1) Inner join
-- 2) left join
-- 3) Right join
-- 4) Cross join
-- 5) Self join
create database Ecommerse;
use Ecommerse;
CREATE TABLE `Ecommerse`.`products` (
  `p_id` INT NULL,
  `p_name` VARCHAR(45) NOT NULL
  select * from Ecommerse.products;
select * from producst;
INSERT INTO `ecommerse`.`orders` (`o_id`, `ord_date`, `p_id`, `agent_id`, `dele-loc`) VALUES ('1', '2025-07-11', '1', 'Ag-1', 'Mumbai');
INSERT INTO `ecommerse`.`orders` (`o_id`, `ord_date`, `p_id`, `agent_id`, `dele-loc`) VALUES ('2', '2025-07-12', '2', 'Ag-1', 'Mumbai');
INSERT INTO `ecommerse`.`orders` (`o_id`, `ord_date`, `p_id`, `agent_id`, `dele-loc`) VALUES ('3', '2025-07-13', '3', 'Ag-1', 'Mumbai');
INSERT INTO `ecommerse`.`orders` (`o_id`, `ord_date`, `p_id`, `agent_id`, `dele-loc`) VALUES ('4', '2025-07-13', '1', 'Ag-2', 'beng');
INSERT INTO `ecommerse`.`orders` (`o_id`, `ord_date`, `p_id`, `agent_id`, `dele-loc`) VALUES ('5', '2025-07-14', '4', 'Ag-3', 'beng');
INSERT INTO `ecommerse`.`orders` (`o_id`, `ord_date`, `p_id`, `agent_id`, `dele-loc`) VALUES ('6', '2025-07-15', '5', 'Ag-3', 'beng');
INSERT INTO `ecommerse`.`orders` (`o_id`, `ord_date`, `p_id`, `agent_id`, `dele-loc`) VALUES ('7', '2025-07-16', '6', 'Ag-4', 'mysore');
INSERT INTO `ecommerse`.`orders` (`o_id`, `ord_date`, `p_id`, `agent_id`, `dele-loc`) VALUES ('8', '2025-07-16', '8', 'Ag-4', 'mysore');
INSERT INTO `ecommerse`.`orders` (`o_id`, `ord_date`, `p_id`, `agent_id`, `dele-loc`) VALUES ('9', '2025-07-17', '7', 'Ag-5', 'mangalore');
INSERT INTO `ecommerse`.`orders` (`o_id`, `ord_date`, `p_id`, `agent_id`, `dele-loc`) VALUES ('10', '2025-07-18', '11', 'Ag-6', 'mangalore');
INSERT INTO `ecommerse`.`orders` (`o_id`, `ord_date`, `p_id`, `agent_id`, `dele-loc`) VALUES ('11', '2025-08-07', '3', 'Ag-6', 'mysore');
INSERT INTO `ecommerse`.`orders` (`o_id`, `ord_date`, `p_id`, `agent_id`, `dele-loc`) VALUES ('12', '2025-07-08', '2', 'Ag-6', 'hydrabad');
INSERT INTO `ecommerse`.`orders` (`o_id`, `ord_date`, `p_id`, `agent_id`, `dele-loc`) VALUES ('13', '2025-07-09', '17', 'Ag-1', 'hydrabad');
INSERT INTO `ecommerse`.`orders` (`o_id`, `ord_date`, `p_id`, `agent_id`, `dele-loc`) VALUES ('14', '2025-07-10', '18', 'Ag-3', 'mysore');
INSERT INTO `ecommerse`.`orders` (`o_id`, `ord_date`, `p_id`, `agent_id`, `dele-loc`) VALUES ('15', '2025-07-17', '19', 'Ag-2', 'mumbai');


select * from orders;
select * from producst;
select producst.pid,P_name,cost,
		orders.ord_date,orders.dele-loc
        from producst
        inner join orders
        on producst.pid=orders.p_id;
        
select producst.pid,producst.P_name,producst.cost,orders.oid,orders.ord_date,orders.del-loc
from products
left join producst
on producst.pid = ord;
-- Wtrire a query to print the name of the products that work ordered
use gqt;
 select
 producst.pid,
 producst.P_name
 from products
 left join orders
 on products.pid = orders.pid
  where orders.oid is null;

-- Wtrire a query to display the total number of time the producst was ordered?
select 
producst.P_name, 
count(orders.oid) as order_count
from products
left join orders
on producst.pid = orders.pid
group by products.P_name;

-- Wtrire a query to find the products that are orderesd more than ones 
select producst.P_name, count(orders.oid) as order_count
from products
left join orders
on producst.pid = orders.pid
group by products.P_name;
having order_count>1;
-- Wrirte a query to display total no of orders places on each day
-- waq to display the products name and products cost of surch product which was order recent day
select producst.P_name, count(orders.oid) as order_count
from products
left join orders
on producst.pid = orders.pid
group by products.P_name;


alter table orders
modify column agent_id varchar(100) not null;
select * from orders;

-- Foregin key
-- forgin key is consident ussed to for precin search which ,
-- can destried the reference the mulitiple tables .

-- frogin key happend to the column in a table that is related to a primary key --
-- column in another table.

-- if a table contains foregin key then the table in called as child table and
-- the table whos primary key will refe by the foregin  key is colled as main table or parent table

delete from product where pid = 12;

-- deleting the constraint 
alter table orders
drop constraint fk_1;

-- adding the constraint 
alter table orders
add constraint fk_2 foregin key(pid) reference product(pid);

CREATE TABLE product20 (
  id int not null auto_increment primary key,
  `p_name` VARCHAR(45) not null,
  const int,
  company varchar(100) not null);

CREATE TABLE order20 (
  id int not null auto_increment primary key,
  order_d date,
  pid int not null,
  del_loc varchar(100),
  PRIMARY KEY ('old'),
  constraint fk_1 foregin key(pid) reference product(pid));
  
CREATE TABLE product21 (
  id int not null auto_increment primary key,
  `p_name` VARCHAR(45) not null,
  const int,
  company varchar(100) not null);

CREATE TABLE order21 (
  id int not null auto_increment primary key,
  order_d date,
  pid int not null,
  del_loc varchar(100),
  constraint fk_1 foregin key(pid) reference product(pid));
  
describe orders;

insert into orders 
values 
(1,'2025-07-11',1,'AG-1','Mumbai');
insert into orders 
values 
(2,'2025-07-11',12,'AG-2','Mumbai');

delete from product where pid=12;

-- INDEX 
-- an index in mysql is used to retrive the data at a faster speed.
-- indexes will not be visible but it will get executed automatically and speed up the query retrival process

create index ind_1
on
employee_dtl(emp_id,emp_name,emp_dob,emp_company,emp_salary);

select emp_id,emp_name,emp_dob,emp_company,emp_salary
from employee_dtl;

alter table employee_dtl
drop index ind_1;

-- Window function 
-- the various components in the win are
-- Over function - mandatary function
-- partician by - optional
-- it is used to split THE data into groups
-- order by -optional used to defined the order within the group
-- rows retrive -- optionl it is used defined the range of rows for the given function
-- common are function are used window function
-- 1) row_number- it provides a unique number for every row with in the partiation
-- 2) rank function -- it defines are rank for the each every row with gaps
-- 3) denes rank -- without gaps 

create table student(
id int not null primary key auto_increment,
name varchar(100),
class varchar(100),
score int);

describe student;
INSERT INTO `ecommerse`.`student` (`id`, `name`, `class`, `score`) VALUES ('1', 'abc', 'X', '99');
INSERT INTO `ecommerse`.`student` (`id`, `name`, `class`, `score`) VALUES ('2', 'cba', 'X', '98');
INSERT INTO `ecommerse`.`student` (`id`, `name`, `class`, `score`) VALUES ('3', 'ddd', 'IX', '78');
INSERT INTO `ecommerse`.`student` (`id`, `name`, `class`, `score`) VALUES ('4', 'eee', 'XI', '87');
INSERT INTO `ecommerse`.`student` (`id`, `name`, `class`, `score`) VALUES ('5', 'fff', 'XII', '99');
INSERT INTO `ecommerse`.`student` (`id`, `name`, `class`, `score`) VALUES ('6', 'ggg', 'XII', '99');
INSERT INTO `ecommerse`.`student` (`id`, `name`, `class`, `score`) VALUES ('7', 'hh', 'VIII', '67');
INSERT INTO `ecommerse`.`student` (`id`, `name`, `class`, `score`) VALUES ('8', 'jj', 'XI', '87');
INSERT INTO `ecommerse`.`student` (`id`, `name`, `class`, `score`) VALUES ('9', 'kk', 'XII', '87');
INSERT INTO `ecommerse`.`student` (`id`, `name`, `class`, `score`) VALUES ('10', 'll', 'X', '90');
INSERT INTO `ecommerse`.`student` (`id`, `name`, `class`, `score`) VALUES ('11', 'mm', 'X', '67');

select * from student;
-- row number score
select row_number() over (order by score desc) as row_num,name,score from student;

-- rank without gaps
select name,score,dense_rank()over(order by score desc) as stu_rank from student;


-- rank without gaps for each class

select name,score,class,dense_rank()over(partition by class order by score desc) as stu_rank;

-- user defined function
use gqt;
select * from employee_dtl;
select calculate_age('2000-09-12');

-- trigger in mysql
-- trigger are defined as respond that is  gererated  when as even accures.alter
-- trigger is automatically get call.
-- at trigger is like a stored procedure which gets automatically invoke whenever specific even accure.
-- Triggr are usally implemented on the DML statment like insert, update , and delete.

-- trigger are classified in 2 types

-- row level 
-- this are the trigger executed when each row is either inserted updated or deleted.
-- row level are support ,mysql

-- statment level trigger
-- this are the triggers that gets executed on a transactional level where there is no limit on modification rows.
-- mysql does not support statment level triggers

-- different types triggers in mysql (row level trigger catageration)
-- before inert trigger this trigger is executed before the row is insetes to the table
-- after insert trigger this trigger is executed after insert statment executed
-- before update -- trigger is executed before update 
-- after update--- trigger is executed
-- before delete
-- before 
select * from student;


-- create before insert trigger

delimiter //
create trigger bfr_insert before insert on student for each row
begin 
if new.score(35 thenset new.score=35;
end if;
end //
delimiter ;

-- Create student table
CREATE TABLE studentdata (
    name VARCHAR(50),
    class VARCHAR(10),
    score INT
);

-- Insert 5 sample values
INSERT INTO studentdata (name, class, score) VALUES
('Arun', 'CSE', 95),
('Bala', 'ECE', 88),
('Chitra', 'IT', 92),
('Deepak', 'MECH', 85),
('Esha', 'CIVIL', 90);

select * from studentdata;
insert into studentdata (name,class,score) values('ram','ece',15);

-- after insert trigger
delimiter //
create trigger sfr_age after insert on studentdata for each row
begin 
if new.score > 90 then
insert into rankholders values(new.id,new.name,new.class,new.score);
end if;
delimiter ;
select * from studentdata;

insert into student(name,class,score) values('ramesh','12th class',96);

-- table
-- a group of one are more sql statement or operation that has exexuted as a single unit flow transactions
-- transaction ensure as set properties are maintain and data intagertity is presree
-- in case of transcation either all statment executed or no satment its executed.
-- In different tracncatiion are

-- Start transcation -- to iniciate the transaction
-- comment - to refelect all the changes
-- rooll back- undo the changes from the start
-- save point-- marking the point with in the transaction
-- relese savepoint -- To disable the savepoint
-- 
create table stu1(id int not null primary key auto_increment,
name varchar(200),
score int);

insert into stu1 values(1,'A',97);
insert into stu1 values(2,'b',90);
insert into stu1 values(3,'c',87);
INSERT INTO `gqt`.`stu1` (`id`, `name`, `score`) VALUES ('4', 'd', '80');


select * from stu1;

start transaction;
set autocommit = false;

insert into studentdata values(4,'D',56);
insert into studentdata values(5,'E',66);
savepoint sp1;
insert into studentdata values(6,'E',89);
insert into studentdata values(7,'f',76);
select * from studentdata;
rollback to sp1;
savepoint sp2;
truncate table studentdata;
select * from studentdata;
release savepoint sp1;
rollback to sp2;

-- Completed