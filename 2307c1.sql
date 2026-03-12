INSERT INTO students(ID, Std_Name, Age, Address)
VALUES("std1240","Hamza Khan",27, "North Nazimbad"),
	  ("std1241","Usama Shahzad",27, "Bufferzone"),
      ("std1242","Ali Shan",27, "North Nazimbad"),
      ("std1243","Arisha",19, "North Nazimbad"),
      ("std1244","Bilal",25, "North Nazimbad"),
      ("std1245","Haris",20, "North Nazimbad"),
      ("std1246","Marhamat",22, "North Nazimbad");
SELECT * FROM students WHERE Std_Name REGEXP 'ar';
SELECT * FROM students WHERE Std_Name REGEXP '^ar';
SELECT * FROM students WHERE Std_Name REGEXP 'ar$';
SELECT * FROM students WHERE Std_Name REGEXP '[ar]';
SELECT * FROM students WHERE Std_Name REGEXP '^[ar]';
SELECT * FROM students WHERE Std_Name REGEXP '[ar]$';
SELECT * FROM students WHERE Std_Name REGEXP 'ar|^ha|[st]';
ALTER TABLE students ADD COLUMN Phone_No INT; 
INSERT INTO students(Phone_No) VALUES(1234567890);
DELETE FROM students WHERE ID="";
UPDATE students SET Phone_No=12345678 WHERE ID="std1230";
ALTER TABLE students RENAME records;
ALTER TABLE records CHANGE ID Enrollment VARCHAR(20);
ALTER TABLE records MODIFY Std_Name VARCHAR(70);
ALTER TABLE records DROP COLUMN Phone_No;
CREATE INDEX Std_Ind ON records(Std_Name);