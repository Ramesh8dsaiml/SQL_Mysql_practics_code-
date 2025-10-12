CREATE DATABASE college_db;
use college_db;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    gender VARCHAR(10),
    city VARCHAR(50),
    age INT
);


INSERT INTO students VALUES
(1, 'Ramesh', 'Male', 'Delhi', 21),
(2, 'Priya', 'Female', 'Noida', 22),
(3, 'Amit', 'Male', 'Lucknow', 23),
(4, 'Riya', 'Female', 'Kanpur', 20),
(5, 'Suresh', 'Male', 'Bareilly', 24),
(6, 'Kavita', 'Female', 'Agra', 22),
(7, 'Manoj', 'Male', 'Meerut', 25),
(8, 'Anita', 'Female', 'Ghaziabad', 21),
(9, 'Vikas', 'Male', 'Varanasi', 22),
(10, 'Sneha', 'Female', 'Allahabad', 23);

select * from students;


CREATE TABLE teachers (
    teacher_id INT PRIMARY KEY,
    name VARCHAR(50),
    subject VARCHAR(50),
    experience INT
);


INSERT INTO teachers VALUES
(101, 'Mr. Sharma', 'Python', 8),
(102, 'Mrs. Verma', 'SQL', 6),
(103, 'Mr. Gupta', 'Java', 10),
(104, 'Mrs. Singh', 'Data Science', 7),
(105, 'Mr. Mehta', 'AI & ML', 9);

select  * from teachers;


CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    teacher_id INT,
    credits INT,
    FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id)
);

INSERT INTO courses VALUES
(201, 'Introduction to Python', 101, 3),
(202, 'Advanced SQL Queries', 102, 4),
(203, 'Java Programming', 103, 4),
(204, 'Data Science Fundamentals', 104, 3),
(205, 'Artificial Intelligence Basics', 105, 4),
(206, 'Machine Learning', 105, 5),
(207, 'Data Visualization', 104, 3),
(208, 'Web Development', 103, 3),
(209, 'Database Design', 102, 4),
(210, 'Python for AI', 101, 4);




CREATE TABLE enrollments (
    enroll_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    grade CHAR(2),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

INSERT INTO enrollments VALUES
(1, 1, 201, '2024-02-15', 'A'),
(2, 2, 202, '2024-03-10', 'B+'),
(3, 3, 203, '2024-01-25', 'A'),
(4, 1, 202, '2024-04-12', 'A+'),
(5, 4, 204, '2024-03-30', 'B'),
(6, 5, 205, '2024-02-05', 'A'),
(7, 6, 206, '2024-04-18', 'A'),
(8, 7, 207, '2024-03-21', 'B+'),
(9, 8, 208, '2024-04-11', 'A'),
(10, 2, 209, '2024-04-25', 'B'),
(11, 3, 210, '2024-05-02', 'A+'),
(12, 9, 205, '2024-05-09', 'B'),
(13, 10, 204, '2024-03-13', 'A'),
(14, 8, 201, '2024-02-17', 'A'),
(15, 5, 202, '2024-05-20', 'B+');

select* from  enrollments;

select  course_name from courses
Union
select  course_name from courses;

SELECT s.name, s.city, e.course_id, e.grade
FROM students s
INNER JOIN enrollments e
ON s.student_id = e.student_id;


SELECT s.name, e.course_id, e.grade
FROM students s
LEFT JOIN enrollments e
ON s.student_id = e.student_id;


SELECT e.enroll_id, e.student_id, c.course_name
FROM enrollments e
RIGHT JOIN courses c
ON e.course_id = c.course_id;


SELECT s.name, c.course_name
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
LEFT JOIN courses c ON e.course_id = c.course_id
UNION
SELECT s.name, c.course_name
FROM students s
RIGHT JOIN enrollments e ON s.student_id = e.student_id
RIGHT JOIN courses c ON e.course_id = c.course_id;



SELECT s.name AS Student, c.course_name AS Course, 
       t.name AS Teacher, e.grade
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
JOIN teachers t ON c.teacher_id = t.teacher_id
ORDER BY s.name;


SELECT s.name AS Student, c.course_name AS Course
FROM students s
CROSS JOIN courses c;

SELECT c.course_name, COUNT(e.student_id) AS total_students
FROM courses c
LEFT JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_name
ORDER BY total_students DESC;





