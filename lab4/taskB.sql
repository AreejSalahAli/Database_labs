SELECT d.DeptName,f.Origin, COUNT(f.FlightNo) AS FlightCount
FROM Department AS d INNER JOIN Flight AS f
ON d.DeptID = f.DeptID
GROUP BY d.DeptName,f.Origin ;


SELECT fa.EmpID, fa.FlightNo, f.DeptID
FROM FlightAssignment AS fa
INNER JOIN Employee AS e
ON fa.EmpID = e.EmpID
INNER JOIN Flight AS f
ON fa.FlightNo = f.FlightNo;

