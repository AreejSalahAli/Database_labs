INSERT INTO Employee
(EmpID, FName, LName, BDate, `Address`, Sex, Salary, SuperEmpID, DeptID)
VALUES
(200100, 'areej', 'mohamed', '2003-01-08',
 'mallawi,minya', 'F', 3200.00, 100714, 30);

INSERT INTO Employee
(EmpID, FName, LName, BDate, `Address`, Sex, DeptID)
VALUES
(200200, 'sara', 'fathy', '2003-12-08',
 'assiut', 'F', 30);

INSERT INTO Department
(DeptID, DeptName, MgrEmpID, MgrStartDate)
VALUES
(40, 'Ground Handling', 100305, '2026-11-01');

INSERT INTO Department
(DeptID, DeptName, MgrEmpID, MgrStartDate)
VALUES
(100, 'Billing', 200200, '2016-12-31');

UPDATE Employee
SET DeptID = 100
WHERE EmpID = 200200;

UPDATE Department
SET MgrEmpID = 200100
WHERE DeptID = 10;

UPDATE Employee
SET DeptID = 10
WHERE EmpID = 200100;

UPDATE Department
SET MgrStartDate = '2026-12-15'
WHERE DeptID = 10;

UPDATE Employee
SET SuperEmpID = 200100
WHERE EmpID = 200200;

UPDATE Employee
SET SuperEmpID = 200100
WHERE SuperEmpID = 100305;

UPDATE Department
SET MgrEmpID = 200100
WHERE MgrEmpID = 100305;

DELETE FROM FlightAssignment
WHERE EmpID = 100305;

DELETE FROM CrewFamilyMember
WHERE EmpID = 100305;

DELETE FROM Employee
WHERE EmpID = 100305;

UPDATE Employee
SET Salary = Salary * 1.15
WHERE EmpID = 200100;
