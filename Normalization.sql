-- Create database
CREATE DATABASE normalization;
USE normalization;

-- Step 0: Unnormalized table
CREATE TABLE student_data_unnormalized (
    student_id INT,
    student_name VARCHAR(50),
    course1 VARCHAR(50),
    course2 VARCHAR(50),
    course3 VARCHAR(50),
    department VARCHAR(50),
    advisor VARCHAR(50)
);

INSERT INTO student_data_unnormalized VALUES
(101,'ravi','python','java','dbms','ece','sowmya'),
(102,'arjun','c','c++','os','cse','kiran'),
(103,'meena','python','ml','ai','ece','sneha'),
(104,'rahul','java','spring','hibernate','cse','anita'),
(105,'divya','html','css','javascript','ece','priya'),
(106,'karthik','sql','dbms','plsql','cse','ramesh'),
(107,'suresh','python','django','flask','cse','anil'),
(108,'latha','c','data structures','algorithms','ece','kavitha');

-- Step 1: Convert to 1NF (atomic values, no repeating groups)
CREATE TABLE student_data_1nf (
    student_id INT,
    student_name VARCHAR(50),
    course VARCHAR(50),
    department VARCHAR(50),
    advisor VARCHAR(50)
);

INSERT INTO student_data_1nf (student_id, student_name, course, department, advisor)
SELECT student_id, student_name, course1, department, advisor FROM student_data_unnormalized
UNION ALL
SELECT student_id, student_name, course2, department, advisor FROM student_data_unnormalized
UNION ALL
SELECT student_id, student_name, course3, department, advisor FROM student_data_unnormalized;

-- Step 2: Convert to 2NF (remove partial dependency)
-- Split into Students and Enrollment tables
CREATE TABLE student_data_2nf_students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    department VARCHAR(50),
    advisor VARCHAR(50)
);

INSERT INTO student_data_2nf_students
SELECT DISTINCT student_id, student_name, department, advisor
FROM student_data_1nf;

CREATE TABLE student_data_2nf_enrollment (
    student_id INT,
    course VARCHAR(50),
    FOREIGN KEY (student_id) REFERENCES student_data_2nf_students(student_id)
);

INSERT INTO student_data_2nf_enrollment (student_id, course)
SELECT student_id, course
FROM student_data_1nf;

-- Step 3: Convert to 3NF (remove transitive dependency)
-- Separate Departments and Advisors
CREATE TABLE department_3nf (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(50) UNIQUE
);

INSERT INTO department_3nf (department_name)
SELECT DISTINCT department FROM student_data_2nf_students;

CREATE TABLE advisor_3nf (
    advisor_id INT PRIMARY KEY AUTO_INCREMENT,
    advisor_name VARCHAR(50),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES department_3nf(department_id)
);

INSERT INTO advisor_3nf (advisor_name, department_id)
SELECT DISTINCT advisor, d.department_id
FROM student_data_2nf_students s
JOIN department_3nf d
  ON s.department = d.department_name;

CREATE TABLE student_data_3nf_students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES department_3nf(department_id)
);

INSERT INTO student_data_3nf_students (student_id, student_name, department_id)
SELECT s.student_id, s.student_name, d.department_id
FROM student_data_2nf_students s
JOIN department_3nf d
  ON s.department = d.department_name;

-- Final check
SELECT * FROM student_data_unnormalized;
SELECT * FROM student_data_1nf;
SELECT * FROM student_data_2nf_students;
SELECT * FROM student_data_2nf_enrollment;
SELECT * FROM department_3nf;
SELECT * FROM advisor_3nf;
SELECT * FROM student_data_3nf_students;

