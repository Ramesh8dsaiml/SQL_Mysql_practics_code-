create database b_tech_student;
use b_tech_student;

CREATE TABLE student (
  rollno INT PRIMARY KEY,
  name VARCHAR(50),
  marks INT,
  grade CHAR(2),
  city VARCHAR(50)
);

INSERT INTO student (rollno, name, marks, grade, city) VALUES
(101, 'Ramesh', 85, 'A', 'Pilibhit'),
(102, 'Priya', 78, 'B', 'Delhi'),
(103, 'Amit', 92, 'A+', 'Bareilly'),
(104, 'Riya', 65, 'C', 'Noida'),
(105, 'Tina', 88, 'A', 'Lucknow'),
(106, 'Sneha', 74, 'B', 'Mumbai'),
(107, 'Vikas', 90, 'A+', 'Agra'),
(108, 'Suresh', 55, 'D', 'Kanpur'),
(109, 'Anita', 68, 'C', 'Delhi'),
(110, 'Pooja', 82, 'B', 'Pilibhit'),
(111, 'Raj', 96, 'A+', 'Noida'),
(112, 'Deepak', 73, 'B', 'Lucknow'),
(113, 'Nisha', 60, 'C', 'Bareilly'),
(114, 'Manish', 79, 'B', 'Agra'),
(115, 'Komal', 94, 'A+', 'Delhi'),
(116, 'Sanjay', 59, 'D', 'Mumbai');

alter table student 
add column Boys_age int not null default 21 ;

alter table student 
add column girls_age int not null default 19 ;

alter table student 
add column stu_sex int not null default 100 ;

 alter table student 
 add column webinar varchar(50);
 
 
alter table student
change column  age gay_age INT ;
 
alter table stu
rename  to student;

alter table student 
modify gay_age varchar(2);

 select * from student;

alter table student 
drop column webinar;

CREATE TABLE dep (
id int primary key, 
name varchar(50)

);

insert into  techers  
 values 
 (105, "ramesh",101),
 (106,"ajeet",103); 
 
select* from dep;
 
CREATE TABLE techers (
id int primary key  , 
name varchar(50),
dep_id int ,
foreign key  (dep_id) references dep (id)
on update cascade 
on delete cascade 

);

 insert into  techers  
 values 
 (105, "ramesh",101),
 (106,"ajeet",103); 
 
 select * from techers;

 update	dep
set id = 104
where id = 103;

select * from dep , techers;

 
