CREATE TABLE STUDENT_DATA(
	SID INT,
	SName VARCHAR(50),
	Department VARCHAR(50),
	SPI DECIMAL(4,2),
	City VARCHAR(50)
) 

INSERT INTO STUDENT_DATA VALUES
(101, 'Jay', 'MCA', 8.8, 'Rajkot'),
(102, 'Deep', 'BCA', 5.6, 'Ahmedabad'),
(103, 'Bhavin', 'BBA', 8.3, 'Baroda'),
(104, 'Dharmik', 'BCA', 9.9, 'Rajkot'),
(105, 'Jeet', 'MCA', 10.0, 'Jamnagar'),
(106, 'Priya', 'MBA', 5.5, 'Ahmedabad'),
(107, 'Neha', 'BSCIT', 6.5, 'Rajkot')

--PART A

--1. Display the Highest, Lowest SPI of all students & label the columns Maximum, Minimum respectively.

SELECT MAX(SPI) AS MAXIMUM, MIN(SPI) AS MINIMUM
FROM STUDENT_DATA

--2. Find total number of students of student table.

SELECT COUNT(SID) 
FROM STUDENT_DATA

--3. Retrieve maximum SPI from BCA department.

SELECT MAX(SPI)
FROM STUDENT_DATA
WHERE Department='BCA'

--4. Count total number of cities of students without duplication.

SELECT COUNT(DISTINCT City)
FROM STUDENT_DATA

--5. Display city with the total number of students belonging to each city.

SELECT CITY, COUNT(SID)
FROM STUDENT_DATA
GROUP BY CITY

--PART B

--6. Display city having more than one student.

SELECT CITY, COUNT(SID)
FROM STUDENT_DATA
GROUP BY CITY
HAVING COUNT(SID)>1

--7. Give total SPI of each department of student table.

SELECT Department, SUM(SPI)
FROM STUDENT_DATA
GROUP BY Department

--8. Give average SPI of each department of student table without displaying the respective department name.

SELECT AVG(SPI)
FROM STUDENT_DATA
GROUP BY Department

--9. Give minimum SPI of student who belongs to Ahmedabad.

SELECT MIN(SPI)
FROM STUDENT_DATA
GROUP BY City
HAVING CITY='Ahmedabad'

--10. List the departments having total SPI more than 15.

SELECT DEPARTMENT, SUM(SPI)
FROM STUDENT_DATA
GROUP BY DEPARTMENT
HAVING SUM(SPI)>15

--PART C

--11. Display department having more than one student.

SELECT Department, COUNT(SID)
FROM STUDENT_DATA
GROUP BY Department
HAVING COUNT(SID)>1

--12. Find total number of students from MCA department.

SELECT COUNT(SID)
FROM STUDENT_DATA
WHERE Department = 'MCA'

--13. Retrieve maximum SPI from BBA department.

SELECT MAX(SPI)
FROM STUDENT_DATA
WHERE Department = 'BBA'

--14. Count total number of department of students table without duplication.

SELECT COUNT(DISTINCT Department)
FROM STUDENT_DATA

--15. List the departments having total number of students more than one.

SELECT Department, COUNT(SID)
FROM STUDENT_DATA
GROUP BY Department
HAVING COUNT(SID)>1