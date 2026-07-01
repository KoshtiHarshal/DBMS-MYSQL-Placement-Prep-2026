create database college5;
use college5;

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

alter table student add column age int not null default 20;

alter table student modify age varchar(2);

alter table student change grade percentage varchar(1);

alter table student drop column age;

select * from student;

alter table student rename to student_details;

truncate table student_details;

select * from student_details;