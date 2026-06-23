# Create a school database
create database school_db;
use school_db;

create table Students(
	student_id int primary key,
    name varchar(50) not null,
    age int default 18,
    email varchar(100) unique,
    constraint age_check check (age >= 20)
);

insert into Students
(student_id, name, age, email)
values
(1, "Malik Umair", 19, "malik21131918@gmail.com"),
(2, "Malik Mahtab", 20, 'mm1647866@gmail.com'),
(3, "Malik Danish", 20, "danish@gmail.com"),
(4, "Malik Kazim", 22, "kazim@gmail.com"),
(5, "Malik Nazim", 22, "nazim@gmail.com");

insert into Students
(student_id, name, email)
values
(6, "Hamza Shahzad", "Hamzashahzad@gmail.com");

select * from Students;
show tables;