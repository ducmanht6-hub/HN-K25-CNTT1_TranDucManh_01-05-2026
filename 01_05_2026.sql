DROP DATABASE IF EXISTS class_db;

CREATE DATABASE class_db;
USE class_db;

CREATE TABLE teachers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    salary DECIMAL(10,2) CHECK (salary >= 0)
);

CREATE TABLE courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    teacher_id INT,
    credits INT CHECK (credits > 0),
    tuition_fee DECIMAL(10,2) CHECK (tuition_fee >= 0),
    FOREIGN KEY (teacher_id) REFERENCES teachers(id)
);

CREATE TABLE students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    gender ENUM('Male', 'Female', 'Other')
);

CREATE TABLE enrollments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    date DATE,
    score DECIMAL(4,2),
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);

INSERT INTO teachers (full_name, salary) VALUES
('Nguyen Van A - IT', 1000),
('Tran Thi B - Business', 1200),
('Le Van C - IT', 1100);

INSERT INTO courses (course_name, teacher_id, credits, tuition_fee) VALUES
('SQL Basics', 1, 3, 300),
('Advanced Java', 1, 4, 500),
('Business Management', 2, 3, 400),
('Marketing 101', 2, 2, 250),
('Data Structures', 3, 4, 450),
('Unassigned Course', NULL, 3, 200);

INSERT INTO students (full_name, date_of_birth, gender) VALUES
('Student 1', '2000-01-01', 'Male'),
('Student 2', '2000-02-02', 'Female'),
('Student 3', '2000-03-03', 'Male'),
('Student 4', '2000-04-04', 'Female'),
('Student 5', '2000-05-05', 'Male'),
('Student 6', '2000-06-06', 'Female'),
('Student 7', '2000-07-07', 'Male'),
('Student 8', '2000-08-08', 'Female'),
('Student 9', '2000-09-09', 'Male'),
('Student 10', '2000-10-10', 'Female');

INSERT INTO enrollments (student_id, course_id, date, score) VALUES
(1,1,'2025-01-01',8.5),
(2,1,'2025-01-02',7.0),
(3,2,'2025-01-03',9.0),
(4,2,'2025-01-04',NULL),
(5,3,'2025-01-05',6.5),
(6,3,'2025-01-06',7.5),
(7,4,'2025-01-07',8.0),
(8,4,'2025-01-08',NULL),
(9,5,'2025-01-09',9.5),
(10,5,'2025-01-10',8.0),
(1,2,'2025-01-11',7.5),
(2,3,'2025-01-12',6.0),
(3,4,'2025-01-13',8.5),
(4,5,'2025-01-14',7.0),
(5,1,'2025-01-15',8.0);

UPDATE teachers
SET salary = salary * 1.10
WHERE full_name LIKE '%IT%';

ALTER TABLE teachers ADD department VARCHAR(50);

UPDATE teachers
SET salary = salary * 1.1
WHERE department = 'IT';