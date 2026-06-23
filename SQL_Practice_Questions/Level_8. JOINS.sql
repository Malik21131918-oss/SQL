# Level 8 - Joins
# Create a company database
create database company_db8;
use company_db8;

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

# Question 59
# Display employee names with their department names by using (Inner join).
SELECT e.emp_name, d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;

# Question 60
# Show allemployes with department names even if department missing (Left join).
SELECT e.emp_name, d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id;

# Question 61
# Show all department with employees (Right join).
SELECT e.emp_name, d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id;


# Question 62
# Simulate full join in MySQL (Full Outer Join).
-- Employees with departments (LEFT JOIN)
SELECT e.emp_name, d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id

UNION

-- Departments with employees (RIGHT JOIN)
SELECT e.emp_name, d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id;

# Question 63
# Display employee names with project names using department relation.
SELECT e.emp_name, p.project_name, d.dept_name
FROM employees e
INNER JOIN departments d
    ON e.dept_id = d.dept_id
INNER JOIN projects p
    ON d.dept_id = p.dept_id;

# Question 64
# Show employees working in IT department.
SELECT e.emp_name, d.dept_name
FROM employees e
INNER JOIN departments d
    ON e.dept_id = d.dept_id
WHERE d.dept_name = 'IT';

# Question 65
# Show departments having no employees.
SELECT d.dept_name
FROM departments d
LEFT JOIN employees e
    ON d.dept_id = e.dept_id
WHERE e.emp_id IS NULL;

# Question 66
# Show employees whose department budget > 300000.
SELECT e.emp_name, d.dept_name, p.project_name, p.budget
FROM employees e
INNER JOIN departments d
    ON e.dept_id = d.dept_id
INNER JOIN projects p
    ON d.dept_id = p.dept_id
WHERE p.budget > 300000;

# Question 67
# Show employee name with manager name by using self join.
SELECT e.emp_name, m.emp_name
FROM employees e
INNER JOIN employees m
    ON e.manager_id = m.emp_id;

# Question 68
# Show employes who have managers.
SELECT emp_name, manager_id
FROM employees
WHERE manager_id IS NOT NULL;

# Question 69
# Show managers only
SELECT DISTINCT m.emp_name
FROM employees e
INNER JOIN employees m
    ON e.manager_id = m.emp_id;
