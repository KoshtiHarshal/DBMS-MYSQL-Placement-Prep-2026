create database exam1;
use exam1;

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

create view marksheet as select rollno, marks from result;

select * from marksheet;

drop view marksheet;