create database college6;
use college6;

create table student(
	rollno int primary key,
	name varchar(50),
	marks int not null,
	grade varchar(1),
	city varchar(50)
);

insert into student
values
(101, "Ram", 97, "A", "Pune"),
(102, "Arjun", 84, "B", "Bihar"),
(103, "Karan", 89, "B", "Nashik"),
(104, "Shyam", 86, "B", "Surat"),
(105, "Raju", 78, "C", "Ahemdabad"),
(106, "Baburav", 67, "D", "Mumbai");

alter table student change name full_name varchar(50);

alter table student drop column grade;

set sql_safe_updates = 0;
delete from student where marks < 80;

select * from student;