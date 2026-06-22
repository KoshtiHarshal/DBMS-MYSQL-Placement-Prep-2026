create database college;

use college;

create table student (
	ID int primary key,
    name varchar(50),
    age int not null
    );
    
    insert into student values (1, "Harshal" , 21);
    insert into student values (2, "Harcotops" , 21);
    
    select * from student;