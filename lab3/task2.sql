SELECT * FROM employee;
SELECT FName,LName,Salary,DeptID FROM employee;
SELECT FlightName,origin,destination,DeptID FROM flight;
SELECT CONCAT(FName,' ',LName),salary*12*0.08 AS ANNUAL_BONUS FROM employee;
SELECT EmpID,FName FROM employee WHERE salary>1500.00;
SELECT EmpID,FName FROM employee WHERE salary*12>18000.00;
SELECT FName,salary FROM employee WHERE sex='F';
SELECT DeptID,DeptName FROM department WHERE MgrEmpID=100714;
SELECT FlightName,FlightNo,Destination FROM flight WHERE DeptID=10;