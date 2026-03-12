CREATE DATABASE sql_lecture;
CREATE TABLE employees(Emp_id INT PRIMARY KEY IDENTITY(1,1), Emp_Name VARCHAR(255), Email VARCHAR(255) UNIQUE, Gender VARCHAR(255));
INSERT INTO employees(Emp_Name, Email, Gender) VALUES('Hannan', 'hannan@gmail.com','Male'),
                                                     ('Basit', 'basit@gmail.com','Male'),
													 ('Neelam', 'neelam@gmail.com','Female'),
													 ('Saba', 'saba@gmail.com','Female');

CREATE TABLE department(Dept_id INT PRIMARY KEY IDENTITY(1,1), Dept_Name VARCHAR(255), Emp_id INT FOREIGN KEY REFERENCES employees(Emp_id));
INSERT INTO department(Dept_Name, Emp_id) VALUES('Admin',1),
                                                 ('Admin',2),
												 ('Development',4),
												 ('Academics',3);

SELECT * FROM employees;
SELECT * FROM department;

-- SCALAR SubQuery and Standalone

SELECT Emp_Name FROM employees WHERE Emp_id = (SELECT Emp_id FROM department WHERE Dept_id = 2); 

-- Multivalued SubQuery and Co-related
SELECT * FROM employees WHERE Emp_id IN (SELECT Emp_id FROM employees Where Gender = 'Male');

