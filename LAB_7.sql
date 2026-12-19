CREATE TABLE STUDENTS(
	StuID INT,
	FirstName VARCHAR(25),
	LastName VARCHAR(25),
	Website VARCHAR(50),
	City VARCHAR(25),
	Division VARCHAR(20)
)

INSERT INTO STUDENTS VALUES
(1011, 'Keyur', 'Patel', 'techonthenet.com', 'Rajkot', 'II-BCX'),
(1022, 'Hardik', 'Shah', 'digminecraft.com', 'Ahmedabad', 'I-BCY'),
(1033, 'Kajal', 'Trivedi', 'bigactivities.com', 'Baroda', 'IV-DCX'),
(1044, 'Bhoomi', 'Gajera', 'checkyourmath.com', 'Ahmedabad', 'III-DCW'),
(1055, 'Harmit', 'Mitel', NULL, 'Rajkot', 'II-BCY'),
(1066, 'Ashok', 'Jani', NULL, 'Baroda', 'II-BCZ');

--PART A

--1. Display the name of students whose first name starts with ‘k’.

SELECT FirstName
FROM STUDENTS
WHERE FirstName LIKE 'K%'

--2. Display the name of students whose first name consists of five characters.

SELECT FirstName
FROM STUDENTS
WHERE FirstName LIKE '_____'

--3. Retrieve the first name & last name of students whose city name ends with a & contains six characters.

SELECT FirstName, LastName
FROM STUDENTS
WHERE City LIKE '_____A'

--4. Display all the students whose last name ends with ‘tel’.

SELECT * 
FROM STUDENTS
WHERE LastName LIKE '%TEL'

--5. Display all the students whose first name starts with ‘ha’ & ends with ‘t’.

SELECT *
FROM STUDENTS
WHERE FirstName LIKE 'HA%T'

--6. Display all the students whose first name starts with ‘k’ and third character is ‘y’.

SELECT *
FROM STUDENTS
WHERE FirstName LIKE 'K_Y%'

--7. Display the name of students having no website and name consists of five characters.

SELECT FirstName
FROM STUDENTS
WHERE Website IS NULL AND FirstName LIKE '_____'

--8. Display all the students whose last name consists of ‘jer’.

SELECT *
FROM STUDENTS
WHERE LastName LIKE '%JER%'

--9. Display all the students whose city name starts with either ‘r’ or ‘b’.

SELECT *
FROM STUDENTS
WHERE CITY LIKE 'R%' OR CITY LIKE 'B%'

--10. Display all the students name having websites.

SELECT *
FROM STUDENTS
WHERE Website IS NOT NULL

--PART B

--11. Display all the students whose name starts from alphabet A to H.

SELECT *
FROM STUDENTS
WHERE FirstName LIKE '[A-H]%'

--12. Display all the students whose name’s second character is vowel.

SELECT *
FROM STUDENTS
WHERE FirstName LIKE '_[AEIOU]%'

--13. Display student’s name whose city name consist of ‘rod’.

SELECT FirstName
FROM STUDENTS
WHERE CITY LIKE '%ROD%'

--14. Retrieve the First & Last Name of students whose website name starts with ‘bi’.

SELECT FirstName, LastName
FROM STUDENTS
WHERE Website LIKE 'BI%'

--15. Display student’s city whose last name consists of six characters.

SELECT City
FROM STUDENTS
WHERE LastName LIKE '______'

--PART C

--16. Display all the students whose city name consist of five characters & not start with ‘ba’.

SELECT *
FROM STUDENTS
WHERE City LIKE '_____' AND CITY NOT LIKE 'BA%'

--17. Show all the student’s whose division starts with ‘II’.

SELECT *
FROM STUDENTS
WHERE Division LIKE 'II%'

--18. Find out student’s first name whose division contains ‘bc’ anywhere in division name.

SELECT FirstName
FROM STUDENTS
WHERE Division LIKE '%BC%'

--19. Show student id and city name in which division consist of six characters and having website name.

SELECT StuID, City
FROM STUDENTS
WHERE Division LIKE '______' AND Website IS NOT NULL

--20. Display all the students whose name’s third character is consonant.

SELECT *
FROM STUDENTS
WHERE FirstName LIKE '__[^AEIOU]%'