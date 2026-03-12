--stored procedure without parameter
USE sql_lecture;
CREATE TABLE employees(Emp_id INT PRIMARY KEY IDENTITY(1,1), Emp_Name VARCHAR(255), Email VARCHAR(255) UNIQUE, Gender VARCHAR(255));
INSERT INTO employees(Emp_Name, Email, Gender) VALUES('Hannan', 'hannan@gmail.com','Male'),
                                                     ('Basit', 'basit@gmail.com','Male'),
													 ('Neelam', 'neelam@gmail.com','Female'),
													 ('Saba', 'saba@gmail.com','Female');


USE sql_lec;
Create PROCEDURE spGetEmp
as
begin
SELECT Emp_Name, Gender FROM employees;
end

--Alter procedure

ALTER PROCEDURE spGetEmp
as
begin
SELECT Emp_Name, Gender FROM staff WHERE Emp_id IN(2,4);
end
execute spGetEmp;
spGetEmp;


--System Stored Procedure

--Rename database
sp_renamedb 'sql_lecture','sql_lec';

--Rename Table
sp_rename 'department', 'depart';

--show stored procedure content
sp_helpText spGetEmp;

SELECT * FROM staff;

CREATE PROCEDURE find
@id int
as
begin
SELECT * FROM staff WHERE Emp_id = @id;
end

find 3;

INSERT INTO staff(Emp_Name, Email, Gender) VALUES('Shumaila', 'shumaila@gmail.com', 'Female'),
                                                 ('Ali Shan', 'ali@gmail.com', 'Male'),
												 ('Sami', 'sami@gmail.com', 'Male'),
												 ('Humna', 'humna@gmail.com', 'Female'),
												 ('Ariba', 'ariba@gmail.com', 'Female'),
												 ('Taha', 'taha@gmail.com', 'Female');

-- BETWEEN OPERATOR
SELECT * FROM staff WHERE Emp_id BETWEEN 2 AND 6;

--TOP OPERATOR
SELECT TOP 5 Emp_Name FROM staff;
SELECT TOP 5 * FROM staff;

--PERCENT OPERATOR
SELECT TOP 30 PERCENT * FROM staff;