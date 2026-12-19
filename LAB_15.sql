CREATE TABLE Employees(
	EID INT,
	EName VARCHAR(30),
	Gender VARCHAR(20),
	JoiningDate DATETIME,
	Salary DECIMAL(10,2),
	City VARCHAR(20)
)

INSERT INTO Employees VALUES
(1, 'Nick', 'Male', '2013-01-01', 4000, 'London'),
(2, 'Julian', 'Female', '2014-10-01', 3000, 'NewYork'),
(3, 'Roy', 'Male', '2016-06-01', 3500, 'London'),
(4, 'Tom', 'Male', NULL, 4500, 'London'),
(5, 'Jerry', 'Male', '2013-02-01', 2800, 'Sydney'),
(6, 'Philip', 'Male', '2015-01-01', 7000, 'NewYork'),
(7, 'Sara', 'Female', '2017-08-01', 4800, 'Sydney'),
(8, 'Emily', 'Female', '2015-01-01', 5500, 'NewYork'),
(9, 'Michael', 'Male', NULL, 6500, 'London'),
(10, 'John', 'Male', '2015-01-01', 8800, 'London')

--1. Display all the employees whose name starts with “m” and 4th character is “h”.

SELECT *
FROM Employees
WHERE EName LIKE 'M__H%' 

--2. Find the value of 3 raised to 5. Label the column as output.

SELECT POWER(3,5) AS OUTPUT

--3. Write a query to subtract 20 days from the current date.

SELECT DATEADD(DAY, -20, GETDATE()) AS NEW_DATE

--4. Write a query to display name of employees whose name starts with “j” and contains “n” in theirname.

SELECT EName
FROM Employees
WHERE EName LIKE 'J%N%'

--5. Display 2nd to 9th character of the given string “SQL Programming”.

SELECT SUBSTRING('SQL Programming', 2, 8) AS RESULT

--6. Display name of the employees whose city name ends with “ney” &contains six characters.

SELECT EName
FROM Employees
WHERE City LIKE '___NEY'

--7. Write a query to convert value 15 to string.

SELECT CAST(15 AS VARCHAR(10)) AS RESULT

--8. Add department column with varchar(20) to Employees table.

ALTER TABLE Employees
ADD Department VARCHAR(20)

--9. Set the value of department to Marketing who belongs to London city.

UPDATE Employees
SET Department = 'Marketing'
WHERE City = 'London'

--10. Display all the employees whose name ends with either “n” or “y”.

SELECT *
FROM Employees
WHERE EName LIKE '%N' OR EName LIKE '%Y'

--11. Find smallest integer value that is greater than or equal to 63.1, 63.8 and -63.2.

SELECT
    CEILING(63.1) AS A,
    CEILING(63.8) AS B,
    CEILING(-63.2) AS C

--12. Display all employees whose joining date is not available.

SELECT *
FROM Employees
WHERE JoiningDate IS NULL

--13. Display name of the employees in capital letters and city in small letters.

SELECT
    UPPER(EName) AS NAME,
    LOWER(City) AS CITY
FROM Employees

--14. Change the data type of Ename from varchar(30) to char(30).

ALTER TABLE Employees
ALTER COLUMN EName CHAR(30)

--15. Display city wise maximum salary.

SELECT City, MAX(Salary) AS Maximum_Salary
FROM Employees
GROUP BY City

--16. Produce output like <Ename> works at <city> and earns <salary>.

SELECT
    EName + ' works at ' + City +
    ' and earns ' + CAST(Salary AS VARCHAR(20)) AS RESULT
FROM Employees

--17. Find total number of employees whose salary is more than 5000.

SELECT COUNT(*) AS TOTAL_EMPLOYEES
FROM Employees
WHERE Salary > 5000

--18. Write a query to display first 4 & last 3 characters of all the employees.

SELECT
    EName,
    LEFT(EName, 4) AS FIRST_FOUR,
    RIGHT(EName, 3) AS LAST_THREE
FROM Employees

--19. List the city having total salaries more than 15000 and employees joined after 1st January, 2014.

SELECT City, SUM(Salary) AS TOTAL_SALARY
FROM Employees
WHERE JoiningDate > '2014-01-01'
GROUP BY City
HAVING SUM(Salary) > 15000

--20. Write a query to replace “u” with “oo” in Ename.

SELECT REPLACE(EName, 'u', 'oo') AS NEW_NAME
FROM Employees

--21. Display city with average salaries and total number of employees belongs to each city.

SELECT
    City,
    AVG(Salary) AS AVERAGE_SALARY,
    COUNT(*) AS TOTAL_EMPLOYEES
FROM Employees
GROUP BY City

--22. Display total salaries paid to female employees.

SELECT SUM(Salary) AS TOTAL_SALARY
FROM Employees
WHERE Gender = 'Female'

--23. Display name of the employees and their experience in years.

SELECT
    EName,
    DATEDIFF(YEAR, JoiningDate, GETDATE()) AS EXPERIENCE
FROM Employees

--24. Remove column department from employees table.

ALTER TABLE Employees
DROP COLUMN Department

--25. Update the value of city from sydney to null.

UPDATE Employees
SET City = NULL
WHERE City = 'Sydney'

--26. Retrieve all the Employee’s Name, Salary & Joining date.

SELECT EName, Salary, JoiningDate
FROM Employees

--27. Find out combine length of Ename & Gender.

SELECT
    EName,
    Gender,
    LEN(EName) + LEN(Gender) AS TOTAL_LENGTH
FROM Employees

--28. Find the difference between highest & lowest salary.

SELECT MAX(Salary) - MIN(Salary) AS DIFFERENCE
FROM Employees

--29. Rename a column from Ename to FirstName.

EXEC sp_rename 'Employees.EName', 'FirstName', 'COLUMN'

--30. Rename a table from Employees to EmpMaster.

EXEC sp_rename 'Employees', 'EmpMaster'