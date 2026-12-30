CREATE DATABASE EmployeeDB;
GO

USE EmployeeDB;
GO

CREATE TABLE Employees
(
    EmployeeId INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeName VARCHAR(100) NOT NULL,
    Department VARCHAR(50) NOT NULL,
    Salary DECIMAL(10,2) CHECK (Salary > 0),
    City VARCHAR(50),
    JoiningDate DATE,
    IsActive BIT DEFAULT 1
);
GO

INSERT INTO Employees (EmployeeName, Department, Salary, City, JoiningDate)
VALUES
('Rahul', 'IT', 55000, 'Hyderabad', '2023-01-15'),
('Priya', 'HR', 45000, 'Bangalore', '2022-06-10'),
('Ahmed', 'IT', 75000, 'Chennai', '2021-03-20'),
('Sneha', 'Finance', 65000, 'Hyderabad', '2023-08-12'),
('Arjun', 'Sales', 35000, 'Mumbai', '2024-02-18'),
('Ayesha', 'HR', 50000, 'Chennai', '2022-11-25'),
('Kiran', 'IT', 90000, 'Bangalore', '2020-05-14'),
('Divya', 'Finance', 70000, 'Mumbai', '2021-09-30'),
('Rohit', 'Sales', 40000, 'Hyderabad', '2024-01-10'),
('Neha', 'IT', 60000, 'Pune', '2023-07-22');
GO

SELECT * FROM Employees;
GO
