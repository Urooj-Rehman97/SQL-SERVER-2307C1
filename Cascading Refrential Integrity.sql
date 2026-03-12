USE first;

CREATE TABLE Customer(Cus_id INT PRIMARY KEY IDENTITY, Cus_Name VARCHAR(255) NOT NULL);
INSERT INTO Customer(Cus_Name) VALUES('Hamza'),
                                     ('ALqamah'),
									 ('Hannan');

CREATE TABLE Orders(Order_id INT PRIMARY KEY IDENTITY(121,1), Order_Name VARCHAR(255), Quantity INT NOT NULL, Cus_id INT FOREIGN KEY REFERENCES Customer(Cus_id));

INSERT INTO Orders(Order_Name, Quantity, Cus_id) VALUES('Abc', 5, 1),
                                                       ('XYZ', 1, 1),
													   ('Abc', 5, 2),
													   ('PQR', 5, 3),
													   ('MNO', 2, 1);


-- CASCADE
CREATE TABLE Customer(Cus_id INT PRIMARY KEY IDENTITY, Cus_Name VARCHAR(255) NOT NULL);
INSERT INTO Customer(Cus_Name) VALUES('Hamza'),
                                     ('ALqamah'),
									 ('Hannan');

CREATE TABLE Orders(Order_id INT PRIMARY KEY IDENTITY(121,1), Order_Name VARCHAR(255), Quantity INT NOT NULL, Cus_id INT FOREIGN KEY REFERENCES Customer(Cus_id) 
ON DELETE CASCADE 
ON UPDATE CASCADE);

INSERT INTO Orders(Order_Name, Quantity, Cus_id) VALUES('Abc', 5, 1),
                                                       ('XYZ', 1, 1),
													   ('Abc', 5, 2),
													   ('PQR', 5, 3),
													   ('MNO', 2, 1);

--SET NULL
CREATE TABLE Customer(Cus_id INT PRIMARY KEY IDENTITY, Cus_Name VARCHAR(255) NOT NULL);
INSERT INTO Customer(Cus_Name) VALUES('Hamza'),
                                     ('ALqamah'),
									 ('Hannan');

CREATE TABLE Orders(Order_id INT PRIMARY KEY IDENTITY(121,1), Order_Name VARCHAR(255), Quantity INT NOT NULL, Cus_id INT FOREIGN KEY REFERENCES Customer(Cus_id) 
ON DELETE SET NULL 
ON UPDATE SET NULL);

INSERT INTO Orders(Order_Name, Quantity, Cus_id) VALUES('Abc', 5, 1),
                                                       ('XYZ', 1, 1),
													   ('Abc', 5, 2),
													   ('PQR', 5, 3),
													   ('MNO', 2, 1);


-- SET DEFAULT
CREATE TABLE Customer(Cus_id INT PRIMARY KEY IDENTITY, Cus_Name VARCHAR(255) NOT NULL);
INSERT INTO Customer(Cus_Name) VALUES('Hamza'),
                                     ('ALqamah'),
									 ('Hannan');

CREATE TABLE Orders(Order_id INT PRIMARY KEY IDENTITY(121,1), Order_Name VARCHAR(255), Quantity INT NOT NULL, Cus_id INT FOREIGN KEY REFERENCES  Customer(Cus_id) 
ON DELETE SET DEFAULT 
ON UPDATE SET DEFAULT);

INSERT INTO Orders(Order_Name, Quantity, Cus_id) VALUES('Abc', 5, 1),
                                                       ('XYZ', 1, 1),
													   ('Abc', 5, 2),
													   ('PQR', 5, 3),
													   ('MNO', 2, 1);

SELECT * FROM Customer;
SELECT * FROM Orders;

DELETE FROM Customer WHERE Cus_id = 1;

DROP TABLE Orders;
DROP TABLE Customer;

