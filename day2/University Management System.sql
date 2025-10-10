CREATE DATABASE university_db;
USE university_db;



CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    gender VARCHAR(10),
    department VARCHAR(50),
    city VARCHAR(50),
    year_of_study INT,
    gpa DECIMAL(3,2)
);

INSERT INTO students (student_id, name, age, gender, department, city, year_of_study, gpa) VALUES
(1, 'Ramesh Kumar', 20, 'Male', 'Computer Science', 'Lucknow', 2, 8.2),
(2, 'Anita Sharma', 21, 'Female', 'Electronics', 'Delhi', 3, 8.5),
(3, 'Ravi Verma', 19, 'Male', 'Mechanical', 'Kanpur', 1, 7.9),
(4, 'Priya Singh', 22, 'Female', 'Civil', 'Varanasi', 4, 8.7),
(5, 'Suresh Patel', 20, 'Male', 'Electrical', 'Mumbai', 2, 7.8),
(6, 'Nisha Gupta', 21, 'Female', 'Information Technology', 'Pune', 3, 8.4),
(7, 'Arjun Das', 22, 'Male', 'Computer Science', 'Hyderabad', 4, 9.1),
(8, 'Deepa Nair', 20, 'Female', 'Biotechnology', 'Kochi', 2, 8.0),
(9, 'Amit Tiwari', 19, 'Male', 'Chemical', 'Lucknow', 1, 7.5),
(10, 'Kiran Yadav', 21, 'Male', 'Mechanical', 'Bhopal', 3, 8.3),
(11, 'Pooja Chauhan', 20, 'Female', 'Civil', 'Jaipur', 2, 8.1),
(12, 'Mohit Saini', 23, 'Male', 'Computer Science', 'Noida', 4, 9.0),
(13, 'Sakshi Gupta', 19, 'Female', 'Electronics', 'Delhi', 1, 7.7),
(14, 'Aditya Jain', 21, 'Male', 'Electrical', 'Agra', 3, 8.6),
(15, 'Kavita Mehra', 20, 'Female', 'IT', 'Chandigarh', 2, 8.4),
(16, 'Raj Kumar', 22, 'Male', 'Physics', 'Patna', 4, 8.2),
(17, 'Neha Rani', 19, 'Female', 'Mathematics', 'Lucknow', 1, 7.9),
(18, 'Rohit Singh', 21, 'Male', 'Computer Science', 'Delhi', 3, 9.2),
(19, 'Manisha Verma', 20, 'Female', 'Civil', 'Kolkata', 2, 8.1),
(20, 'Arvind Yadav', 23, 'Male', 'Mechanical', 'Varanasi', 4, 7.8),
(21, 'Divya Sharma', 20, 'Female', 'Electronics', 'Pune', 2, 8.6),
(22, 'Aakash Pandey', 21, 'Male', 'Information Technology', 'Lucknow', 3, 8.8),
(23, 'Anjali Raj', 22, 'Female', 'Biotechnology', 'Hyderabad', 4, 8.3),
(24, 'Nitin Joshi', 19, 'Male', 'Chemical', 'Kanpur', 1, 7.6),
(25, 'Sneha Tiwari', 21, 'Female', 'Mathematics', 'Bhopal', 3, 8.9),
(26, 'Harshit Mishra', 20, 'Male', 'Computer Science', 'Jaipur', 2, 9.1),
(27, 'Shivani Patel', 22, 'Female', 'Physics', 'Mumbai', 4, 8.4),
(28, 'Rakesh Chauhan', 19, 'Male', 'Electrical', 'Pune', 1, 7.8),
(29, 'Tanya Nair', 20, 'Female', 'Chemical', 'Kochi', 2, 8.2),
(30, 'Deepak Gupta', 21, 'Male', 'Mechanical', 'Delhi', 3, 8.7);

select * from students;



CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    credits INT,
    department VARCHAR(50)
);


INSERT INTO courses (course_id, course_name, credits, department) VALUES
(101, 'Data Structures', 4, 'Computer Science'),
(102, 'Database Management', 4, 'Computer Science'),
(103, 'Digital Electronics', 3, 'Electronics'),
(104, 'Thermodynamics', 4, 'Mechanical'),
(105, 'Structural Engineering', 4, 'Civil'),
(106, 'Power Systems', 3, 'Electrical'),
(107, 'Operating Systems', 4, 'Computer Science'),
(108, 'Microprocessors', 3, 'Electronics'),
(109, 'Fluid Mechanics', 4, 'Mechanical'),
(110, 'Environmental Engineering', 3, 'Civil'),
(111, 'Network Security', 4, 'IT'),
(112, 'Machine Learning', 4, 'Computer Science'),
(113, 'Organic Chemistry', 3, 'Chemical'),
(114, 'Genetic Engineering', 3, 'Biotechnology'),
(115, 'Numerical Methods', 4, 'Mathematics'),
(116, 'Quantum Physics', 4, 'Physics'),
(117, 'Control Systems', 3, 'Electrical'),
(118, 'Data Communication', 4, 'IT'),
(119, 'Process Engineering', 3, 'Chemical'),
(120, 'Bioinformatics', 3, 'Biotechnology');

select * from courses;


CREATE TABLE professors (
    prof_id INT PRIMARY KEY,
    prof_name VARCHAR(50),
    department VARCHAR(50),
    experience INT,
    salary DECIMAL(10,2)
);

INSERT INTO professors (prof_id, prof_name, department, experience, salary) VALUES
(1, 'Dr. Rajesh Sharma', 'Computer Science', 12, 90000.00),
(2, 'Dr. Meena Patel', 'Electronics', 10, 85000.00),
(3, 'Dr. Rakesh Gupta', 'Mechanical', 15, 95000.00),
(4, 'Dr. Sunita Singh', 'Civil', 11, 87000.00),
(5, 'Dr. Nitin Verma', 'Electrical', 13, 88000.00),
(6, 'Dr. Priya Nair', 'IT', 14, 93000.00),
(7, 'Dr. Amit Kumar', 'Biotechnology', 9, 80000.00),
(8, 'Dr. Reena Das', 'Chemical', 8, 78000.00),
(9, 'Dr. Manish Tiwari', 'Mathematics', 10, 82000.00),
(10, 'Dr. Kavita Joshi', 'Physics', 12, 89000.00),
(11, 'Dr. Harish Yadav', 'Computer Science', 7, 75000.00),
(12, 'Dr. Renu Mishra', 'Electrical', 5, 72000.00),
(13, 'Dr. Arvind Sinha', 'Civil', 8, 76000.00),
(14, 'Dr. Pankaj Rao', 'Mechanical', 9, 77000.00),
(15, 'Dr. Divya Nair', 'IT', 6, 71000.00);
 select * from professors;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50),
    hod VARCHAR(50)
);

INSERT INTO departments (dept_id, dept_name, hod) VALUES
(1, 'Computer Science', 'Dr. Rajesh Sharma'),
(2, 'Electronics', 'Dr. Meena Patel'),
(3, 'Mechanical', 'Dr. Rakesh Gupta'),
(4, 'Civil', 'Dr. Sunita Singh'),
(5, 'Electrical', 'Dr. Nitin Verma'),
(6, 'Information Technology', 'Dr. Priya Nair'),
(7, 'Biotechnology', 'Dr. Amit Kumar'),
(8, 'Chemical', 'Dr. Reena Das'),
(9, 'Mathematics', 'Dr. Manish Tiwari'),
(10, 'Physics', 'Dr. Kavita Joshi');


 select * from departments;


CREATE TABLE enrollments (
    enroll_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    semester VARCHAR(10),
    marks INT,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);


INSERT INTO enrollments (enroll_id, student_id, course_id, semester, marks) VALUES
(1, 1, 101, 'Sem2', 85),
(2, 1, 102, 'Sem2', 78),
(3, 2, 103, 'Sem3', 82),
(4, 3, 104, 'Sem1', 75),
(5, 4, 105, 'Sem4', 89),
(6, 5, 106, 'Sem2', 76),
(7, 6, 111, 'Sem3', 84),
(8, 7, 112, 'Sem4', 92),
(9, 8, 114, 'Sem2', 80),
(10, 9, 113, 'Sem1', 74),
(11, 10, 109, 'Sem3', 88),
(12, 11, 110, 'Sem2', 81),
(13, 12, 107, 'Sem4', 90),
(14, 13, 108, 'Sem1', 77),
(15, 14, 117, 'Sem3', 86),
(16, 15, 111, 'Sem2', 84),
(17, 16, 116, 'Sem4', 88),
(18, 17, 115, 'Sem1', 79),
(19, 18, 112, 'Sem3', 91),
(20, 19, 105, 'Sem2', 83);

select * from enrollments;

select * from students,courses,professors ,departments , enrollments;

