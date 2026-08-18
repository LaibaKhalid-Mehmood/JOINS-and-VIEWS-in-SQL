# create database
CREATE DATABASE TechNovaDB;

# use database
USE TechNovaDB;

# create a table named departments
CREATE TABLE departments(
	department_id INT PRIMARY KEY,
	department_name	VARCHAR(50) NOT NULL UNIQUE,
    location VARCHAR(50) DEFAULT "Lahore"
);

# create a table named employees
CREATE TABLE employees(
	employee_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    salary INT NOT NULL,
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
    ON UPDATE CASCADE
    ON DELETE CASCADE
);

# create a table named projects
CREATE TABLE projects(
	project_id INT PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL UNIQUE,
    budget INT NOT NULL,
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
    ON UPDATE CASCADE
    ON DELETE CASCADE
);

# Insert data in table departments
INSERT INTO departments
(department_id, department_name, location)
VALUES
(101, "IT", "Rawalpindi"),
(102, "Marketing", "Islamabad"),
(103, "Sales", "Multan"),
(104, "Finance", "Islamabad"),
(105, "HR", "Kasur");

# Insert data in table employees
INSERT INTO employees
(employee_id, name, email, salary, department_id)
VALUES
(101, "Rahul", "rahul@gmail.com",50000, 104),
(102, "Arjun", "arjun12@gmail.com",100000, 101),
(103, "Kumar", "kumar.office@gmail.com",70000, 105),
(104, "Salman", "salman168@gmail.com",50000, 101),
(105, "Ali", "ali.dev@gmail.com",120000, 102),
(106, "Laiba", "laiba.office@gmail.com",60000, 102),
(107, "Chetan", "chetan.singh@gmail.com",80000, 104),
(108, "Casey", "casey.office@gmail.com",120000, 105),
(109, "Jhon", "jhon.deo@gmail.com",10000, 101),
(110, "Adety", "adety@gmail.com",80000, 103);

# Insert data in table projects
INSERT INTO projects
(project_id, project_name, budget, department_id)
VALUES
(201, "project1", 20000, 101),
(202, "project2", 30000, 105),
(203, "project3", 20000, 103),
(204, "project4", 50000, 104),
(205, "project5", 80000, 102),
(206, "project6", 10000, 105);

# Display: Employee name, Salary, Department name
SELECT name, salary, department_name
FROM employees AS e
INNER JOIN departments AS d
ON e.department_id = d.department_id;

# Shows all the employees from IT department
SELECT *
FROM employees
INNER JOIN departments
ON employees.department_id = departments.department_id
WHERE departments.department_name = "IT";

# Display:Employee name, Department name, Department location
SELECT name, department_name, location
FROM employees
INNER JOIN departments
ON employees.department_id = departments.department_id;

# Display all employees who work in Islamabad.
SELECT *
FROM employees 
INNER JOIN departments
ON employees.department_id = departments.department_id
WHERE departments.location = "Islamabad";

# Display all projects belonging to the HR department.
SELECT *
FROM projects
INNER JOIN departments
ON projects.department_id = departments.department_id
WHERE departments.department_name = "HR";

# Find employees whose salary is greater than the average salary of all employees.
SELECT *
FROM employees
WHERE salary>(SELECT AVG(salary) FROM employees);

# Find the employee who have the highest salary.
SELECT *
FROM employees
WHERE salary =  (SELECT MAX(salary) FROM employees);

# Find employees who earn the same salary as Ali
SELECT * 
FROM employees
WHERE salary = (SELECT salary FROM employees WHERE name = "Ali");

# Find all employees who belong to the same department as Rahul.
SELECT *
FROM employees
WHERE department_id = (SELECT department_id FROM employees WHERE name="Rahul");

# Find departments that have at least one employee earning more than 100000.
SELECT department_id
FROM employees
WHERE salary IN (SELECT salary FROM employees WHERE salary>100000);

# Display: Employee name, Salary, Department name - But only for employees whose salary is greater than the average salary.
SELECT name, salary, department_name
FROM employees
LEFT JOIN departments 
ON employees.department_id = departments.department_id
WHERE salary> (SELECT AVG(salary) FROM employees);

# Display the department name and location for the department that has the highest-paid employee.
SELECT department_name, location
FROM departments 
LEFT JOIN employees
ON departments.department_id = employees.department_id
WHERE salary = (SELECT MAX(salary) FROM employees);

# Create a view called: employee_details
# The view should contain: Employee name, Email, Salary, Department name
CREATE VIEW employee_details AS
SELECT name, email, salary, department_name
FROM employees
LEFT JOIN departments
ON employees.department_id = departments.department_id;
# Display everything from your view.
SELECT * FROM employee_details;

# Using your view, display employees whose salary is greater than 50000.
SELECT *
FROM employee_details
WHERE salary>50000;

# Create another view called: project_details
# It should contain: Project name, Budget, Department name, Department location,and display the view.
CREATE VIEW project_details AS
SELECT project_name, budget, department_name, location
FROM projects
LEFT JOIN departments
ON projects.department_id = departments.department_id;
SELECT * FROM project_details;

# Create a query that displays: Employee Name | Salary | Department Name | Location
# But only show employees who: earn more than the average salary of all employees
SELECT name, salary, department_name, location
FROM employees
LEFT JOIN departments
ON employees.department_id = departments.department_id
WHERE salary > (SELECT AVG(salary) FROM employees);






