--Department Table.

CREATE TABLE Department (
    Num_S INT PRIMARY KEY,             
    Dept_Name VARCHAR(255) NOT NULL,   
    Location VARCHAR(255)               
);

--Emplyee Table.
CREATE TABLE Employees (
    Num_E INT PRIMARY KEY,              
    Name VARCHAR(255) NOT NULL,         
    Position VARCHAR(255) NOT NULL,     
    Salary DECIMAL(10, 2) CHECK (Salary >= 0),
    Department_Num_S INT
);

--Project Tsble
CREATE TABLE Project (
    Project_ID INT PRIMARY KEY,         
    Project_Name VARCHAR(255) NOT NULL,
    Budget DECIMAL(12, 2) CHECK (Budget >= 0),
    Department_Num_S INT
);

--Employee project TABLE
CREATE TABLE EM_Project (
    Project_ID INT PRIMARY KEY,        
    Project_Name VARCHAR(255) NOT NULL, 
    Budget DECIMAL(12, 2) CHECK (Budget >= 0),
    Department_Num_S INT
);