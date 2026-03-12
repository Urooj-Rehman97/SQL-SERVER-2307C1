USE sql_lec;
ALTER TABLE staff ADD Salary INT;
SELECT * FROM staff;
UPDATE staff SET Salary = 45000 WHERE Emp_id IN (1,4,8);
UPDATE staff SET Salary = 50000 WHERE Emp_id IN (6,2);
UPDATE staff SET Salary = 30000 WHERE Emp_id IN (3,10);
UPDATE staff SET Salary = 60000 WHERE Emp_id IN (5,7,9);

-- AGGREGIATE FUNCTIONS--

SELECT COUNT(Emp_Name) AS NO_of_Emp FROM staff;
SELECT SUM(Salary) FROM staff;
SELECT MAX(Salary) FROM staff;
SELECT MIN(Salary) FROM staff;
SELECT AVG(Salary) FROM staff;

--User-defined functions
--Scalar function without parameter

CREATE FUNCTION msg()
returns varchar(255)
as
begin
  return 'Hello World'
end

SELECT dbo.msg();

--Scalar function with single parameter

CREATE FUNCTION display(@num INT)
returns INT
as
begin
return @num + @num
end

SELECT dbo.display(5);

--Scalar Functions with Multiple Parameters

CREATE FUNCTION addition(@num1 INT, @num2 INT)
returns INT
as
begin
return @num1 + @num2
end

SELECT dbo.addition(5,8);

--Scalar Functions with If 
CREATE FUNCTION check_age(@age int)
returns VARCHAR(255)
begin
    declare @msg varchar(255)
    if(@age >=18)
	begin
	SET @msg = 'You are eligible for vote'
	end
	else
	begin
	SET @msg = 'You are not eligible for vote'
	end

	return @msg
end

SELECT dbo.check_age(12)
SELECT dbo.check_age(21)

--INline Table Valued functions
SELECT * FROM staff;

CREATE FUNCTION getstaff()
returns TABLE
as
return (SELECT * FROM staff)

--ALTER FUNCTION
ALTER FUNCTION getstaff()
returns TABLE
as
return (SELECT * FROM staff WHERE Gender = 'Male' AND Salary = 45000)

--call inline table valued function

SELECT * FROM getstaff()

--Multi Statement table Valued function

ALTER FUNCTION fn_getemployees(@gender VARCHAR(100))
returns @mytable TABLE(Emp_Name VARCHAR(255), Email VARCHAR(255), Salary INT)
as
begin
INSERT INTO @myTable
SELECT Emp_Name, Email, Salary FROM staff WHERE Salary IN(45000, 50000, 35000) AND Gender = @gender
return 
end

SELECT * FROM fn_getemployees('Male')






