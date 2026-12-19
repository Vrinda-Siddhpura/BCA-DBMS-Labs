--PART A

--1. Find the length of following. (I) NULL (II) ‘ hello ’ (III) Blank

SELECT LEN(NULL) AS A,
	   LEN(' hello ') AS B,
	   LEN('') AS C

--2. Display your name in lower & upper case.

SELECT LOWER('VRINDA') AS LOWER_CASE,
       UPPER('VRINDA') AS UPPER_CASE

--3. Display first three characters of your name.

SELECT LEFT('VRINDA', 3) AS RESULT

--4. Display 3rd to 10th character of your name.

SELECT SUBSTRING('VRINDA SIDDHPURA', 3, 10) AS RESULT

--5. Write a query to convert ‘abc123efg’ to ‘abcXYZefg’ & ‘abcabcabc’ to ‘ab5ab5ab5’ using REPLACE.

SELECT REPLACE('abc123efg', '123', 'XYZ') AS A,
       REPLACE('abcabcabc', 'c', '5') AS B

--6. Write a query to display ASCII code for ‘a’,’A’,’z’,’Z’, 0, 9.

SELECT ASCII('a') AS A,
       ASCII('A') AS B,
       ASCII('z') AS C,
       ASCII('Z') AS D,
       ASCII('0') AS E,
       ASCII('9') AS F

--7. Write a query to display character based on number 97, 65,122,90,48,57.

SELECT CHAR(97) AS A,
       CHAR(65) AS B,
       CHAR(122) AS C,
       CHAR(90) AS D,
       CHAR(48) AS E,
       CHAR(57) AS F

--PART B

--8. Write a query to remove spaces from left of a given string ‘ hello world ‘.

SELECT LTRIM(' hello world ') AS RESULT

--9. Write a query to remove spaces from right of a given string ‘ hello world ‘.

SELECT RTRIM(' hello world ') AS RESULT

--10. Write a query to display first 4 & Last 5 characters of ‘SQL Server’.

SELECT LEFT('SQL Server', 4) AS A,
       RIGHT('SQL Server', 5) AS B

--11. Write a query to convert a string ‘1234.56’ to number (Use CAST()).

SELECT CAST('1234.56' AS DECIMAL(10,2)) AS RESULT

--12. Write a query to convert a float 10.58 to integer (UseCONVERT()).

SELECT CONVERT(INT, 10.58) AS RESULT

--13. Put 10 space before your name using function.

SELECT SPACE(10) + 'VRINDA' AS RESULT

--14. Combine two strings (Your name & Surname) using + sign as well as CONCAT ().

SELECT 'VRINDA' + ' ' + 'SIDDHPURA' AS RESULT_1,    
       CONCAT('VRINDA', ' ', 'SIDDHPURA') AS RESULT_2


--PART C

--15. Find reverse of “Darshan”.

SELECT REVERSE('DARSHAN') AS RESULT

--16. Repeat your name 3 times.

SELECT REPLICATE('VRINDA', 3) AS RESULT

--17. Write a query to display first 3 & Last 3 characters of ‘your name’.

SELECT LEFT('VRINDA', 3) AS RESULT_1,
       RIGHT('VRINDA', 3) AS RESULT_2

--18. From Data, returns the first non-null value in a list. (Use COALESCE())

SELECT COALESCE(NULL, NULL, 'DARSHAN', 'UNIVERSITY') AS RESULT

--19. Tests whether the expression is numeric. (Use ISNUMERIC())

SELECT ISNUMERIC('1234') AS A,
       ISNUMERIC('ABCD') AS B

--20. Search for "t" in string "Customer", and return its position. (Use CHARINDEX())

SELECT CHARINDEX('t', 'Customer') AS RESULT