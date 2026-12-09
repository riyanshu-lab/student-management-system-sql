-- Student Management System (MySQL)
-- Beginner-friendly SQL project

CREATE DATABASE IF NOT EXISTS student_management;
USE student_management;

-- 1. Create tables
CREATE TABLE IF NOT EXISTS students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    city VARCHAR(50),
    admission_date DATE
);

CREATE TABLE IF NOT EXISTS courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    fees DECIMAL(10,2) NOT NULL
);

CREATE TABLE IF NOT EXISTS enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

CREATE TABLE IF NOT EXISTS marks (
    mark_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    subject VARCHAR(60) NOT NULL,
    score INT NOT NULL,
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

-- 2. Insert sample data
INSERT INTO students (full_name, email, phone, city, admission_date) VALUES
('Aarav Sharma', 'aarav@example.com', '9876500001', 'Kolkata', '2025-07-10'),
('Diya Das', 'diya@example.com', '9876500002', 'Howrah', '2025-07-12'),
('Rohan Kumar', 'rohan@example.com', '9876500003', 'Kolkata', '2025-07-15'),
('Meera Singh', 'meera@example.com', '9876500004', 'Durgapur', '2025-07-18'),
('Kabir Roy', 'kabir@example.com', '9876500005', 'Siliguri', '2025-07-20');

INSERT INTO courses (course_name, fees) VALUES
('Computer Science', 45000.00),
('Data Analytics', 35000.00),
('Web Development', 30000.00);

INSERT INTO enrollments (student_id, course_id, enrollment_date) VALUES
(1, 1, '2025-07-11'),
(2, 2, '2025-07-13'),
(3, 1, '2025-07-16'),
(4, 3, '2025-07-19'),
(5, 2, '2025-07-21'),
(1, 3, '2025-07-22');

INSERT INTO marks (student_id, subject, score) VALUES
(1, 'DBMS', 88), (1, 'Java', 82),
(2, 'DBMS', 91), (2, 'Python', 86),
(3, 'DBMS', 76), (3, 'Java', 80),
(4, 'HTML', 89), (4, 'CSS', 85),
(5, 'Python', 78), (5, 'DBMS', 84);

-- 3. Basic SELECT queries
SELECT * FROM students;
SELECT full_name, city FROM students;
SELECT * FROM students WHERE city = 'Kolkata';
SELECT * FROM students ORDER BY full_name;

-- 4. Aggregate functions
SELECT COUNT(*) AS total_students FROM students;
SELECT AVG(score) AS average_score FROM marks;
SELECT MAX(score) AS highest_score, MIN(score) AS lowest_score FROM marks;
SELECT city, COUNT(*) AS student_count
FROM students
GROUP BY city;

-- 5. JOIN queries
SELECT s.full_name, c.course_name, e.enrollment_date
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id;

SELECT s.full_name, m.subject, m.score
FROM students s
JOIN marks m ON s.student_id = m.student_id
ORDER BY s.full_name;

-- 6. Subquery: students scoring above the overall average
SELECT DISTINCT s.full_name
FROM students s
JOIN marks m ON s.student_id = m.student_id
WHERE m.score > (SELECT AVG(score) FROM marks);

-- 7. UPDATE and DELETE examples
-- Run these examples separately if you want to change sample data:
-- UPDATE students SET city = 'Kolkata' WHERE student_id = 4;
-- DELETE FROM enrollments WHERE enrollment_id = 6;

-- 8. Useful report: average score per student
SELECT s.full_name, ROUND(AVG(m.score), 2) AS average_score
FROM students s
JOIN marks m ON s.student_id = m.student_id
GROUP BY s.student_id, s.full_name
ORDER BY average_score DESC;
