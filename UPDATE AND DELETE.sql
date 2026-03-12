USE first;

SELECT * FROM Employee;
SELECT * FROM student;

--UPDATE COMMANDS
UPDATE student SET Std_email = 'abc12@gmail.com' WHERE Std_id = 6;

--DELETE Command

DELETE FROM student WHERE Std_id = 10;

--TRUNCATE Command
TRUNCATE TABLE employee;