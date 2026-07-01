create database college2;
use college2;
	
create table dept(
	block int unique,
    dept_id int primary key,
    dept_name varchar(50),
    college_name varchar(50) default "ABC"
    );
    
create table students(
	roll_no int not null,
    name varchar(50),
    age int check (age>=18),
    course varchar(50),
    deparmentId int,
    foreign key (deparmentId) references dept(dept_id),
    college_name varchar(50) default "ABC",
    primary key (roll_no,course)
    );