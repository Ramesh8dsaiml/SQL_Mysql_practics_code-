create database xyz_company;
use xyz_company;

create table employee(
id  int primary key ,
name varchar(100),
salary int
);
insert into employee
(id , name , salary)
values
(1,"miya",25000),
(2,"suny",28000),
(3,"miya malkova",29000),
(4,"dany",30000);

SELECT * FROM EMPLOYEE;
create table temp ( 
 id int unique

);
insert into temp values (110);
 insert into temp values (400);
 
 select * from temp;
 
 create table future (
 id int ,
 adharnumber varchar(50),
 name varchar (50),
 age int ,
 city varchar(50),
 primary key (id , adharnumber  )
 
 );
 insert into future values (
1,359512473064,'ramesh',21,'pilibhit' );
insert into future values (
2,459512473064,'mahesh',22,'bijnaur' );
insert into future values (
1,359512473065,'ajeet',23,'puranpur' );

select *from future;
show tables;
show databases;

 create table universityi(
 id int ,
 salary  int default 26000
 );
 
 insert into university (id) values(101);
 SELECT DATABASE();
 
 
 




