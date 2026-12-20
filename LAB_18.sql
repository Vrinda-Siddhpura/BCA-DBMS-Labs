CREATE TABLE Employee_Performance(
	EmployeeID INT,
	Name VARCHAR(50),
	Team VARCHAR(50),
	YearsService INT,
	ProjectsCompleted INT,
	AnnualBonus DECIMAL(10, 2)
)

INSERT INTO Employee_Performance VALUES
(101, 'Ashok', 'Marketing', 5, 8, 4000.00),
(102, 'Bina', 'Sales', 2, 5, 2500.00),
(103, 'Chirag', 'Marketing', 8, 12, 6000.00),
(104, 'Deep', 'IT', 1, 3, 1000.00),
(105, 'Krish', 'Sales', 6, 10, 5500.00),
(106, 'Shruti', 'IT', 4, 7, 3000.00),
(107, 'Bhargav', 'Sales', 3, 6, 3000.00),
(108, 'Rajni', 'Marketing', 10, 15, 8000.00)

--1. Calculate the total number of projects completed by each Team.

SELECT TEAM, SUM(ProjectsCompleted)
FROM Employee_Performance
GROUP BY TEAM

--2. Calculate the average years of service and the maximum annual bonus awarded within each Team.

SELECT TEAM, AVG(YearsService) AS Average_Years, MAX(AnnualBonus) AS Maximum_Bonus
FROM Employee_Performance
GROUP BY TEAM

--3. Find the number of employees belonging to each Team.

SELECT TEAM, COUNT(EmployeeID) AS Total_Employees
FROM Employee_Performance
GROUP BY TEAM

--4. Calculate the total AnnualBonus grouped by both Team and YearsService.

SELECT TEAM, YearsService, SUM(AnnualBonus) AS Total_Bonus
FROM Employee_Performance
GROUP BY TEAM, YearsService

--5. Find Teams that have more than two employees.

SELECT TEAM, COUNT(EmployeeID) AS Total_Employees
FROM Employee_Performance
GROUP BY TEAM
HAVING COUNT(EmployeeID)>2

--6. Find Teams whose employees have completed a combined total of more than 20 projects.

SELECT TEAM, SUM(ProjectsCompleted) AS Total_Projects
FROM Employee_Performance
GROUP BY TEAM
HAVING SUM(ProjectsCompleted)>20

--7. Find Teams where the average annual bonus is less than 3500.00.

SELECT TEAM, AVG(AnnualBonus) AS Average_Bonus
FROM Employee_Performance
GROUP BY TEAM
HAVING AVG(AnnualBonus) < 3500.00

--8. Find Teams where the minimum number of projects completed by any single member is less than 5.

SELECT TEAM, MIN(ProjectsCompleted) AS Minimum_Projects
FROM Employee_Performance
GROUP BY TEAM
HAVING MIN(ProjectsCompleted)<5

--9. Find Teams that have at least one employee with more than 8 years of service.

SELECT TEAM
FROM Employee_Performance
GROUP BY TEAM
HAVING MAX(YearsService)>8

--10. Find Teams where the average annual bonus is greater than 3000.00. Order the final result by the average bonus in descending order.

SELECT TEAM, AVG(AnnualBonus) AS Average_Bonus
FROM Employee_Performance
GROUP BY TEAM
HAVING AVG(AnnualBonus)>3000.00
ORDER BY Average_Bonus DESC

--11. Find Teams where the sum of all members' years of service is less than 15 years.

SELECT TEAM, SUM(YearsService) AS Total_Years
FROM Employee_Performance
GROUP BY TEAM
HAVING SUM(YearsService)<15

--12. Find Teams where the maximum years of service is greater than 5 AND the minimum annual bonus awarded in that team is less than 4000.00.

SELECT TEAM, MAX(YearsService) AS Maximum_Years, MIN(AnnualBonus) AS Minimum_Bonus
FROM Employee_Performance
GROUP BY TEAM
HAVING MAX(YearsService)>5
AND MIN(AnnualBonus)<4000.00