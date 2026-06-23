# Practice Question 1
create database xyz;
use xyz;

create table employee_info(
	id int primary key,
    name varchar(50),
    salary int 
);

insert into employee_info
(id, name, salary)
values
(1, "adam", 25000),
(2, "bob", 30000),
(3, "casey", 40000);

select * from employee_info;
show tables;