# Level 6 - insert, update, delete
# Create a company database
create database company_db6;
use company_db6;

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

# Question 46
# Insert a new employee.
INSERT INTO employees
(emp_id, emp_name, age, gender, salary, city, dept_id, manager_id, joining_date)
VALUES
(109, "Malik Umair", 19, "Male", 105000, "Muzaffargarh", 1, 105, '2022-04-05');

# Question 47
# Increase salary of all employees by 10%.
UPDATE employees
SET salary = salary * 1.10;

# Question 48
# Update city of employee Ali to Faisalabad.
UPDATE employees
SET city = 'Faisalabad'
WHERE emp_name = 'Ali';

# Question 49
# Delete employees whose salary < 60000.
delete from employees
where salary < 60000;

# Question 50
# Delete all employes from HR department.
delete from employees
where dept_id = 2;

# Question 51
# Update project budget by adding 50000.
update projects
set budget = budget + 50000;

# Question 52
# Delete projects with budget less than 300000.
delete from projects
where budget < 300000;