Microsoft Windows [Version 10.0.19045.5737]
(c) Microsoft Corporation. All rights reserved.

C:\WINDOWS\system32>cd c:\xampp\mysql\bin

c:\xampp\mysql\bin>mysql.exe -u root
Welcome to the MariaDB monitor.  Commands end with ; or \g.
Your MariaDB connection id is 9
Server version: 10.4.32-MariaDB mariadb.org binary distribution

Copyright (c) 2000, 2018, Oracle, MariaDB Corporation Ab and others.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

MariaDB [(none)]> show databases;
+--------------------+
| Database           |
+--------------------+
| information_schema |
| marvellous         |
| mysql              |
| performance_schema |
| phpmyadmin         |
| test               |
+--------------------+
6 rows in set (0.031 sec)

MariaDB [(none)]> create database MarvellousPPA;
Query OK, 1 row affected (0.001 sec)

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

MariaDB [(none)]> SHOW DATABASES;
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

MariaDB [(none)]> create table student(rno int, name varchar(255), city varchar(255), marks int);
ERROR 1046 (3D000): No database selected
MariaDB [(none)]> use MarvellousPPA;
Database changed
MariaDB [MarvellousPPA]> create table student(rno int, name varchar(255), city varchar(255), marks int);
Query OK, 0 rows affected (0.008 sec)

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

MariaDB [MarvellousPPA]> insert into student values(1,'sagar','pune',87);
Query OK, 1 row affected (0.040 sec)

MariaDB [MarvellousPPA]> insert into student values(2,'amit','mumbai',80);
Query OK, 1 row affected (0.002 sec)

MariaDB [MarvellousPPA]> insert into student values(3,'pooja','satara',76);
Query OK, 1 row affected (0.002 sec)

MariaDB [MarvellousPPA]> insert into student values(4,'rahul','pune',96);
Query OK, 1 row affected (0.002 sec)

MariaDB [MarvellousPPA]> insert into student values(5,'riya','nasik',80);
Query OK, 1 row affected (0.003 sec)

MariaDB [MarvellousPPA]> insert into student values(6,'sumit','pune',60);
Query OK, 1 row affected (0.003 sec)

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

MariaDB [MarvellousPPA]> select name,city from student;
+-------+--------+
| name  | city   |
+-------+--------+
| sagar | pune   |
| amit  | mumbai |
| pooja | satara |
| rahul | pune   |
| riya  | nasik  |
| sumit | pune   |
+-------+--------+
6 rows in set (0.001 sec)

MariaDB [MarvellousPPA]> select * from student where city = 'pune';
+------+-------+------+-------+
| rno  | name  | city | marks |
+------+-------+------+-------+
|    1 | sagar | pune |    87 |
|    4 | rahul | pune |    96 |
|    6 | sumit | pune |    60 |
+------+-------+------+-------+
3 rows in set (0.000 sec)

MariaDB [MarvellousPPA]> select * from student where marks > 80;
+------+-------+------+-------+
| rno  | name  | city | marks |
+------+-------+------+-------+
|    1 | sagar | pune |    87 |
|    4 | rahul | pune |    96 |
+------+-------+------+-------+
2 rows in set (0.000 sec)

MariaDB [MarvellousPPA]> select * from student where city = 'pune' and marks > 80;
+------+-------+------+-------+
| rno  | name  | city | marks |
+------+-------+------+-------+
|    1 | sagar | pune |    87 |
|    4 | rahul | pune |    96 |
+------+-------+------+-------+
2 rows in set (0.001 sec)

MariaDB [MarvellousPPA]> select * from student where city = 'pune' or city = 'mumbai';
+------+-------+--------+-------+
| rno  | name  | city   | marks |
+------+-------+--------+-------+
|    1 | sagar | pune   |    87 |
|    2 | amit  | mumbai |    80 |
|    4 | rahul | pune   |    96 |
|    6 | sumit | pune   |    60 |
+------+-------+--------+-------+
4 rows in set (0.000 sec)

MariaDB [MarvellousPPA]> select count(name) from student;
+-------------+
| count(name) |
+-------------+
|           6 |
+-------------+
1 row in set (0.001 sec)

MariaDB [MarvellousPPA]> select sum(marks) from student;
+------------+
| sum(marks) |
+------------+
|        479 |
+------------+
1 row in set (0.000 sec)

MariaDB [MarvellousPPA]> select max(marks) from student;
+------------+
| max(marks) |
+------------+
|         96 |
+------------+
1 row in set (0.000 sec)

MariaDB [MarvellousPPA]> select max(marks),name from student;
+------------+-------+
| max(marks) | name  |
+------------+-------+
|         96 | sagar |
+------------+-------+
1 row in set (0.000 sec)

MariaDB [MarvellousPPA]> select min(marks) from student;
+------------+
| min(marks) |
+------------+
|         60 |
+------------+
1 row in set (0.000 sec)

MariaDB [MarvellousPPA]> select avg(marks) from student;
+------------+
| avg(marks) |
+------------+
|    79.8333 |
+------------+
1 row in set (0.000 sec)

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

MariaDB [MarvellousPPA]> select * from student order by marks;
+------+-------+--------+-------+
| rno  | name  | city   | marks |
+------+-------+--------+-------+
|    6 | sumit | pune   |    60 |
|    3 | pooja | satara |    76 |
|    2 | amit  | mumbai |    80 |
|    5 | riya  | nasik  |    80 |
|    1 | sagar | pune   |    87 |
|    4 | rahul | pune   |    96 |
+------+-------+--------+-------+
6 rows in set (0.000 sec)

MariaDB [MarvellousPPA]> select * from student order by marks asc;
+------+-------+--------+-------+
| rno  | name  | city   | marks |
+------+-------+--------+-------+
|    6 | sumit | pune   |    60 |
|    3 | pooja | satara |    76 |
|    2 | amit  | mumbai |    80 |
|    5 | riya  | nasik  |    80 |
|    1 | sagar | pune   |    87 |
|    4 | rahul | pune   |    96 |
+------+-------+--------+-------+
6 rows in set (0.000 sec)

MariaDB [MarvellousPPA]> select * from student order by marks desc;
+------+-------+--------+-------+
| rno  | name  | city   | marks |
+------+-------+--------+-------+
|    4 | rahul | pune   |    96 |
|    1 | sagar | pune   |    87 |
|    2 | amit  | mumbai |    80 |
|    5 | riya  | nasik  |    80 |
|    3 | pooja | satara |    76 |
|    6 | sumit | pune   |    60 |
+------+-------+--------+-------+
6 rows in set (0.000 sec)

MariaDB [MarvellousPPA]> select * from student order by name;
+------+-------+--------+-------+
| rno  | name  | city   | marks |
+------+-------+--------+-------+
|    2 | amit  | mumbai |    80 |
|    3 | pooja | satara |    76 |
|    4 | rahul | pune   |    96 |
|    5 | riya  | nasik  |    80 |
|    1 | sagar | pune   |    87 |
|    6 | sumit | pune   |    60 |
+------+-------+--------+-------+
6 rows in set (0.000 sec)

MariaDB [MarvellousPPA]> select * from student order by name desc;
+------+-------+--------+-------+
| rno  | name  | city   | marks |
+------+-------+--------+-------+
|    6 | sumit | pune   |    60 |
|    1 | sagar | pune   |    87 |
|    5 | riya  | nasik  |    80 |
|    4 | rahul | pune   |    96 |
|    3 | pooja | satara |    76 |
|    2 | amit  | mumbai |    80 |
+------+-------+--------+-------+
6 rows in set (0.000 sec)

MariaDB [MarvellousPPA]>