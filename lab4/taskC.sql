SELECT d.DeptName, COUNT(f.FlightNo) AS FlightCount
FROM Department AS d left JOIN Flight AS f
ON d.DeptID = f.DeptID
GROUP BY d.DeptName;



SELECT DeptID, AVG(COALESCE(Salary, 0)) AS AvgSalary
FROM Employee
GROUP BY DeptID;