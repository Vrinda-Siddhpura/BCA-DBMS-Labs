--PART A

--1. Write a query to display the current date & time. Label the column Today_Date.

SELECT GETDATE() AS TODAY_DATE 

--2. Write a query to find new date after 365 day with reference to today.

SELECT DATEADD(DAY, 365, GETDATE()) AS NEW_DATE

--3. Display the current date in a format that appears as may 5 1994 12:00AM.

SELECT CONVERT(VARCHAR(30), GETDATE(), 100) AS RESULT

--4. Display the current date in a format that appears as 03 Jan 1995.

SELECT CONVERT(VARCHAR(20), GETDATE(), 106) AS RESULT

--5. Display the current date in a format that appears as Jan 04, 96.

SELECT CONVERT(VARCHAR(20), GETDATE(), 7) AS RESULT

--PART B

--6. Write a query to find out total number of months between 31-Dec-08 and 31-Mar-09.

SELECT DATEDIFF(MONTH, '2008-12-31', '2009-03-31') AS TOTAL_MONTHS

--7. Write a query to find out total number of years between 25-Jan-12 and 14-Sep-10.

SELECT DATEDIFF(YEAR, '2010-09-14', '2012-01-25') AS TOTAL_YEARS

--8. Write a query to find out total number of hours between 25-Jan-12 7:00 and 26-Jan-12 10:30.

SELECT DATEDIFF(HOUR, '2012-01-25 07:00:00', '2012-01-26 10:30:00') AS TOTAL_HOURS;

--9. Write a query to extract Day, Month, Year from given date 12-May-16.

SELECT
    DAY('2016-05-12') AS DAY,
    MONTH('2016-05-12') AS MONTH,
    YEAR('2016-05-12') AS YEAR

--10. Write a query that adds 5 years to current date.

SELECT DATEADD(YEAR, 5, GETDATE()) AS NEW_DATE

--PART C

--11. Write a query to subtract 2 months from current date.

SELECT DATEADD(MONTH, -2, GETDATE()) AS NEW_DATE

--12. Extract month from current date using datename () and datepart () function.

SELECT
    DATENAME(MONTH, GETDATE()) AS MONTH_NAME,
    DATEPART(MONTH, GETDATE()) AS MONTH_NUMBER

--13. Write a query to find out last date of current month.

SELECT EOMONTH(GETDATE()) AS LAST_DATE

--14. Write a query to display date & time after 30 days from today.

SELECT DATEADD(DAY, 30, GETDATE()) AS NEW_DATE

--15. Calculate your age in years and months.

SELECT
    DATEDIFF(YEAR, '2006-10-11', GETDATE()) AS AGE_YEARS,
    DATEDIFF(MONTH, '2006-10-11', GETDATE()) % 12 AS AGE_MONTHS