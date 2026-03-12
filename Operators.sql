use db_2311b3;

CREATE TABLE Users(Id INT PRIMARY KEY IDENTITY(101,1), UserName VARCHAR(100) NOT NULL, Email VARCHAR(100) UNIQUE, Age INT CHECK(Age>18), Address VARCHAR(255) DEFAULT  'Karachi' );
INSERT INTO Users VALUES('Faizan', 'faizan@gmail.com', 22, 'Karachi' ),
                        ('Junaid', 'junaid@gmail.com', 22, 'Islamabad' ),
						('Ukasha', 'ukasha@gmail.com', 20, 'Peshawar' ),
						('Ebad', 'ebad@gmail.com', 21, 'Karachi' ),
						('Asim', 'asim@gmail.com', 20, 'Lahore' ),
						('Umer', 'umer@gmail.com', 19, 'Karachi' );

INSERT INTO Users VALUES('Moazzam', 'moazzam@gmail.com', 21, 'Karachi' );
SELECT * FROM Users;

--AND Operator
SELECT * FROM Users WHERE Age = 21 AND Address = 'Karachi';

--OR Operator
SELECT * FROM Users WHERE Age = 21 OR Address = 'Karachi';

--BETWEEN Operator
SELECT * FROM Users WHERE Age BETWEEN 20 AND 22;
SELECT * FROM Users WHERE Id BETWEEN 103 AND 107;

--LIKE OPerator

SELECT * FROM Users WHERE UserName LIKE  'a%';
SELECT * FROM Users WHERE UserName LIKE  '_a%';
SELECT * FROM Users WHERE UserName LIKE  '%a%';
SELECT * FROM Users WHERE UserName LIKE  '%az%';
SELECT * FROM Users WHERE UserName LIKE  '%a_';
SELECT * FROM Users WHERE UserName LIKE  '%a';

-- IN Operator

SELECT * FROM Users WHERE Age IN (19,21);









