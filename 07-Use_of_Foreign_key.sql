create database college4;
use college4;

create table dept(
	id int primary key,
    subject varchar(50)
);

insert into dept
values
(101, "Maths"),
(102, "English");

create table teacher(
	id int primary key,
    name varchar(50),
    dept_id int, 
    foreign key (dept_id) references dept(id)
    on update cascade
    on delete cascade
);

insert into teacher
values
(101, "Adam" , 101),
(102, "Jack" , 102);

update dept set id = 104 where id = 102;

select * from dept;
select * from teacher;