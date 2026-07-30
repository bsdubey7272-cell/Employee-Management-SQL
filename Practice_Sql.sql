CREATE DATABASE Cognizant;
USE Cognizant;
CREATE TABLE employeedetails(
empid INT PRIMARY KEY,
NaME VARCHAR(50),
MANAGERID INT,
DATEOFJOINING DATE,
CITY VARCHAR(50)
);
INSERT INTO employeedetails
(empid, name, managerid, dateofjoining, city)
VALUES
(1, 'Praful Sharma', 100, '2019-01-31', 'Jhansi'),
(2, 'Manglam Sen', 105, '2023-01-30', 'Kolkata'),
(3, 'Mohit Agarwal', 107, '2022-11-27', 'New Delhi');

CREATE TABLE employeesalary(
empid Int,
Project varchar(20),
salary INT,
Variable Int
);
INSERT INTO employeesalary
(empid,project,salary,variable)
VALUES
(1,'P1',8000,400),
(3,'P2',7000,1000),
(4,'P1',12000,0);
-- Q1 Print all records from the EmployeeDetails table.--
SELECT * FROM employeedetails;
-- Q2 Print the details of the employee whose Employee ID is 1. --
SELECT * FROM employeedetails
WHERE empid=1;

-- Q3 Print the details of all employees whose Manager ID is 100 and whose city is Jhansi --
SELECT * FROM employeedetails
WHERE city="Jhansi" AND managerid=100;
-- Q4. Print all projects available in the EmployeeSalary table. --
SELECT project FROM employeesalary;
-- Q5. Fetch the count of employees working on the P1 project. --
SELECT COUNT(project) from employeesalary
WHERE project='P1';
-- Q6. Write an SQL query to find the maximum, minimum, and average salary of the employees. --
SELECT MAX(salary) as maximum_salary,
			MIN(salary) as minimum_salary,
			AVG(salary) as average_salary
FROM employeesalary;

-- Q7. Write an SQL query to find the Employee IDs whose salary lies in the range of 9000 and 15000. -- 
SELECT empid FROM employeesalary
WHERE salary BETWEEN 9000 AND 15000;
-- Q8. Print all Employee IDs who live in Jhansi city or whose Manager ID is 100. --
SELECT empid FROM employeedetails
WHERE city='Jhansi' OR managerid=100;
-- Q9 Write an SQL query to fetch all employees who work on projects other than P2--
SELECT * from employeesalary
where project !='P2';
-- Q10 Write an SQL query to display the total salary of each employee by adding Salary and Variable. --
SELECT empid,
	salary+variable as total_salary
    FROM employeesalary;
-- Q11. Write an SQL query to display the names of employees whose second letter is a. --
SELECT name FROm employeedetails
where SUBSTRING(name,2,1)='a';
-- Q12. Write an SQL query to fetch all Employee IDs that are present in either of the tables: EmployeeDetails and EmployeeSalary.--
SELECT empid FROM employeedetails
UNION
SELECT empid FROm
employeesalary;
-- Q14. Write an SQL query to fetch the Employee IDs that are present in both the EmployeeDetails and EmployeeSalary tables.--
SELECT employeedetails.empid from employeedetails 
INNER JOIN
 employeesalary 
 ON employeedetails.empid=employeesalary.empid;
 -- Q15. Write an SQL query to fetch the Employee IDs that are present in EmployeeDetails but not in EmployeeSalary. --
 SELECT employeedetails.empid from employeedetails
 LEFT JOIN
 employeesalary
ON employeedetails.empid=employeesalary.empid
WHERE employeesalary.empid is NULL;

-- Q16. Write an SQL query to fetch the employees' full names and replace the spaces with . --
SELECT REPLACE (name,' ','.') as FullNAme
FROM employeedetails;
-- Q17. Write an SQL query to display both the Employee ID and Manager ID together. --
SELECT empid as EMPLOYEE_ID, managerid as MANAGER_ID -- using alias 
FROM employeedetails;

-- Q19. Write a query to fetch only the first name (the string before the space) from the FullName column of the EmployeeDetails table.--
SELECT SUBSTRING_INDEX(name,' ',1) as FULL_NAME 
FROM employeedetails;


