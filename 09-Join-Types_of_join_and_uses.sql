create database bank2;
use bank2;

create table accounts(
	acc_no int primary key,
    name varchar(50)
);

insert into accounts
values 
(1001, "Ram"),
(1002, "Shyam"),
(1003, "Raju"),
(1004, "Karan"),
(1005, "Arjun"),
(1006, "Rohan"),
(1007, "Jack");

create table balance(
	acc_no int primary key,
	acc_bal float
);

insert into balance
values
(1001, 30000),
(1002, 83000),
(1003, 63000),
(1005, 45000),
(1006, 37000),
(1008, 32000),
(1010, 39229);

create table employee(
	id int primary key,
    name varchar(50),
    manager_id int 
);

insert into employee (id, name, manager_id)
values
(101, "adam", 102),
(102, "bob", 104),
(103, "casay", null),
(104, "donald", 103);


select * from accounts;
select * from balance;
select * from employee;

select * from accounts inner join balance on accounts.acc_no = balance.acc_no;
select * from accounts as A inner join balance as B on A.acc_no = B.acc_no;

select * from accounts as A left join balance as B on A.acc_no = B.acc_no;
select * from accounts as A right join balance as B on A.acc_no = B.acc_no;

select * from accounts as A left join balance as B on A.acc_no = B.acc_no
union
select * from accounts as A right join balance as B on A.acc_no = B.acc_no;

select * from accounts as A left join balance as B on A.acc_no = B.acc_no where B.acc_no is null;
select * from accounts as A right join balance as B on A.acc_no = B.acc_no where A.acc_no is null;

select * from accounts as A left join balance as B on A.acc_no = B.acc_no where B.acc_no is null
union
select * from accounts as A right join balance as B on A.acc_no = B.acc_no where A.acc_no is null;

select E.name as manager_name, F.name from employee as E join employee as F on E.id = F.manager_id;