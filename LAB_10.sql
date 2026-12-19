--PART A

--1. Display the result of 5 multiply by 30.

SELECT 5*30 AS RESULT

--2. Find out the absolute value of -25, 25, -50 and 50.

SELECT ABS(-25) AS A,
	   ABS(25) AS B,
	   ABS(-50) AS C,
	   ABS(50) AS D

--3. Find smallest integer value that is greater than or equal to 25.2, 25.7 and -25.2.

SELECT CEILING(25.2) AS A,
	   CEILING(25.7) AS B,
	   CEILING(-25.2) AS C

--4. Find largest integer value that is smaller than or equal to 25.2, 25.7 and -25.2.

SELECT FLOOR(25.2),
       FLOOR(25.7),
	   FLOOR(-25.2)

--5. Find out remainder of 5 divided 2 and 5 divided by 3.

SELECT 5%2 AS A,
       5%3 AS B

--PART B

--6. Find out value of 3 raised to 2nd power and 4 raised 3rd power.

SELECT POWER(3,2) AS A,
       POWER(4,3) AS B

--7. Find out the square root of 25, 30 and 50.

SELECT SQRT(25) AS A,
	   SQRT(30) AS B,
	   SQRT(50) AS C

--8. Find out the square of 5, 15, and 25.

SELECT POWER(5,2) AS A,
       POWER(15,2) AS B,
	   POWER(25,2) AS C

--9. Find out the value of PI.

SELECT PI() AS PI_VALUE

--10. Find out round value of 157.732 for 2, 0 and -2 decimal points.

SELECT ROUND(157.732, 2) AS A,
       ROUND(157.732, 0) AS B,
	   ROUND(157.732, -2) AS C

--PART C

--11. Find out exponential value of 2 and 3.

SELECT EXP(2) AS A,
       EXP(3) AS B

--12. Find out logarithm having base b having value 10 of 5 and 100.

SELECT LOG10(5) AS A,
       LOG10(100) AS B

--13. Find sine, cosine and tangent of 3.1415.

SELECT SIN(3.1415) AS SINE,
       COS(3.1415) AS COSINE,
	   TAN(3.1415) AS TANGENT

--14. Find sign of -25, 0 and 25.

SELECT SIGN(-25),
       SIGN(0),
	   SIGN(25)

--15. Generate random number using function.

SELECT RAND() AS RANDOM_NUMBER