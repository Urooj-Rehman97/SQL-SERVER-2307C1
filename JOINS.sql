USE first;
CREATE TABLE courses(Course_id INT PRIMARY KEY IDENTITY(1,1), Course_name VARCHAR(255) UNIQUE);
INSERT INTO courses(Course_name) VALUES('Angular'),
                                       ('SQL SERVER'),
									   ('C#'),
									   ('ASP.NET');
SELECT * FROM courses;	
SELECT * FROM student;

ALTER TABLE student ADD Std_course_id INT FOREIGN KEY REFERENCES courses(Course_id);  
UPDATE student SET Std_course_id = 1 WHERE Std_id IN (2,5,9,4);
UPDATE student SET Std_course_id = 2 WHERE Std_id IN (1,7);
UPDATE student SET Std_course_id = 3 WHERE Std_id IN (6,8);
UPDATE student SET Std_course_id = 2 WHERE Std_id = 3;

--JOINS
SELECT Std_Name, Std_email, Course_name FROM student INNER JOIN courses ON student.Std_course_id = courses.Course_id;

Create Table faculty(Faculty_id INT PRIMARY KEY IDENTITY(1,1), Faculty_name VARCHAR(255) NOT NULL);
INSERT INTO faculty(Faculty_name) VALUES('Urooj Rehman'),
                                        ('Neelam Malik'),
										('Shumaila Sohaib');
SELECT * FROM faculty;
ALTER TABLE student ADD Faculty_id INT FOREIGN KEY REFERENCES faculty(Faculty_id);  
UPDATE student SET Faculty_id = 1 WHERE Std_id IN (3,5,9);
UPDATE student SET Faculty_id = 2 WHERE Std_id IN (1,6,8);
UPDATE student SET Faculty_id = 3 WHERE Std_id IN (2,4,7);

--JOIN 3 Tables

SELECT * FROM Student INNER JOIN courses ON student.Std_course_id = courses.Course_id INNER JOIN faculty ON student.Faculty_id = faculty.Faculty_id;


SELECT S.Std_Name, C.Course_name, F.faculty_name FROM Student as S INNER JOIN courses as C ON S.Std_course_id = C.Course_id INNER JOIN faculty F ON S.Faculty_id = F.Faculty_id;

DELETE FROM faculty WHERE Faculty_id = 1;

DROP TABLE student;
DROP TABLE courses;

SELECT S.Std_Name, C.Course_name, F.Faculty_name FROM student as S INNER JOIN courses as C ON S.Std_course_id = C.Course_id INNER JOIN faculty as F ON S.Faculty_id = F.Faculty_id;
_







