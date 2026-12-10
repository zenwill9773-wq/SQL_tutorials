USE CompanyDB;
GO

-- Cleanup existing test tables if they exist
IF OBJECT_ID('EmployeesJoinDemo', 'U') IS NOT NULL DROP TABLE EmployeesJoinDemo;
IF OBJECT_ID('DepartmentsJoinDemo', 'U') IS NOT NULL DROP TABLE DepartmentsJoinDemo;
GO

-- 1. Departments Table (Parent)
-- Note: 'Research' (DeptID 3) has no employees assigned to it.
CREATE TABLE DepartmentsJoinDemo (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50)
);

INSERT INTO DepartmentsJoinDemo (DeptID, DeptName) VALUES 
(1, 'IT'),
(2, 'HR'),
(3, 'Research');
GO

-- 2. Employees Table (Child)
-- Note: 'Dave' has a NULL DeptID, and 'Eve' points to DeptID 99 (which doesn't exist).
CREATE TABLE EmployeesJoinDemo (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    DeptID INT
);

INSERT INTO EmployeesJoinDemo (EmpID, EmpName, DeptID) VALUES 
(101, 'Alice', 1),
(102, 'Bob', 1),
(103, 'Charlie', 2),
(104, 'Dave', NULL),
(105, 'Eve', 99);
GO

-- 1. INNER JOIN
-- Returns only employees who belong to an existing department (IT and HR)
SELECT E.EmpName, D.DeptName
FROM EmployeesJoinDemo E
INNER JOIN DepartmentsJoinDemo D ON E.DeptID = D.DeptID;
GO

-- 2. LEFT JOIN (or LEFT OUTER JOIN)
-- Returns ALL employees, even Dave (NULL dept) and Eve (non-existent dept 99)
SELECT E.EmpName, D.DeptName
FROM EmployeesJoinDemo E
LEFT JOIN DepartmentsJoinDemo D ON E.DeptID = D.DeptID;
GO

-- 3. RIGHT JOIN (or RIGHT OUTER JOIN)
-- Returns ALL departments, including 'Research' which has no employees
SELECT E.EmpName, D.DeptName
FROM EmployeesJoinDemo E
RIGHT JOIN DepartmentsJoinDemo D ON E.DeptID = D.DeptID;
GO

-- 4. FULL OUTER JOIN
-- Combines the effects of both Left and Right joins: shows all employees and all departments
SELECT E.EmpName, D.DeptName
FROM EmployeesJoinDemo E
FULL OUTER JOIN DepartmentsJoinDemo D ON E.DeptID = D.DeptID;
GO

-- 5. CROSS JOIN
-- Pairs every employee with every department (3 departments * 5 employees = 15 rows)
SELECT E.EmpName, D.DeptName
FROM EmployeesJoinDemo E
CROSS JOIN DepartmentsJoinDemo D;
GO

-- 6. SELF JOIN
-- Setup a quick table for Self-Join demonstration
IF OBJECT_ID('StaffHierarchy', 'U') IS NOT NULL DROP TABLE StaffHierarchy;

CREATE TABLE StaffHierarchy (
    StaffID INT PRIMARY KEY,
    StaffName VARCHAR(50),
    ManagerID INT
);

INSERT INTO StaffHierarchy VALUES 
(1, 'CEO Alice', NULL),
(2, 'Manager Bob', 1),
(3, 'Manager Carol', 1),
(4, 'Developer Dave', 2),
(5, 'Analyst Eve', 2);

-- Query using a Self Join to display each staff member alongside their manager's name
SELECT 
    Employee.StaffName AS Employee,
    Manager.StaffName AS Manager
FROM StaffHierarchy Employee
LEFT JOIN StaffHierarchy Manager ON Employee.ManagerID = Manager.StaffID;
GO

-- self join
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    emp_name    VARCHAR(50) NOT NULL,
    job_title   VARCHAR(50) NOT NULL,
    salary      DECIMAL(10, 2) NOT NULL,
    manager_id  INT,
    FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
);

INSERT INTO employees (employee_id, emp_name, job_title, salary, manager_id) 
VALUES
    (101, 'Alice',   'CEO',                180000.00, NULL),
    (102, 'Bob',     'VP of Engineering',  140000.00, 101),
    (103, 'Charlie', 'Senior Developer',   110000.00, 102),
    (104, 'Diana',   'Junior Developer',    75000.00, 103),
    (105, 'Evan',    'Engineering Lead',   145000.00, 102);

    SELECT 
    emp.employee_id                       AS emp_id,
    emp.emp_name                          AS employee_name,
    emp.job_title                         AS employee_title,
    COALESCE(mgr.emp_name, 'No Manager')  AS manager_name,
    COALESCE(mgr.job_title, 'N/A')        AS manager_title
FROM 
    employees emp
LEFT JOIN 
    employees mgr 
    ON emp.manager_id = mgr.employee_id
ORDER BY 
    emp.employee_id;


