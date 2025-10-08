create database college;
use college;
 create table student (
 rollno int primary key , 
 name varchar(50),
 marks  int not null ,
 grade varchar(1),
 city varchar(50)
 );
  insert into  student 
  ( rollno,name ,marks, grade, city)
  values
  (101 , "ramesh",70, "A"," pilibhit");
  
  INSERT INTO student 
(rollno, name, marks, grade, city)
VALUES
 (102 , "priya",74, "B",  "duabi");
 

INSERT INTO student (rollno, name, marks, grade, city)
VALUES (103, 'amit', 85, 'A', 'lucknow');

INSERT INTO student (rollno, name, marks, grade, city)
VALUES (104, 'neha', 66, 'C', 'delhi');

INSERT INTO student (rollno, name, marks, grade, city)
VALUES (105, 'raju', 58, 'D', 'agra');

INSERT INTO student (rollno, name, marks, grade, city)
VALUES (106, 'pooja', 92, 'A', 'mumbai');

INSERT INTO student (rollno, name, marks, grade, city)
VALUES (107, 'sahil', 81, 'B', 'noida');

INSERT INTO student (rollno, name, marks, grade, city)
VALUES (108, 'sneha', 75, 'B', 'kanpur');

INSERT INTO student (rollno, name, marks, grade, city)
VALUES (109, 'vivek', 63, 'C', 'pune');

INSERT INTO student (rollno, name, marks, grade, city)
VALUES (110, 'tina', 89, 'A', 'bareilly');

select * from student;
select  marks from student;
select grade  from student;
select rollno from student;
select city from student;
select distinct city from student;
select  * from student limit 5;
select * from student limit 7;
select  * from student  order by  marks   desc;

select *
from  student 
where  marks+10 >80 ;

select* from student 
where marks between 80 and 90;

SELECT 
    *
FROM
    student
WHERE
    city IN ('pilibhit' , 'lucknow', 'gurgaon');
  select min(marks) from student;  
 
    
    
    
    
