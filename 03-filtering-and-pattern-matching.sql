C:\WINDOWS\system32> cd c:\xampp\mysql\bin

c:\xampp\mysql\bin>mysql.exe -u root
Welcome to the MariaDB monitor.  Commands end with ; or \g.
Your MariaDB connection id is 8
Server version: 10.4.32-MariaDB mariadb.org binary distribution

Copyright (c) 2000, 2018, Oracle, MariaDB Corporation Ab and others.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

MariaDB [(none)]> use MarvellousPPA;
Database changed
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
7 rows in set (0.048 sec)

MariaDB [MarvellousPPA]> select * from student where marks between 60 and 80;
+------+--------+----------+-------+
| rno  | name   | city     | marks |
+------+--------+----------+-------+
|    2 | amit   | mumbai   |    80 |
|    3 | pooja  | satara   |    76 |
|    5 | riya   | nasik    |    80 |
|    6 | sumit  | pune     |    66 |
|    8 | sayali | kolhapur |    70 |
+------+--------+----------+-------+
5 rows in set (0.000 sec)

MariaDB [MarvellousPPA]> select * from student where marks >= 60 and marks <= 80;
+------+--------+----------+-------+
| rno  | name   | city     | marks |
+------+--------+----------+-------+
|    2 | amit   | mumbai   |    80 |
|    3 | pooja  | satara   |    76 |
|    5 | riya   | nasik    |    80 |
|    6 | sumit  | pune     |    66 |
|    8 | sayali | kolhapur |    70 |
+------+--------+----------+-------+
5 rows in set (0.000 sec)

MariaDB [MarvellousPPA]> select * from student where city in ('pune','mumbai','nasik');
+------+-------+--------+-------+
| rno  | name  | city   | marks |
+------+-------+--------+-------+
|    1 | sagar | pune   |    87 |
|    2 | amit  | mumbai |    80 |
|    5 | riya  | nasik  |    80 |
|    6 | sumit | pune   |    66 |
|    7 | ayush | nasik  |    52 |
+------+-------+--------+-------+
5 rows in set (0.000 sec)

MariaDB [MarvellousPPA]> select * from student where city='pune' or city='mumbai' or city='nasik';
+------+-------+--------+-------+
| rno  | name  | city   | marks |
+------+-------+--------+-------+
|    1 | sagar | pune   |    87 |
|    2 | amit  | mumbai |    80 |
|    5 | riya  | nasik  |    80 |
|    6 | sumit | pune   |    66 |
|    7 | ayush | nasik  |    52 |
+------+-------+--------+-------+
5 rows in set (0.000 sec)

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

MariaDB [MarvellousPPA]> select name from student where name like 's%';
+--------+
| name   |
+--------+
| sagar  |
| sumit  |
| sayali |
+--------+
3 rows in set (0.000 sec)

MariaDB [MarvellousPPA]> select * from student where city not in ('pune','mumbai','nasik');
+------+--------+----------+-------+
| rno  | name   | city     | marks |
+------+--------+----------+-------+
|    3 | pooja  | satara   |    76 |
|    8 | sayali | kolhapur |    70 |
+------+--------+----------+-------+
2 rows in set (0.001 sec)

MariaDB [MarvellousPPA]> select name from student where name like 's____';
+-------+
| name  |
+-------+
| sagar |
| sumit |
+-------+
2 rows in set (0.000 sec)

MariaDB [MarvellousPPA]> select name from student where name like '%a';
+-------+
| name  |
+-------+
| pooja |
| riya  |
+-------+
2 rows in set (0.000 sec)
