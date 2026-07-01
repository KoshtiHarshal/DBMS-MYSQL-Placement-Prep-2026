create database exam;
use exam;

create table result(
	rollno int primary key,
    name varchar(50),
    marks int default 0,
    city varchar(50)
);

insert into result
values
(101, "alice", 78, "surat"),
(102, "bob", 83, "pune"),
(103, "steve", 87, "surat"),
(104, "peter", 94, "delhi"),
(105, "john", 65, "mumbai"),
(106, "jack", 72, "mumbai"),
(107, "tina", 92, "surat"),
(108, "rani", 84, "pune"),
(109, "jay", 76, "delhi"),
(110, "riya", 68, "mumbai");

select name , marks from result 
where marks > (select avg(marks) from result);

select rollno as even_rollno , name from result 
where rollno in (select rollno from result where rollno % 2 = 0);

select max(marks)
from (select * from result where city = "surat") as s_res;
select max(marks) from result where city = "surat";

select (select max(marks) from result) as maximum, name from result;

select * from result;