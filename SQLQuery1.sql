CREATE DATABASE first;
USE first;
CREATE TABLE student(Std_id INT PRIMARY KEY IDENTITY(1,1), Std_Name VARCHAR(50) NOT NULL, Std_email VARCHAR(50) UNIQUE );
INSERT INTO student(Std_name, Std_email)
VALUES('Shazil', 'shahzil@gmail.com'),
      ('ANS','ans@gmail.com');
SELECT * FROM student;

CREATE TABLE employee(Emp_id INT PRIMARY KEY IDENTITY(21,2), Emp_Name VARCHAR(100) NOT NULL);
INSERT INTO employee(Emp_Name)
VALUES('Hamza'),
      ('ALi'),
	  ('Ammad');

SELECT * FROM employee;
SELECT * FROM employee WHERE Emp_id = 25;

--LIKE OPerator

SELECT * FROM student WHERE Std_name LIKE 'a%';

SELECT * FROM student WHERE Std_name LIKE '%a';

SELECT * FROM student WHERE Std_name LIKE '_a%';

SELECT * FROM student WHERE Std_name LIKE 'a%a';

--BETWEEN Operator

SELECT * FROM student WHERE Std_id BETWEEN 2 AND 5;

--IN Operator

SELECT * FROM student WHERE Std_id IN(3,6,9);


