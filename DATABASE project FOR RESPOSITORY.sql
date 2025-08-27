CREATE DATABASE UniversityDB;
USE UniversityDB;
CREATE TABLE department(
dept_id INT PRIMARY KEY,
dept_name VARCHAR(40),
duration VARCHAR(20)
);
CREATE TABLE student(
s_id INT PRIMARY KEY,
name VARCHAR(20),
email VARCHAR(30),
semester INT not null,
dept_id INT,
FOREIGN KEY (dept_id) REFERENCES department(dept_id)
ON UPDATE CASCADE
ON DELETE CASCADE 
);
CREATE TABLE teachers(
t_id INT PRIMARY KEY,
name VARCHAR(30) NOT NULL,
email VARCHAR(30),
salary INT,
dept_id INT
FOREIGN KEY (dept_id) REFERENCES department(dept_id)
ON UPDATE CASCADE
ON DELETE CASCADE
);
CREATE TABLE courses(
course_id INT PRIMARY KEY,
course_name varchar(50),
credit_hours INT,
dept_id INT
FOREIGN KEY (dept_id) REFERENCES department(dept_id)
ON UPDATE CASCADE
ON DELETE CASCADE
);
INSERT INTO department(dept_id,dept_name,duration) VALUES 
(101,'BSCS','4 Years'),
(102,'BSIT','5 Years'),
(103,'BS Economy','4 Years'
);
INSERT INTO student(s_id,name,email,semester,dept_id) VALUES 
(001,'Ali','ali@gmail.com',1,101),
(002,'Hamza','hamza@gmail.com',3,102),
(003,'Ali','ali@gmail.com',5,101),
(004,'ibrahim','ibrahim@gmail.com',2,103),
(005,'hasnain','hasnain@gmail.com',6,101),
(006,'Fatima','ali@gmail.com',5,102),
(007,'bilal','ali@gmail.com',1,103),
(008,'mahnoor','ali@gmail.com',2,102),
(009,'zulqarnain','ali@gmail.com',3,103),
(010,'Arshad mueen','arshad@gmail.com',4,101),
(011,'qirat ul aein','qiratulaein@gmail.com',8,102),
(012,'Ahmed','ahmed@gmail.com',9,102);

INSERT INTO teachers(t_id,name,email,salary,dept_id) VALUES
(1201,'Muhamad Saim','saim@gmail.com',50000,101),
(1202,'Muhamad Faizan','Faizan@gmail.com',60000,103),
(1203,'Muhamad yususf','yususf@gmail.com',90000,102),
(1204,'Noor ul aein','noor@gmail.com',100000,102),
(1205,'Akhter abbas','akhter@gmail.com',80000,103);
INSERT INTO courses(course_id,course_name,credit_hours,dept_id) VALUES
(201,'DBMS',4,101),
(202,'AICT',3,103),
(203,'Applied',3,101),
(204,'Linear',3,102),
(205,'Calculus',3,101);

SELECT * FROM department;
SELECT * FROM student;
SELECT * FROM teachers;
SELECT * FROM courses;
