create database if not exists XYZ_Company;

use XYZ_Company;

create table employee_info (
	id int primary key,
    name varchar(50),
    salary bigint
    );

insert into employee_info
values
(01,"karan",50000),
(02,"arjun",60000),
(03,"ram",45000);

select * from employee_info;