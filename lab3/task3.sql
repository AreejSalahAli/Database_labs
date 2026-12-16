SELECT FlightName, Origin
FROM Flight
WHERE Destination = 'Aswan';

SELECT FName, LName, Address, Salary
FROM Employee
WHERE Salary > 2000;

SELECT DeptName, MgrStartDate
FROM Department
WHERE MgrStartDate >= '2016-01-01'
AND MgrStartDate < '2017-01-01';
