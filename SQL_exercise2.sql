CREATE DATABASE university_db;
USE university_db;


CREATE TABLE lecturers (
	lecturer_id INT NOT NULL AUTO_INCREMENT,
	name VARCHAR(50),
	department VARCHAR(50),
	email VARCHAR (50),
    PRIMARY KEY (lecturer_id)
);



INSERT INTO lecturers (name, department, email)
values('Dr. Alice Smith', 'Mathematics', 'alice.smith@university.com'),
	  ('Prof. Bob Johnson', 'Physics', 'bob.johnson@university.com'),
	  ('Dr. Charlie Brown', 'Computer Science', 'charlie.brown@university.com');
      
      
ALTER TABLE lecturers
ADD office_location VARCHAR(50);



UPDATE lecturers
SET office_location = "Room 101"
WHERE lecturer_id = 1;

UPDATE lecturers
SET office_location = "Room 202"
WHERE lecturer_id = 2;

UPDATE lecturers
SET office_location = "Room 303"
WHERE lecturer_id = 3;



ALTER TABLE lecturers
ALTER COLUMN department SET DEFAULT 'General';



INSERT INTO lecturers(name,department,email,office_location)
values('Dr. Emily Green',"Physics" ,'emily.green@university.com', 'Room 404');



INSERT INTO lecturers(name, department,email, office_location)
values("Xabi Alosnso",DEFAULT,"alonso@engineering.com","Room 505");



INSERT INTO lecturers(name, department,email, office_location)
values("Dr. Rassie Erasmus","Mathematics","springbok@engineering.com","Room 707");



UPDATE lecturers
SET department = 'Engineering'
WHERE email LIKE '%@engineering.com'
AND lecturer_id > 0;



UPDATE lecturers
SET department = 'Science'
WHERE name LIKE '%Dr.%'
AND lecturer_id > 0;


DELETE FROM lecturers
WHERE name LIKE "%Prof. Bob Johnson%"
AND lecturer_id > 0;



SELECT * FROM lecturers
ORDER BY lecturer_id;



ALTER TABLE lecturers
ADD phone_number VARCHAR(15);


UPDATE lecturers
SET phone_number = "123-456-7890"
WHERE lecturer_id = 1;


UPDATE lecturers
SET phone_number = "987-654-3210"
WHERE lecturer_id = 3;