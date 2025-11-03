create database courses;
use courses;

create table Cours
(course_id  varchar(50),
c_name  varchar(50),
mode_of_delebery varchar(50),
student_intake  int ,
faculty varchar(50)
);

select * from cours;

insert  into cours values(
"Ml1001" ,"ramesh","online", "20","sachin sir "
);

insert into cours values(
"Ml1002" ,"mohan","online", "20","sachin sir "
);

select * from cours;



