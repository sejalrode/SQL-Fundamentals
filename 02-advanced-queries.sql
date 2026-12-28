Microsoft Windows [Version 10.0.19045.5737]
(c) Microsoft Corporation. All rights reserved.

C:\WINDOWS\system32>cd c:\xampp\mysql\bin

c:\xampp\mysql\bin>mysql.exe -u root
Welcome to the MariaDB monitor.  Commands end with ; or \g.
Your MariaDB connection id is 10
Server version: 10.4.32-MariaDB mariadb.org binary distribution

Copyright (c) 2000, 2018, Oracle, MariaDB Corporation Ab and others.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

MariaDB [(none)]> show databases;
+--------------------+
| Database           |
+--------------------+
| information_schema |
| marvellous         |
| marvellousppa      |
| mysql              |
| performance_schema |
| phpmyadmin         |
| test               |
+--------------------+
7 rows in set (0.001 sec)

MariaDB [(none)]> use MarvellousPPA;
Database changed
MariaDB [MarvellousPPA]> show tables;
+-------------------------+
| Tables_in_marvellousppa |
+-------------------------+
| student                 |
+-------------------------+
1 row in set (0.001 sec)

MariaDB [MarvellousPPA]> describe student;
+-------+--------------+------+-----+---------+-------+
| Field | Type         | Null | Key | Default | Extra |
+-------+--------------+------+-----+---------+-------+
| rno   | int(11)      | YES  |     | NULL    |       |
| name  | varchar(255) | YES  |     | NULL    |       |
| city  | varchar(255) | YES  |     | NULL    |       |
| marks | int(11)      | YES  |     | NULL    |       |
+-------+--------------+------+-----+---------+-------+
4 rows in set (0.016 sec)

MariaDB [MarvellousPPA]> select * from student;
+------+-------+--------+-------+
| rno  | name  | city   | marks |
+------+-------+--------+-------+
|    1 | sagar | pune   |    87 |
|    2 | amit  | mumbai |    80 |
|    3 | pooja | satara |    76 |
|    4 | rahul | pune   |    96 |
|    5 | riya  | nasik  |    80 |
|    6 | sumit | pune   |    60 |
+------+-------+--------+-------+
6 rows in set (0.000 sec)

MariaDB [MarvellousPPA]> insert into student values(7,'ayush','nasik',52),(8,'sayali','kolhapur',70);
Query OK, 2 rows affected (0.003 sec)
Records: 2  Duplicates: 0  Warnings: 0

MariaDB [MarvellousPPA]> select * from student;
+------+--------+----------+-------+
| rno  | name   | city     | marks |
+------+--------+----------+-------+
|    1 | sagar  | pune     |    87 |
|    2 | amit   | mumbai   |    80 |
|    3 | pooja  | satara   |    76 |
|    4 | rahul  | pune     |    96 |
|    5 | riya   | nasik    |    80 |
|    6 | sumit  | pune     |    60 |
|    7 | ayush  | nasik    |    52 |
|    8 | sayali | kolhapur |    70 |
+------+--------+----------+-------+
8 rows in set (0.000 sec)

MariaDB [MarvellousPPA]> select * from student where city = 'nasik';
+------+-------+-------+-------+
| rno  | name  | city  | marks |
+------+-------+-------+-------+
|    5 | riya  | nasik |    80 |
|    7 | ayush | nasik |    52 |
+------+-------+-------+-------+
2 rows in set (0.000 sec)

MariaDB [MarvellousPPA]> select * from student where city = 'nasik' or city = 'mumbai';
+------+-------+--------+-------+
| rno  | name  | city   | marks |
+------+-------+--------+-------+
|    2 | amit  | mumbai |    80 |
|    5 | riya  | nasik  |    80 |
|    7 | ayush | nasik  |    52 |
+------+-------+--------+-------+
3 rows in set (0.000 sec)

MariaDB [MarvellousPPA]> select * from student where city = 'nasik' or city = 'mumbai' order by marks;
+------+-------+--------+-------+
| rno  | name  | city   | marks |
+------+-------+--------+-------+
|    7 | ayush | nasik  |    52 |
|    2 | amit  | mumbai |    80 |
|    5 | riya  | nasik  |    80 |
+------+-------+--------+-------+
3 rows in set (0.001 sec)

MariaDB [MarvellousPPA]> select count(rno) from student group by city;
+------------+
| count(rno) |
+------------+
|          1 |
|          1 |
|          2 |
|          3 |
|          1 |
+------------+
5 rows in set (0.001 sec)

MariaDB [MarvellousPPA]> select count(rno),city from student group by city;
+------------+----------+
| count(rno) | city     |
+------------+----------+
|          1 | kolhapur |
|          1 | mumbai   |
|          2 | nasik    |
|          3 | pune     |
|          1 | satara   |
+------------+----------+
5 rows in set (0.000 sec)

MariaDB [MarvellousPPA]> select * from student;
+------+--------+----------+-------+
| rno  | name   | city     | marks |
+------+--------+----------+-------+
|    1 | sagar  | pune     |    87 |
|    2 | amit   | mumbai   |    80 |
|    3 | pooja  | satara   |    76 |
|    4 | rahul  | pune     |    96 |
|    5 | riya   | nasik    |    80 |
|    6 | sumit  | pune     |    60 |
|    7 | ayush  | nasik    |    52 |
|    8 | sayali | kolhapur |    70 |
+------+--------+----------+-------+
8 rows in set (0.000 sec)

MariaDB [MarvellousPPA]> select count(rno),city from student group by city having count(rno) >= 2;
+------------+-------+
| count(rno) | city  |
+------------+-------+
|          2 | nasik |
|          3 | pune  |
+------------+-------+
2 rows in set (0.001 sec)

MariaDB [MarvellousPPA]> select * from student;
+------+--------+----------+-------+
| rno  | name   | city     | marks |
+------+--------+----------+-------+
|    1 | sagar  | pune     |    87 |
|    2 | amit   | mumbai   |    80 |
|    3 | pooja  | satara   |    76 |
|    4 | rahul  | pune     |    96 |
|    5 | riya   | nasik    |    80 |
|    6 | sumit  | pune     |    60 |
|    7 | ayush  | nasik    |    52 |
|    8 | sayali | kolhapur |    70 |
+------+--------+----------+-------+
8 rows in set (0.001 sec)

MariaDB [MarvellousPPA]> update student set marks = 66 where rno = 6;
Query OK, 1 row affected (0.003 sec)
Rows matched: 1  Changed: 1  Warnings: 0

MariaDB [MarvellousPPA]> select * from student;
+------+--------+----------+-------+
| rno  | name   | city     | marks |
+------+--------+----------+-------+
|    1 | sagar  | pune     |    87 |
|    2 | amit   | mumbai   |    80 |
|    3 | pooja  | satara   |    76 |
|    4 | rahul  | pune     |    96 |
|    5 | riya   | nasik    |    80 |
|    6 | sumit  | pune     |    66 |
|    7 | ayush  | nasik    |    52 |
|    8 | sayali | kolhapur |    70 |
+------+--------+----------+-------+
8 rows in set (0.000 sec)

MariaDB [MarvellousPPA]> alter table student add mobile int;
Query OK, 0 rows affected (0.009 sec)
Records: 0  Duplicates: 0  Warnings: 0

MariaDB [MarvellousPPA]> describe student;
+--------+--------------+------+-----+---------+-------+
| Field  | Type         | Null | Key | Default | Extra |
+--------+--------------+------+-----+---------+-------+
| rno    | int(11)      | YES  |     | NULL    |       |
| name   | varchar(255) | YES  |     | NULL    |       |
| city   | varchar(255) | YES  |     | NULL    |       |
| marks  | int(11)      | YES  |     | NULL    |       |
| mobile | int(11)      | YES  |     | NULL    |       |
+--------+--------------+------+-----+---------+-------+
5 rows in set (0.020 sec)

MariaDB [MarvellousPPA]> select * from student;
+------+--------+----------+-------+--------+
| rno  | name   | city     | marks | mobile |
+------+--------+----------+-------+--------+
|    1 | sagar  | pune     |    87 |   NULL |
|    2 | amit   | mumbai   |    80 |   NULL |
|    3 | pooja  | satara   |    76 |   NULL |
|    4 | rahul  | pune     |    96 |   NULL |
|    5 | riya   | nasik    |    80 |   NULL |
|    6 | sumit  | pune     |    66 |   NULL |
|    7 | ayush  | nasik    |    52 |   NULL |
|    8 | sayali | kolhapur |    70 |   NULL |
+------+--------+----------+-------+--------+
8 rows in set (0.000 sec)

MariaDB [MarvellousPPA]> alter table student drop mobile;
Query OK, 0 rows affected (0.009 sec)
Records: 0  Duplicates: 0  Warnings: 0

MariaDB [MarvellousPPA]> describe student;
+-------+--------------+------+-----+---------+-------+
| Field | Type         | Null | Key | Default | Extra |
+-------+--------------+------+-----+---------+-------+
| rno   | int(11)      | YES  |     | NULL    |       |
| name  | varchar(255) | YES  |     | NULL    |       |
| city  | varchar(255) | YES  |     | NULL    |       |
| marks | int(11)      | YES  |     | NULL    |       |
+-------+--------------+------+-----+---------+-------+
4 rows in set (0.017 sec)

MariaDB [MarvellousPPA]> select * from student;
+------+--------+----------+-------+
| rno  | name   | city     | marks |
+------+--------+----------+-------+
|    1 | sagar  | pune     |    87 |
|    2 | amit   | mumbai   |    80 |
|    3 | pooja  | satara   |    76 |
|    4 | rahul  | pune     |    96 |
|    5 | riya   | nasik    |    80 |
|    6 | sumit  | pune     |    66 |
|    7 | ayush  | nasik    |    52 |
|    8 | sayali | kolhapur |    70 |
+------+--------+----------+-------+
8 rows in set (0.000 sec)

MariaDB [MarvellousPPA]> delete from student where rno = 4;
Query OK, 1 row affected (0.003 sec)

MariaDB [MarvellousPPA]> select * from student;
+------+--------+----------+-------+
| rno  | name   | city     | marks |
+------+--------+----------+-------+
|    1 | sagar  | pune     |    87 |
|    2 | amit   | mumbai   |    80 |
|    3 | pooja  | satara   |    76 |
|    5 | riya   | nasik    |    80 |
|    6 | sumit  | pune     |    66 |
|    7 | ayush  | nasik    |    52 |
|    8 | sayali | kolhapur |    70 |
+------+--------+----------+-------+
7 rows in set (0.000 sec)

MariaDB [MarvellousPPA]> create table employee(empid int primary key,name varchar(50) unique,salary int not null,age int check (age >= 18), country varchar(50) default 'India');
Query OK, 0 rows affected (0.031 sec)

MariaDB [MarvellousPPA]> describe employee;
+---------+-------------+------+-----+---------+-------+
| Field   | Type        | Null | Key | Default | Extra |
+---------+-------------+------+-----+---------+-------+
| empid   | int(11)     | NO   | PRI | NULL    |       |
| name    | varchar(50) | YES  | UNI | NULL    |       |
| salary  | int(11)     | NO   |     | NULL    |       |
| age     | int(11)     | YES  |     | NULL    |       |
| country | varchar(50) | YES  |     | India   |       |
+---------+-------------+------+-----+---------+-------+
5 rows in set (0.019 sec)

MariaDB [MarvellousPPA]> insert into employee(empid,name,salary,age) values (1,'Amit K Joshi',11000,21);
Query OK, 1 row affected (0.002 sec)

MariaDB [MarvellousPPA]> insert into employee(empid,name,salary,age,country) values (2,'Sagar M patil',22000,25);
ERROR 1136 (21S01): Column count doesn't match value count at row 1
MariaDB [MarvellousPPA]> insert into employee(empid,name,salary,age,country) values (2,'Sagar M patil',22000,25,'europe');
Query OK, 1 row affected (0.003 sec)

MariaDB [MarvellousPPA]> insert into employee values (3,'Sumit K Jadhav',35000,30);
ERROR 1136 (21S01): Column count doesn't match value count at row 1
MariaDB [MarvellousPPA]> select * from employee;
+-------+---------------+--------+------+---------+
| empid | name          | salary | age  | country |
+-------+---------------+--------+------+---------+
|     1 | Amit K Joshi  |  11000 |   21 | India   |
|     2 | Sagar M patil |  22000 |   25 | europe  |
+-------+---------------+--------+------+---------+
2 rows in set (0.000 sec)

MariaDB [MarvellousPPA]> insert into employee(empid,name,salary,age,country) values (2,'Sagar M patil',22000,15,'europe');
ERROR 4025 (23000): CONSTRAINT `employee.age` failed for `marvellousppa`.`employee`
MariaDB [MarvellousPPA]> insert into employee(empid,name,salary,age,country) values (2,'Sagar M patil',22000,25,'europe');
ERROR 1062 (23000): Duplicate entry '2' for key 'PRIMARY'
MariaDB [MarvellousPPA]> insert into employee(empid,name,salary,age,country) values (3,'Sagar M patil',22000,25,'europe');
ERROR 1062 (23000): Duplicate entry 'Sagar M patil' for key 'name'
MariaDB [MarvellousPPA]> drop employee;
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near 'employee' at line 1
MariaDB [MarvellousPPA]> drop table employee;
Query OK, 0 rows affected (0.007 sec)

MariaDB [MarvellousPPA]> show tables;
+-------------------------+
| Tables_in_marvellousppa |
+-------------------------+
| student                 |
+-------------------------+
1 row in set (0.001 sec)

MariaDB [MarvellousPPA]> create table studentx(rno int, sname varchar(50));
Query OK, 0 rows affected (0.011 sec)

MariaDB [MarvellousPPA]> create table batchx(rno int, bname varchar(50));
Query OK, 0 rows affected (0.012 sec)

MariaDB [MarvellousPPA]> show tables;
+-------------------------+
| Tables_in_marvellousppa |
+-------------------------+
| batchx                  |
| student                 |
| studentx                |
+-------------------------+
3 rows in set (0.001 sec)

MariaDB [MarvellousPPA]> insert into studentx values(1,'sagar'),(2,'amit'),(3,'pooja'),(4,'sumit');
Query OK, 4 rows affected (0.005 sec)
Records: 4  Duplicates: 0  Warnings: 0

MariaDB [MarvellousPPA]> select * from studentx;
+------+-------+
| rno  | sname |
+------+-------+
|    1 | sagar |
|    2 | amit  |
|    3 | pooja |
|    4 | sumit |
+------+-------+
4 rows in set (0.000 sec)

MariaDB [MarvellousPPA]> insert into batchx values(2,'PPA'),(4,'LB'),(5,'Python'),(6,'Angular');
Query OK, 4 rows affected (0.003 sec)
Records: 4  Duplicates: 0  Warnings: 0

MariaDB [MarvellousPPA]> select * from batchx;
+------+---------+
| rno  | bname   |
+------+---------+
|    2 | PPA     |
|    4 | LB      |
|    5 | Python  |
|    6 | Angular |
+------+---------+
4 rows in set (0.000 sec)

MariaDB [MarvellousPPA]> select studentx.sname,batchx.bname from studentx inner join batchx on studentx.rno = batchx.rno;
+-------+-------+
| sname | bname |
+-------+-------+
| amit  | PPA   |
| sumit | LB    |
+-------+-------+
2 rows in set (0.001 sec)

MariaDB [MarvellousPPA]> select studentx.sname,batchx.bname from studentx left join batchx on studentx.rno = batchx.rno;
+-------+-------+
| sname | bname |
+-------+-------+
| amit  | PPA   |
| sumit | LB    |
| sagar | NULL  |
| pooja | NULL  |
+-------+-------+
4 rows in set (0.001 sec)

MariaDB [MarvellousPPA]> select studentx.sname,batchx.bname from studentx right join batchx on studentx.rno = batchx.rno;
+-------+---------+
| sname | bname   |
+-------+---------+
| amit  | PPA     |
| sumit | LB      |
| NULL  | Python  |
| NULL  | Angular |
+-------+---------+
4 rows in set (0.000 sec)

MariaDB [MarvellousPPA]>