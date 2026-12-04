# College Management System – SQL Part Project

A MySQL database project is to manage students, departments, courses and enrollments.
Built in MySQL Workbench.

## Introduction

The College Management System is a MySQL database project designed to manage
the academic data of a college in a structured and efficient way.
It stores information about departments, students, courses, and enrollments,
and shows how they are connected to each other using Primary Keys and Foreign Keys.
This project covers the complete basics of SQL – creating a database, creating
tables, inserting data, updating and deleting records, modifying table structure,
joining tables, and analysing data using aggregate functions and subqueries.

Database:`College_Management`

## Tables & Structure

Departments (6 rows)
dept_id (PK), dept_name (UNIQUE), location → renamed to campus_location

Students (17 rows)
student_id (PK), student_name, age (INT → TINYINT), gender, city, marks, dept_id (FK), email (UNIQUE, VARCHAR 100)

Courses (10 rows)
course_id (PK), course_name, dept_id (FK, can be NULL)

Enrollments (20 rows after delete)
enrollment_id (PK), student_id (FK), course_id (FK), enrollment_date, status (Default 'Active')
UNIQUE(student_id, course_id)

 Real Data in Project

Departments:
1. Computer Science – Calicut
2. Commerce – Kannur
3. Mathematics – Kochi
4. Management – Thrissur
5. Statistics – Calicut
6. Economics – Kozhikode

Courses:
Python, SQL, Data Analytics (Dept 1) | Accounting, Business Studies (Dept 2) | Calculus (Dept 3) | Marketing (Dept 4) | Statistics (Dept 5) | Economics (Dept 6) | Physics (No Dept – NULL)

Students – After Updates:
Total: 17 students | Overall Average: 78.41 | Highest: 95 (Diya) | Lowest: 45 (Akhil)

Top 5 Students:
1. Diya – 95 – Statistics
2. Meera – 92 – Computer Science
3. Sameer – 91 – Computer Science
4. Amaya – 89 – Statistics
5. Sneha – 88 – Computer Science

## What I Did

### Part 1 – Data Manipulation
1. Arjun: Calicut → Wayanad
2. Fahad: 55 → 72
3. Rahul – Data Analytics → Completed (0 rows affected – Rahul has no enrollment for that course in data)
4. Deleted enrollment_id 321 (Isha – Data Analytics)
5. Added: 117, Adithya, 22, Male, Kannur, 86, Dept 1

### Part 2 – Table Structure
6. `ADD email VARCHAR(100)` to Students
7. `MODIFY age TINYINT`
8. `RENAME COLUMN location TO Campus_location` in Departments
9. `ADD UNIQUE(email)`
10. `CREATE TABLE Student_Backup AS SELECT * FROM Students`

### Part 3 – Analysis Results
11. Marks > 75 → 11 students
12. Female + Marks > 80 → 6 students: Meera (92), Sneha (88), Diya (95), Riya (81), Amaya (89), Isha (84)
13. Average by Department:
    - Dept 1 CS – 88.40
    - Dept 2 Commerce – 77.50
    - Dept 3 Maths – 58.50
    - Dept 4 Management – 67.50
    - Dept 5 Statistics – 92.00
    - Dept 6 Economics – 72.50
14. Average > 75 → Dept 1, 2, 5
15. Students sorted by marks DESC – Diya on top
16. Student + Dept Name – INNER JOIN
17. All Depts + All Courses – FULL OUTER JOIN using LEFT JOIN UNION RIGHT JOIN – shows Physics with NULL dept
18. Above overall average (78.41) → 9 students: Arjun, Meera, Sneha, Diya, Riya, Amaya, Sameer, Isha, Adithya
19. Students in departments offering courses → All 17 (all depts have courses)

### Part 4 – Maintenance
20. `TRUNCATE TABLE Student_Backup`
21. `DROP TABLE Student_Backup`

##  Functions Used

 Aggregate Functions:
- `AVG()` – To find average marks per department and overall average

 Other Functions:
- `SELECT`, `WHERE` – To filter students
- `GROUP BY` + `HAVING` – To group by department and filter averages
- `ORDER BY DESC` – To sort by highest marks
- `IN` – For multi-row subquery
- `JOIN` – INNER, LEFT, RIGHT JOIN to combine tables

 DDL / DML Commands:
- `ALTER TABLE`, `MODIFY`, `RENAME COLUMN`, `ADD`
- `INSERT`, `UPDATE`, `DELETE`, `TRUNCATE`, `DROP`
