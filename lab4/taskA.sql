SELECT d.DeptID,d.DeptName,d.MgrEmpID,e.FName
FROM Department d JOIN Employee e  
ON d.MgrEmpID = e.EmpID ;

SELECT cfm.FamilyMemberID,cfm.MemberName,cfm.sex,cfm.BDate,e.FName 
FROM CrewFamilyMember cfm JOIN Employee e 
ON cfm.EmpID =e.EmpID ;

SELECT cfm.MemberName,cfm.Sex 
FROM CrewFamilyMember cfm JOIN Employee e 
ON cfm.EmpID =e.EmpID 
WHERE cfm.Sex ='F' AND e.Sex ='F'
UNION
SELECT cfm.MemberName,cfm.Sex 
FROM CrewFamilyMember cfm JOIN Employee e 
ON cfm.EmpID =e.EmpID 
WHERE cfm.Sex ='M' AND e.Sex ='M';

SELECT f.FlightNo ,f.FlightName ,f.Destination 
FROM Flight f 
WHERE f.Destination ='Cairo' OR f.Destination ='Hurghada'; 

SELECT *
FROM Flight f
WHERE f.FlightName LIKE 'S%';

SELECT e.FName 
FROM Employee e 
JOIN FlightAssignment fa ON e.EmpID =fa.EmpID
JOIN Flight f ON fa.FlightNo =f.FlightNo 
WHERE fa.HoursPerWeek >=10 and f.FlightName ='Oasis Route' and e.DeptID =20;

SELECT e.FName
FROM Employee e JOIN Department d 
ON e.DeptID =d.DeptID 
WHERE d.MgrEmpID =101001;

SELECT f.FlightName,SUM(fa.HoursPerWeek)  
FROM Flight f
JOIN FlightAssignment fa 
ON f.FlightNo =fa.FlightNo
GROUP BY f.FlightNo ;

SELECT e.FName ,f.FlightName 
FROM Employee e
JOIN FlightAssignment fa ON e.EmpID =fa.EmpID 
JOIN Flight f ON  fa.FlightNo =f.FlightNo 
ORDER BY f.FlightName;

SELECT *
FROM Department d 
ORDER BY d.MgrEmpID ASC 
LIMIT 1;

SELECT d.DeptName, MAX(e.Salary ),MIN(e.Salary ),AVG(e.Salary )
FROM Department d JOIN Employee e 
ON e.DeptID =d.DeptID 
GROUP BY d.DeptID ;

SELECT e.LName
FROM Department d
JOIN Employee e  ON e.EmpID =d.MgrEmpID 
LEFT  JOIN CrewFamilyMember cfm ON e.EmpID =cfm.EmpID 
WHERE cfm.EmpID IS NULL;

SELECT d.DeptID,d.DeptName,COUNT(e.EmpID)
FROM Department d JOIN Employee e
ON d.DeptID =e.DeptID 
GROUP BY d.DeptID 
HAVING AVG(e.Salary ) <(SELECT AVG(e2.Salary ) FROM Employee e2 );
 
















