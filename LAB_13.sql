CREATE TABLE STUDENT_MARKS(
	SID INT,
	SName VARCHAR(50),
	Marks INT
)

--PART A

--1. Find the total number of students.

SELECT COUNT(SID)
FROM STUDENT_MARKS

--2. Find the total marks scored by all students.

SELECT SUM(MARKS)
FROM STUDENT_MARKS

--3. Find the average marks of all students.

SELECT AVG(MARKS)
FROM STUDENT_MARKS

--4. Find the minimum marks scored by any student.

SELECT MIN(MARKS)
FROM STUDENT_MARKS

--5. Find the maximum marks scored by any student.

SELECT MAX(MARKS)
FROM STUDENT_MARKS

--PART B

CREATE TABLE EMPLOYEE(
	EID INT,
	EName VARCHAR(50),
	Department VARCHAR(50),
	Salary DECIMAL(10,2),
	JoiningDate DATE,
	City VARCHAR(50)
)

INSERT INTO EMPLOYEE VALUES
(101, 'Rahul', 'Admin', 56000, '1990-01-01', 'Rajkot'),
(102, 'Hardik', 'IT', 18000, '1990-09-25', 'Ahmedabad'),
(103, 'Bhavin', 'HR', 25000, '1991-05-14', 'Baroda'),
(104, 'Bhoomi', 'Admin', 39000, '1991-02-08', 'Rajkot'),
(105, 'Rohit', 'IT', 17000, '1990-07-23', 'Jamnagar'),
(106, 'Priya', 'IT', 9000, '1990-10-18', 'Ahmedabad'),
(107, 'Neha', 'HR', 34000, '1991-12-25', 'Rajkot')

--1. Display the Highest, Lowest, Total, and Average salary of all employees & label the columns Maximum, Minimum, Total_Sal and Average_Sal, respectively.

SELECT MAX(SALARY) AS Maximum, 
	   MIN(SALARY) AS MINIMUM, 
	   SUM(SALARY) AS Total_Sal, 
	   AVG(SALARY) AS Average_Sal
FROM EMPLOYEE

--2. Find total number of employees of EMPLOYEE table.

SELECT COUNT(EID)
FROM EMPLOYEE

--3. Retrieve maximum salary from IT department.

SELECT MAX(SALARY)
FROM EMPLOYEE
WHERE Department='IT'

--4. Count total number of cities of employee without duplication.

SELECT COUNT(DISTINCT City)
FROM EMPLOYEE

--5. Display city with the total number of employees belonging to each city.

SELECT CITY, COUNT(EID)
FROM EMPLOYEE
GROUP BY CITY

--6. Display city having more than one employee.

SELECT CITY, COUNT(EID)
FROM EMPLOYEE
GROUP BY CITY
HAVING COUNT(EID)>1

--7. Give total salary of each department of EMPLOYEE table.

SELECT Department, SUM(SALARY)
FROM EMPLOYEE
GROUP BY Department

--8. Give average salary of each department of EMPLOYEE table without displaying the respective department name.

SELECT AVG(SALARY)
FROM EMPLOYEE
GROUP BY Department

--9. Give minimum salary of employee who belongs to Ahmedabad.

SELECT MIN(SALARY)
FROM EMPLOYEE
WHERE CITY='Ahmedabad'

--10. List the departments having total salaries more than 50000 and located in city Rajkot.

SELECT Department, SUM(SALARY)
FROM EMPLOYEE
WHERE CITY='RAJKOT'
GROUP BY Department
HAVING SUM(SALARY)>50000