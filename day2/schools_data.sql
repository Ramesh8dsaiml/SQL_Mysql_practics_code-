create database schools;
use schools;

create table student (
 Id int primary key , 
 name varchar(50)

);

 insert into student  ( id , name )
 values 
 (101,"ramesh"),
 (102,"ankit"),
 (103,"awnish"),
 (104,"naincy");
 
 select * from student;
 
 create table course (
 ID int primary key , 
 name varchar(50)
 );  	

insert into course   
values 
(101,"hindi"),
(102,"english"),
(103,"maths"),
(104,"science "),
(105,"s_science");

select * from course ;
select * from student ;


 select * 
 from student as s 
 inner  join course as c
 on s.id = c.id;
 
  select * 
 from student as s 
 left  join course as c
 on s.id = c.id;
 
 select * 
 from student as s 
 right  join course as c
 on s.id = c.id;
 
 
  select * 
 from student as s 
 left  join course as c
 on s.id = c.id
 Union
select * 
 from student as s 
 right  join course as c
 on s.id = c.id;
 
 
 select  student.id , course.name
 from  student 
cross join  course;
 
select*
from student as s 
right  join course as c
on s.id = c.id; 

select name from course
union
Select name from course;

 