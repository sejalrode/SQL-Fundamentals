-- PPA SQL practice, adapted from Database3.txt (Marvellous Infosystems).
-- Run in order 01, 02, 03 on a fresh local practice database only.
-- Scripts modify practice data and are not intended to be rerun unchanged.

use MarvellousPPA;
select * from student;
select * from student where marks between 60 and 80;
select * from student where marks >= 60 and marks <= 80;
select * from student where city in ('pune','mumbai','nasik');
select * from student where city='pune' or city='mumbai' or city='nasik';
select name from student where name like 's%';
select * from student where city not in ('pune','mumbai','nasik');
select name from student where name like 's____';
select name from student where name like '%a';
