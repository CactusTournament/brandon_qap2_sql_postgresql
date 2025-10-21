-- ============================================
-- Problem 1: University Course Enrollment System
-- ============================================
-- Author: Brandon Maloney
-- Date: 2025-10-21
-- Description: Creates tables, inserts data, and performs required queries
-- ============================================

-- Drop tables if they already exist (for re-runs)
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS professors;
DROP TABLE IF EXISTS students;


-- 1. Create Tables

CREATE TABLE students (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    school_enrollment_date DATE
);

CREATE TABLE professors (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    department VARCHAR(100)
);

CREATE TABLE courses (
    id SERIAL PRIMARY KEY,
    course_name VARCHAR(100),
    course_description TEXT,
    professor_id INT REFERENCES professors(id)
);

CREATE TABLE enrollments (
    student_id INT REFERENCES students(id),
    course_id INT REFERENCES courses(id),
    enrollment_date DATE,
    PRIMARY KEY (student_id, course_id)
);


-- 2. Insert Data

INSERT INTO students (first_name, last_name, email, school_enrollment_date) VALUES
('Alice', 'Johnson', 'alice.johnson@example.com', '2023-09-01'),
('Brian', 'Carter', 'brian.carter@example.com', '2023-09-01'),
('Chloe', 'Nguyen', 'chloe.nguyen@example.com', '2022-09-01'),
('David', 'Smith', 'david.smith@example.com', '2021-09-01'),
('Ella', 'Brown', 'ella.brown@example.com', '2024-09-01');

INSERT INTO professors (first_name, last_name, department) VALUES
('James', 'Anderson', 'Physics'),
('Sophia', 'Miller', 'Mathematics'),
('William', 'Clark', 'Computer Science'),
('Olivia', 'Davis', 'English');

INSERT INTO courses (course_name, course_description, professor_id) VALUES
('Physics 101', 'Introduction to basic physics principles', 1),
('Calculus I', 'Fundamental concepts of calculus', 2),
('Programming Basics', 'Introduction to programming concepts', 3);

INSERT INTO enrollments (student_id, course_id, enrollment_date) VALUES
(1, 1, '2024-01-10'),
(2, 1, '2024-01-11'),
(3, 2, '2024-01-12'),
(4, 3, '2024-01-13'),
(5, 3, '2024-01-14');


-- 3. Queries

-- a) Retrieve full names of all students enrolled in “Physics 101”
SELECT CONCAT(s.first_name, ' ', s.last_name) AS full_name
FROM students s
JOIN enrollments e ON s.id = e.student_id
JOIN courses c ON e.course_id = c.id
WHERE c.course_name = 'Physics 101';

-- b) Retrieve list of all courses with professor’s full name
SELECT 
    c.course_name,
    CONCAT(p.first_name, ' ', p.last_name) AS professor_full_name
FROM courses c
JOIN professors p ON c.professor_id = p.id;

-- c) Retrieve all courses that have students enrolled
SELECT DISTINCT c.course_name
FROM courses c
JOIN enrollments e ON c.id = e.course_id;


-- 4. Update Data

-- Update one student's email
UPDATE students
SET email = 'alice.newemail@example.com'
WHERE id = 1;


-- 5. Delete Data

-- Remove a student (Brian Carter) from Physics 101
DELETE FROM enrollments
WHERE student_id = 2 AND course_id = 1;
