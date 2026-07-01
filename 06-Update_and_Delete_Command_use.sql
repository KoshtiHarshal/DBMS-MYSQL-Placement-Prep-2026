create database college3;
use college3;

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

set sql_safe_updates = 0;

update student set grade = "O" where grade = "A";
update student set marks = 72 where rollno = 106; 
update student set marks = 75 where rollno = 104;
update student set grade = "C" where marks between 70 and 80; 
update student set marks = marks + 1;

delete from student where marks < 75;
delete from student;

select * from student;