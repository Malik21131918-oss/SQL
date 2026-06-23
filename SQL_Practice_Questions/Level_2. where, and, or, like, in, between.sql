# Level 2 - where, and , like, in, between
# Create a company database
create database company_db1;
use company_db1;

create table departments(
	dept_id int primary key,
    dept_name varchar(50)
);

create table employees(
	emp_id int primary key,
    emp_name varchar(50),
    age int,
    gender varchar(10),
    salary int,
    city varchar(50),
    dept_id int,
    manager_id int,
    joining_date date,
    foreign key (dept_id) references departments(dept_id)
);

create table projects (
	project_id int primary key,
    project_name varchar(50),
    budget int,
    dept_id int,
    foreign key (dept_id) references departments (dept_id)
);

show tables;

# Insert Data
INSERT INTO departments
(dept_id, dept_name)
 VALUES
(1,'IT'),
(2,'HR'),
(3,'Finance'),
(4,'Marketing');

select * from departments;

INSERT INTO employees
(emp_id, emp_name, age, gender, salary, city, dept_id, manager_id, joining_date)
VALUES
(101,'Ali',22,'Male',50000,'Lahore',1,NULL,'2023-01-10'),
(102,'Sara',25,'Female',70000,'Karachi',2,101,'2022-03-12'),
(103,'Ahmed',28,'Male',90000,'Islamabad',1,101,'2021-06-01'),
(104,'Ayesha',24,'Female',60000,'Lahore',3,103,'2023-07-15'),
(105,'Usman',30,'Male',120000,'Karachi',1,103,'2020-11-20'),
(106,'Zara',27,'Female',80000,'Multan',4,105,'2021-09-18'),
(107,'Hamza',26,'Male',75000,'Lahore',2,101,'2022-01-25'),
(108,'Noor',23,'Female',65000,'Islamabad',4,105,'2023-04-05');

select * from employees;

INSERT INTO projects 
(project_id, project_name, budget, dept_id)
VALUES
(1,'AI System',500000,1),
(2,'Hiring Portal',200000,2),
(3,'Tax Analyzer',350000,3),
(4,'Ad Campaign',250000,4);

select * from projects;

# Question 11
# Shows employees from Lahore and salary > 60000.
select * 
from employees 
where city = "Lahore" and salary > 60000;

# Question 12
# Shows employees from krachi or Islamabad.
select * 
from employees 
where city = "Karachi" or city = "Islamabad";

# Question 13
# Shows employees Not from Lahore.
select *
from employees
where city != "Lahore";

# Question 14
# Shows employees whose name starts with "A".
SELECT * 
FROM employees 
WHERE emp_name LIKE 'A%';

# Question 15
# Shows employees whose name ends with 'a'.
SELECT * 
FROM employees 
WHERE emp_name LIKE '%a';

# Question 16
# Show employees whose name contains "ar".
select * 
from employees
where emp_name like '%ar%';

# Question 17
# Show employees with salary Between 60000 and 90000.
select * 
from employees
where salary between 60000 and 90000;

# Question 18
/* Show employees from cities:
	1. Lahore
    2. Karachi
    3. Multan
using in.*/
select *
from employees 
where city in ('Lahore', 'Karachi', 'Multan');

# Question 19
# Show employees whose age is between 24 and 28.
select *
from employees
where age between 24 and 28;

# Question 20
# Show employees where manager id is NULL.
select * 
from employees
where manager_id IS NULL;