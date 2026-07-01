create database college1;
use college1;

create table students(
	rollno int primary key,
	name varchar(50),
	marks int not null,
	grade varchar(1),
	city varchar(50)
);

insert into students
values
(101, "Ram", 97, "A", "Pune"),
(102, "Arjun", 84, "B", "Bihar"),
(103, "Karan", 89, "B", "Nashik"),
(104, "Shyam", 86, "B", "Surat"),
(105, "Raju", 78, "C", "Ahemdabad"),
(106, "Baburav", 67, "D", "Mumbai");

select name,marks,grade from students;

select distinct city from students;

select * from students where marks < 80;
select * from students where grade = "B" and city = "Surat";
select * from students where grade = "D" or city = "Surat";
 
select * from students where marks between 60 and 85;
select * from students where city in ("Surat", "Nashik");
select * from students where city not in ("Surat", "Nashik");

select * from students limit 3;
select * from students where marks > 80 limit 3;

select * from students order by name asc;
select * from students order by marks desc limit 3;

select count(rollno) from students;
select max(marks) from students;
select min(marks) from students;
select avg(marks) from students;
select sum(marks) from students;

select city, count(marks) from students group by city;
select grade, count(rollno) from students group by grade order by grade;

select city, count(rollno) from students group by city having max(marks) > 85;

select city
from students
where grade = "B"
group by city
having max(marks) > 80
order by city desc;

select * from students;