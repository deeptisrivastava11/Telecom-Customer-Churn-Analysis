
--CUSTOMER SEGMENTATION ANALYSIS--
--ALL KEY PERFORMANCE INDICATORS ANALYSIS --

SELECT
   COUNT(*) AS Total_Customers ,--Total number of customers --
    CAST(
        SUM(CASE
            WHEN gender = 'M' THEN 1.0
            ELSE 0
        END) * 100.0 / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS Male_Percentage ,--PERCENTAGE OF MALE CUSTOMERS--

 CAST(
        SUM(CASE
            WHEN gender = 'F' THEN 1.0
            ELSE 0
        END) * 100.0 / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS Female_Perc,--PERCENTAGE OF FEMALE CUSTOMERS--

 CAST(
        SUM(CASE
            WHEN age < 30 THEN 1 
            ELSE 0
        END) * 100.0 / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS Below_30,--Percentage of Below_30--

 CAST(
        SUM(CASE
            WHEN age BETWEEN 30 AND  50 THEN 1 
            ELSE 0
        END) * 100.0 / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS Above_30, --Percentage of Above 30 yrs--
 CAST(
        SUM(CASE
            WHEN age > 50 THEN 1 
            ELSE 0
        END) * 100.0 / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS Above_50  -- Percentage of Above the 50 yr--
FROM Churn_Customers;


-- Total Customers By Age Segments--
SELECT
COUNT(CASE WHEN age BETWEEN 30 AND 50 THEN 1 END)
AS Below_30,--Below_30.
COUNT(CASE WHEN age < 30  THEN 1 END) 
AS Above_30,--Above_30.
COUNT(CASE WHEN age >50 THEN 1 END) 
AS Above_30--Above_50.
From Churn_Customers;

-- Total Customers By Plan_Type
SELECT
SUM(CASE WHEN plan_type = 'Prepaid'THEN 1 END)
AS Prepaid_Customers,
CAST 
(SUM(CASE WHEN plan_type = 'Prepaid'THEN 1 END)*100.0 /COUNT(*)
AS Decimal(10,2))AS Prepaid_Perc,
--Prepaid Plan type analysis.--
SUM(CASE WHEN plan_type = 'Postpaid'THEN 1 END)
AS Prepaid_Customers,
CAST 
(SUM(CASE WHEN plan_type = 'Postpaid'THEN 1 END)*100.0 /COUNT(*)
AS Decimal(10,2))AS Postpaid_Perc
--Postpaid Plan type analysis--
From Churn_Customers;

--Total Customers By Telecom Company--
SELECT 
SUM( CASE WHEN telecom_partner ='BSNL'
THEN 1 END) AS BSNL,
SUM( CASE WHEN telecom_partner ='Reliance Jio'
THEN 1 END) AS Reliance_Jio,
SUM( CASE WHEN telecom_partner ='Airtel'
THEN 1 END) AS Airtel,
SUM( CASE WHEN telecom_partner ='Vodafone Idea'
THEN 1 END) AS vodafone_Idea
FROM Churn_Customers;

--Total Customers By Gender And Age Segment --
SELECT
COUNT(CASE WHEN age BETWEEN 30 AND 50 AND gender='F' THEN 1 END)
AS Below_30,--Below_30.
COUNT(CASE WHEN age < 30 AND gender='F' THEN 1 END) 
AS Above_30,--Above_30.
COUNT(CASE WHEN age >50 AND gender='F'THEN 1 END) 
AS Above_30--Above_50.
From Churn_Customers;
--Female analysis --
SELECT
COUNT(CASE WHEN age BETWEEN 30 AND 50 AND gender='M' THEN 1 END)
AS Below_30,--Below_30.
COUNT(CASE WHEN age < 30 AND gender='M' THEN 1 END) 
AS Above_30,--Above_30.
COUNT(CASE WHEN age >50 AND gender='M'THEN 1 END) 
AS Above_30--Above_50.
From Churn_Customers;
--Male analysis--

--Total Customers by year and by previous year--
SELECT
    CurrentYear,
    Total_Customers,
    LAG(Total_Customers) OVER (
        ORDER BY CurrentYear
    ) AS PreviousYear
FROM
(
    SELECT
        YEAR(registration_date) AS CurrentYear,
        COUNT(customer_id) AS Total_Customers
    FROM Churn_Customers
    GROUP BY YEAR(registration_date)
) AS A
ORDER BY CurrentYear ASC;