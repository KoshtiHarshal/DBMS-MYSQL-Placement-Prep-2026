create database if not exists bank1;

create database if not exists bank1;

create database if not exists bank2;

drop database if exists bank2;

drop database if exists bank2;

use bank1;

create table Acc (
		accno int primary key,
		name varchar(50)
		);
        
show databases;
show tables;

select * from Acc;

insert into Acc
(accno,name)
values
(1000,"karan"),
(1001,"arjun"),
(1002,"ram");

insert into Acc values (1003,"shyam");