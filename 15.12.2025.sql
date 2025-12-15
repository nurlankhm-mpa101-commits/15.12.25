CREATE DATABASE MPA101DB;
USE MPA101DB;

CREATE TABLE Departments (
    Id INT PRIMARY KEY,
    Name VARCHAR(255) NOT NULL UNIQUE
);

CREATE TABLE Employees (
    Id INT PRIMARY KEY,
    Fullname VARCHAR(255) NOT NULL,
    Age INT NOT NULL CHECK (Age >= 0),
    Email VARCHAR(255) NOT NULL UNIQUE,
    Salary DECIMAL(10,2) NOT NULL CHECK (Salary BETWEEN 300 AND 2000)
);

INSERT INTO Employees (Fullname, Age, Email, Salary)
VALUES
('Ali Mammadov', 25, 'ali@mail.com', 800.50),
('Leyla Aliyeva', 30, 'leyla@mail.com', 1200.75),
('Rashad Hasanov', 28, 'rashad@mail.com', 1500.00);

SELECT * FROM Employees;

UPDATE Employees
SET Salary = 1800.00
WHERE Id = 1;
