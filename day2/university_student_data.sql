create database university;
use university;
drop database university;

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
(116, 'Sanjay', 59, 'D', 'Mumbai'),
(117, 'Rekha', 83, 'A', 'Noida'),
(118, 'Rohit', 71, 'B', 'Kanpur'),
(119, 'Neha', 62, 'C', 'Lucknow'),
(120, 'Aarav', 98, 'A+', 'Delhi');

select * from student;
show databases;

SELECT COUNT(*) FROM student;
SELECT SUM(marks) FROM student;
SELECT AVG(marks) FROM student;
SELECT MAX(marks) FROM student;
SELECT MIN(marks) FROM student;
select min(rollno) from student;
select min(grade) from student;
select min(rollno) from student;
select min(rollno) from student;
select min(city) from student;

 select grade 
 from student 
 group by grade;
 
 select rollno,  max(rollno)
 from student 
 group by  ROLLNO;
 
  select marks  , avg(marks)
  from student 
  group by marks;
  
  select city ,  avg (marks)
  from  student 
  group by city 
  order by  (city);
  
select city ,  avg (marks)
  from  student 
  group by city 
  order by  max(city);
  
   select grade 
   from student 
   group by grade
   order by grade;
   
select grade, max(marks)
   from student 
   group by grade
   order by grade;

select city  , count( rollno)
 from  student 
  group by city 
  order by city;
  
  
select city 
from  student 
where grade = "A"
group by city;

set sql_safe_updates =0;

update student
set grade ="B"
where grade ="85";

select * from student;

update student
set grade ="A"
where grade ="11";





















CREATE TABLE employees (
  emp_id INT PRIMARY KEY,
  emp_name VARCHAR(50),
  department VARCHAR(50),
  salary INT,
  city VARCHAR(50),
  experience INT,   -- years of experience
  joining_date DATE
);

INSERT INTO employees (emp_id, emp_name, department, salary, city, experience, joining_date) VALUES
(101, 'Ramesh', 'IT', 75000, 'Delhi', 5, '2018-03-12'),
(102, 'Priya', 'HR', 58000, 'Mumbai', 3, '2020-07-23'),
(103, 'Amit', 'Finance', 90000, 'Delhi', 7, '2016-01-18'),
(104, 'Neha', 'Sales', 40000, 'Pilibhit', 2, '2021-09-05'),
(105, 'Raj', 'IT', 82000, 'Noida', 6, '2017-12-11'),
(106, 'Riya', 'Finance', 95000, 'Lucknow', 8, '2015-08-15'),
(107, 'Suresh', 'HR', 60000, 'Agra', 4, '2019-02-19'),
(108, 'Sneha', 'Sales', 45000, 'Delhi', 3, '2020-05-20'),
(109, 'Anita', 'IT', 78000, 'Lucknow', 5, '2018-10-09'),
(110, 'Tina', 'Finance', 88000, 'Delhi', 6, '2017-04-22'),
(111, 'Komal', 'HR', 62000, 'Mumbai', 4, '2019-11-13'),
(112, 'Vikas', 'Sales', 50000, 'Kanpur', 3, '2020-06-14'),
(113, 'Deepak', 'Finance', 97000, 'Noida', 9, '2014-03-01'),
(114, 'Sanjay', 'IT', 70000, 'Delhi', 5, '2018-07-28'),
(115, 'Rohit', 'Sales', 42000, 'Lucknow', 2, '2021-01-17'),
(116, 'Neha', 'IT', 76000, 'Noida', 5, '2018-05-05'),
(117, 'Pooja', 'Finance', 89000, 'Delhi', 7, '2016-09-12'),
(118, 'Manish', 'HR', 59000, 'Agra', 3, '2020-10-25'),
(119, 'Rekha', 'Sales', 48000, 'Pilibhit', 3, '2019-03-19'),
(120, 'Rohini', 'IT', 81000, 'Delhi', 6, '2017-08-30'),
(121, 'Aarav', 'Finance', 99000, 'Lucknow', 9, '2014-05-20'),
(122, 'Sonia', 'HR', 63000, 'Mumbai', 5, '2018-12-04'),
(123, 'Vikram', 'Sales', 47000, 'Noida', 3, '2019-02-11'),
(124, 'Komal', 'IT', 80000, 'Kanpur', 6, '2017-03-16'),
(125, 'Rakesh', 'Finance', 94000, 'Delhi', 8, '2015-06-23'),
(126, 'Tanya', 'HR', 61000, 'Agra', 4, '2019-07-29'),
(127, 'Shivam', 'Sales', 43000, 'Lucknow', 2, '2021-11-05'),
(128, 'Anjali', 'IT', 77000, 'Noida', 5, '2018-01-12'),
(129, 'Rahul', 'Finance', 96000, 'Delhi', 9, '2014-10-21'),
(130, 'Divya', 'HR', 60000, 'Mumbai', 4, '2019-09-09'),
(131, 'Karan', 'Sales', 49000, 'Pilibhit', 3, '2020-12-15'),
(132, 'Ritu', 'IT', 78500, 'Delhi', 5, '2018-06-07'),
(133, 'Vandana', 'Finance', 92000, 'Noida', 7, '2016-03-24'),
(134, 'Akash', 'HR', 64000, 'Agra', 5, '2018-11-20'),
(135, 'Shreya', 'Sales', 46000, 'Lucknow', 3, '2019-08-14'),
(136, 'Manu', 'IT', 79500, 'Delhi', 6, '2017-05-18'),
(137, 'Neeraj', 'Finance', 97000, 'Delhi', 8, '2015-02-10'),
(138, 'Sakshi', 'HR', 62000, 'Mumbai', 4, '2019-04-08'),
(139, 'Tarun', 'Sales', 44000, 'Kanpur', 3, '2020-09-12'),
(140, 'Priyanka', 'IT', 81000, 'Noida', 6, '2017-12-22');

select * from employees;

SELECT department, COUNT(*)
 AS Total_Employees
FROM employees
GROUP BY department;


SELECT department, AVG(salary) AS Avg_Salary
FROM employees
GROUP BY department;

SELECT department, AVG(salary) AS Avg_Salary
FROM employees
GROUP BY department
HAVING AVG(salary) > 80000;

SELECT city, SUM(salary) AS Total_Salary, COUNT(*) AS Total_Employees
FROM employees
GROUP BY city;

SELECT department, MAX(salary) as max_salary
FROM employees
GROUP BY department;

SELECT department, AVG(experience) AS Avg_Experience, max(  experience)
FROM employees
GROUP BY department;

SELECT * FROM employees
WHERE salary > 90000;

SELECT * FROM employees
ORDER BY salary desc  
LIMIT 3;

SELECT department, MIN(salary) AS Min_Salary
FROM employees
GROUP BY department;

SELECT * FROM employees
WHERE joining_date > '2018-01-01';

SELECT department, COUNT(*) AS Total_Employees
FROM employees
GROUP BY department
HAVING COUNT(*) > 5;

SELECT city, AVG(experience) AS Avg_Experience
FROM employees
GROUP BY city;

SELECT * FROM employees
WHERE salary BETWEEN 60000 AND 80000;

SELECT department, COUNT(*) AS Count_HighSalary
FROM employees
WHERE salary > 80000
GROUP BY department;

SELECT department, AVG(salary) AS Avg_Salary
FROM employees
GROUP BY department
ORDER BY AVG(salary) DESC;

select * from employees;

select city ,  emp_name ,count(city)
from employees 
group by city , emp_name ;

select emp_id , count(  salary )
from employees
group by emp_id
having max(salary) >9000;


