create database student;
use student;

create table student ( 
Id int primary key,
name varchar(50),
age int not null

);
insert into student values (1 ,"ramesh" ,21);
insert into  student values (2, "Ajeet",22);
insert into student values (3 ,"aman" ,23);
insert into  student values (4, "tiwari",24);
insert into student values (5 ,"khushi" ,25);
insert into  student values (6, "tirphati ki chut 2 kg ke hisab se  ",26);


select * from student ;
show databases;
show tables;

