-- PPA SQL practice, adapted from Database2.txt (Marvellous Infosystems).
-- Run in order 01, 02, 03 on a fresh local practice database only.
-- Scripts modify practice data and are not intended to be rerun unchanged.

show databases;
use MarvellousPPA;
show tables;
describe student;
select * from student;
insert into student values(7,'ayush','nasik',52),(8,'sayali','kolhapur',70);
select * from student where city = 'nasik';
select * from student where city = 'nasik' or city = 'mumbai';
select * from student where city = 'nasik' or city = 'mumbai' order by marks;
select count(rno) from student group by city;
select count(rno),city from student group by city;
select count(rno),city from student group by city having count(rno) >= 2;
update student set marks = 66 where rno = 6;
alter table student add mobile int;
alter table student drop mobile;
delete from student where rno = 4;
create table employee(empid int primary key,name varchar(50) unique,salary int not null,age int check (age >= 18), country varchar(50) default 'India');
describe employee;
insert into employee(empid,name,salary,age) values (1,'Amit K Joshi',11000,21);
insert into employee(empid,name,salary,age,country) values (2,'Sagar M patil',22000,25,'europe');
select * from employee;
drop table employee;
create table studentx(rno int, sname varchar(50));
create table batchx(rno int, bname varchar(50));
insert into studentx values(1,'sagar'),(2,'amit'),(3,'pooja'),(4,'sumit');
select * from studentx;
insert into batchx values(2,'PPA'),(4,'LB'),(5,'Python'),(6,'Angular');
select * from batchx;
select studentx.sname,batchx.bname from studentx inner join batchx on studentx.rno = batchx.rno;
select studentx.sname,batchx.bname from studentx left join batchx on studentx.rno = batchx.rno;
select studentx.sname,batchx.bname from studentx right join batchx on studentx.rno = batchx.rno;
