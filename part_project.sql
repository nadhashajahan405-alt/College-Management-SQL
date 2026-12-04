CREATE DATABASE College_Management;
USE College_Management;
CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(100) NOT NULL);
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    age INT,
    gender VARCHAR(10),
    city VARCHAR(100),
    marks INT,
    dept_id INT,
    FOREIGN KEY (dept_id)
        REFERENCES Departments(dept_id));
CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id));
CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    status VARCHAR(20) DEFAULT 'Active',FOREIGN KEY (student_id)REFERENCES Students(student_id),FOREIGN KEY (course_id)REFERENCES Courses(course_id),UNIQUE (student_id, course_id));
INSERT INTO Departments
(dept_id, dept_name, location)
VALUES
(1, 'Computer Science', 'Calicut'),
(2, 'Commerce', 'Kannur'),
(3, 'Mathematics', 'Kochi'),
(4, 'Management', 'Thrissur'),
(5, 'Statistics', 'Calicut'),
(6, 'Economics', 'Kozhikode');
INSERT INTO Students
(student_id, student_name, age, gender, city, marks, dept_id)
VALUES
(101, 'Arjun', 21, 'Male', 'Calicut', 85, 1),
(102, 'Meera', 22, 'Female', 'Kochi', 92, 1),
(103, 'Rahul', 20, 'Male', 'Kannur', 67, 2),
(104, 'Anjali', 21, 'Female', 'Thrissur', 78, 2),
(105, 'Fahad', 23, 'Male', 'Malappuram', 55, 3),
(106, 'Sneha', 22, 'Female', 'Calicut', 88, 1),
(107, 'Nikhil', 20, 'Male', 'Kochi', 73, 4),
(108, 'Diya', 21, 'Female', 'Kannur', 95, 5),
(109, 'Akhil', 22, 'Male', 'Kozhikode', 45, 3),
(110, 'Riya', 20, 'Female', 'Calicut', 81, 2),
(111, 'Vishnu', 23, 'Male', 'Thrissur', 62, 4),
(112, 'Amaya', 21, 'Female', 'Kochi', 89, 5),
(113, 'Kiran', 22, 'Male', 'Kannur', 76, 6),
(114, 'Neha', 20, 'Female', 'Malappuram', 69, 6),
(115, 'Sameer', 23, 'Male', 'Calicut', 91, 1),
(116, 'Isha', 21, 'Female', 'Kochi', 84, 2);
INSERT INTO Courses
(course_id, course_name, dept_id)
VALUES
(201, 'Python', 1),
(202, 'SQL', 1),
(203, 'Accounting', 2),
(204, 'Business Studies', 2),
(205, 'Statistics', 5),
(206, 'Calculus', 3),
(207, 'Marketing', 4),
(208, 'Data Analytics', 1),
(209, 'Economics', 6),
(210, 'Physics', NULL);

INSERT INTO Enrollments
(enrollment_id, student_id, course_id, enrollment_date, status)
VALUES
(301, 101, 201, '2026-01-05', 'Active'),
(302, 101, 202, '2026-01-06', 'Active'),
(303, 102, 208, '2026-01-07', 'Active'),
(304, 103, 203, '2026-01-08', 'Active'),
(305, 104, 204, '2026-01-09', 'Active'),
(306, 105, 206, '2026-01-10', 'Completed'),
(307, 106, 201, '2026-01-11', 'Active'),
(308, 106, 202, '2026-01-12', 'Active'),
(309, 107, 207, '2026-01-13', 'Active'),
(310, 108, 205, '2026-01-14', 'Active'),
(311, 109, 206, '2026-01-15', 'Completed'),
(312, 110, 203, '2026-01-16', 'Active'),
(313, 111, 207, '2026-01-17', 'Active'),
(314, 112, 205, '2026-01-18', 'Active'),
(315, 113, 209, '2026-01-19', 'Active'),
(316, 114, 209, '2026-01-20', 'Completed'),
(317, 115, 208, '2026-01-21', 'Active'),
(318, 102, 201, '2026-01-22', 'Active'),
(319, 103, 204, '2026-01-23', 'Active'),
(320, 108, 208, '2026-01-24', 'Active'),
(321, 116, 208, '2026-01-30', 'Active');

SHOW TABLES;
SELECT * FROM Departments;
SELECT * FROM Students;
SELECT * FROM Courses;
SELECT * FROM Enrollments;
set sql_safe_updates = 0;

#PART 1
UPDATE Students SET city = 'Wayanad' WHERE student_name = 'Arjun' AND city = 'Calicut';
UPDATE Students SET marks = 72 WHERE student_name = 'Fahad' AND marks = 55;
UPDATE Enrollments SET status = 'Completed' WHERE student_id = (SELECT student_id FROM Students WHERE student_name = 'Rahul') AND course_id = (SELECT course_id FROM Courses WHERE course_name = 'Data Analytics');
DELETE FROM Enrollments WHERE enrollment_id = 321;
INSERT INTO Students (student_id, student_name, age, gender, city, marks, dept_id) VALUES (117, 'Adithya', 22, 'Male', 'Kannur', 86, 1);

#PART 2
ALTER TABLE Students ADD email VARCHAR(100);
ALTER TABLE Students MODIFY age TINYINT;
ALTER TABLE Departments RENAME COLUMN location TO Campus_location;
ALTER TABLE Students ADD CONSTRAINT unique_email UNIQUE (email);
CREATE TABLE Student_Backup select *from Students;

#PART 3
SELECT *FROM STUDENTS WHERE MARKS>75;
SELECT student_name, marks FROM Students WHERE gender = 'Female' AND marks>80;
SELECT DEPT_ID, AVG(MARKS) FROM STUDENTS GROUP BY dept_id;
SELECT DEPT_ID, AVG(MARKS) FROM STUDENTS GROUP BY dept_id HAVING AVG(marks)>75;
SELECT *FROM Students ORDER BY marks DESC;
SELECT STUDENTS.student_name, DEPARTMENTS.dept_name FROM Students INNER JOIN Departments ON STUDENTS.dept_id = DEPARTMENTS.dept_id;
SELECT DEPARTMENTS.dept_name, COURSES.course_name FROM Departments LEFT JOIN Courses ON DEPARTMENTS.dept_id = COURSES.dept_id UNION SELECT DEPARTMENTS.dept_name, COURSES.course_name FROM Departments RIGHT JOIN Courses ON DEPARTMENTS.dept_id = COURSES.dept_id;
SELECT STUDENT_NAME, MARKS FROM STUDENTS WHERE MARKS > (SELECT AVG(MARKS) FROM STUDENTS);
SELECT STUDENT_NAME FROM STUDENTS WHERE DEPT_ID IN (SELECT DEPT_ID FROM COURSES);

#PART 4
truncate TABLE STUDENT_BACKUP;
DROP TABLE STUDENT_BACKUP;