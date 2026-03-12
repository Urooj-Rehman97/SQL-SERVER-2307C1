SELECT * FROM staff;

CREATE TABLE students(Std_id INT PRIMARY KEY IDENTITY(121,1), Std_Name VARCHAR(255), Std_Email VARCHAR(255), Address VARCHAR(255));
INSERT INTO students(Std_Name, Std_Email, Address) VALUES('Marhamat', 'marhamat@gmail.com', 'Karachi');
SELECT * FROM students;

--Triggers
--INSERT TRIGGER
CREATE TRIGGER insert_message
ON students
AFTER INSERT
AS
PRINT 'Data INserted Successfully'
GO

INSERT INTO students(Std_Name, Std_Email, Address) VALUES('Abdul Rehman', 'abdulrehman@gmail.com', 'Karachi');

--Trigger
CREATE TRIGGER inc_salary
ON staff
AFTER INSERT
AS
BEGIN
DECLARE @salary INT
SET @salary = Salary+500;
END

--UPDATE Trigger
CREATE TRIGGER update_message
ON students 
AFTER UPDATE
AS
PRINT 'Data Updated successfully.....'
GO

UPDATE students SET Std_Email = 'a_rehman@gmail.com' WHERE Std_id = 2;


