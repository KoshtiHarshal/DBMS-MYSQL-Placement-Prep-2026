create database college;
use college;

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
(102, "Arjun", 84, "B", "Pune"),
(103, "Karan", 89, "B", "Surat"),
(104, "Shyam", 86, "B", "Surat"),
(105, "Raju", 78, "C", "Pune"),
(106, "Baburav", 67, "D", "Mumbai");

select city, avg(marks) from student group by city order by city;
select city, avg(marks) from student group by city order by city desc;