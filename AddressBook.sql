
-- UC1 : Create Database
CREATE DATABASE AddrBookDB;
USE AddrBookDB;

-- UC2 : Create Person Table
CREATE TABLE person (
    pid INT IDENTITY(1,1) PRIMARY KEY,
    fn VARCHAR(20),
    ln VARCHAR(20),
    addr VARCHAR(50),
    city VARCHAR(20),
    state VARCHAR(20),
    zip VARCHAR(10),
    phone VARCHAR(15),
    email VARCHAR(30),
    ab_name VARCHAR(20),
    ab_type VARCHAR(20)
);

-- UC3 : Insert Contacts
INSERT INTO person
(fn, ln, addr, city, state, zip, phone, email, ab_name, ab_type)
VALUES
('Amit','Sharma','MG Road','Delhi','Delhi','110001','9876543210','amit@gmail.com','MyBook','Family'),
('Ravi','Kumar','Park St','Kolkata','WB','700001','9123456780','ravi@gmail.com','MyBook','Friend'),
('Neha','Singh','Link Rd','Mumbai','MH','400001','9012345678','neha@gmail.com','OfficeBook','Profession');

-- UC4 : Edit Contact using Name
UPDATE person
SET phone = '9999999999'
WHERE fn = 'Amit';

-- UC5 : Delete Contact using Name
DELETE FROM person
WHERE fn = 'Ravi';

-- UC6 : Retrieve Person by City or State
SELECT * FROM person
WHERE city = 'Delhi' OR state = 'MH';

-- UC7 : Count by City and State
SELECT city, COUNT(*) AS total FROM person GROUP BY city;
SELECT state, COUNT(*) AS total FROM person GROUP BY state;

-- UC8 : Sort Alphabetically by Name for City
SELECT * FROM person
WHERE city = 'Delhi'
ORDER BY fn;

-- UC9 : Identify Address Book with Name and Type
SELECT fn, ab_name, ab_type FROM person;

-- UC10 : Count Contacts by Type
SELECT ab_type, COUNT(*) AS total
FROM person
GROUP BY ab_type;

-- UC11 : Add Person to Friend and Family (Multiple Types)
CREATE TABLE person_type (
    pid INT,
    type VARCHAR(20)
);

INSERT INTO person_type VALUES (1,'Friend');
INSERT INTO person_type VALUES (1,'Family');

-- UC12 : ER Diagram (Logical Structure)
-- person (pid, fn, ln, city, state, phone)
-- person_type (pid, type)
-- One person can have multiple types

-- UC13 : Retrieve using New Table Structure
SELECT p.fn, p.city, t.type
FROM person p
JOIN person_type t
ON p.pid = t.pid;
