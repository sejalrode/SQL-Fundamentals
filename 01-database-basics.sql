-- PPA SQL practice, adapted from Database.txt (Marvellous Infosystems).
-- Run in order 01, 02, 03 on a fresh local practice database only.
-- Scripts modify practice data and are not intended to be rerun unchanged.

-- Use a fresh database; do not run against an existing database with valuable data.
show databases;
create database MarvellousPPA;
use MarvellousPPA;
create table student(rno int, name varchar(255), city varchar(255), marks int);
describe student;
insert into student values(1,'sagar','pune',87);
insert into student values(2,'amit','mumbai',80);
insert into student values(3,'pooja','satara',76);
insert into student values(4,'rahul','pune',96);
insert into student values(5,'riya','nasik',80);
insert into student values(6,'sumit','pune',60);
select * from student;
select name,city from student;
select * from student where city = 'pune';
select * from student where marks > 80;
select * from student where city = 'pune' and marks > 80;
select * from student where city = 'pune' or city = 'mumbai';
select count(name) from student;
select sum(marks) from student;
select max(marks) from student;
select name, marks from student where marks = (select max(marks) from student);
select min(marks) from student;
select avg(marks) from student;
select * from student order by marks;
select * from student order by marks asc;
select * from student order by marks desc;
select * from student order by name;
select * from student order by name desc;
