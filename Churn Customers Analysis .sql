--CHURN CUSTOMERS ANALYSIS--

-- All KPIs of churn customers analysis--
SELECT 
COUNT(customer_id) AS TotalCustomers ,
--Total Customers--
COUNT(CASE WHEN churn=1 THEN 1 END ) AS ChurnCustomers,
--Churn Customers--
SUM(CASE WHEN churn=1 THEN monthly_recharge_inr END ) AS RevenueLoss,
--Revenue Loss--
AVG(CASE WHEN churn=1 THEN monthly_recharge_inr END ) AS  AVGRevenueLoss,
--Avg Revenue Loss
AVG(tenure_months) AS AVGTenureMonths
--Avg Tenure Months 
FROM Churn_Customers

--Churn Customers By Telecom Company--
--BSNL churn Customers analysis--
SELECT
    COUNT(CASE 
        WHEN churn = 1 
        AND telecom_partner = 'BSNL' 
        THEN 1 
    END) AS BSNLChurnCustomers,
    CAST(
        COUNT(CASE 
            WHEN churn = 1 
            AND telecom_partner = 'BSNL' 
            THEN 1 
        END) * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS BSNLpercentage
FROM Churn_Customers;

--Reliance Jio churn customers  Analysis--
SELECT
    COUNT(CASE WHEN churn = 1 
        AND telecom_partner = 'Reliance Jio' 
        THEN 1 
    END) AS JIOChurnCustomers,
    CAST(
        COUNT(CASE 
            WHEN churn = 1 
            AND telecom_partner = 'Reliance Jio' 
            THEN 1 
        END) * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS RelianceJioPrecentage 
FROM Churn_Customers;

--Vodafone Idea Churn Customers Analysis--
SELECT
    COUNT(CASE 
        WHEN churn = 1 
        AND telecom_partner = 'Vodafone Idea' 
        THEN 1 
    END) AS VIChurnCustomers,
    CAST(
        COUNT(CASE 
            WHEN churn = 1 
            AND telecom_partner = 'Vodafone Idea' 
            THEN 1 
        END) * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS VIpercentage
FROM Churn_Customers;

--Airtel Churn Customers Analysis--
SELECT
    COUNT(CASE 
        WHEN churn = 1 
        AND telecom_partner = 'Airtel' 
        THEN 1 
    END) AS AirtelChurnCustomers,
    CAST(
        COUNT(CASE 
            WHEN churn = 1 
            AND telecom_partner = 'Airtel' 
            THEN 1 
        END) * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS Airtelpercentage
FROM Churn_Customers;

--Churn Customers Analysis By gender--
--Female Churn Customers Analysis--
SELECT
    COUNT(CASE 
        WHEN churn = 1 
        AND gender= 'F' 
        THEN 1 
    END) AS FemaleChurnCustomers,
    CAST(
        COUNT(CASE 
            WHEN churn = 1 
            AND gender= 'F'  
            THEN 1 
        END) * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS Femalepercentage
FROM Churn_Customers;

--Male Churn Customer Analysis--
SELECT
    COUNT(CASE 
        WHEN churn = 1 
        AND gender= 'M' 
        THEN 1 
    END) AS FemaleChurnCustomers,
    CAST(
        COUNT(CASE 
            WHEN churn = 1 
            AND gender= 'M'  
            THEN 1 
        END) * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS Femalepercentage
FROM Churn_Customers;

--Churn Customers By year--
SELECT YEAR(registration_date) AS Years,
       COUNT(customer_id) AS TotalCustomers
FROM Churn_Customers
WHERE churn=1
GROUP BY
YEAR(registration_date)
ORDER BY Years ASC;

--Churn Customers By Age Segment --
SELECT
    COUNT(CASE 
        WHEN age BETWEEN 18 AND 29 AND churn =1  
        THEN 1 
    END) AS BELOW30ChurnCustomers,
    COUNT(CASE 
        WHEN age BETWEEN 30 AND 50 AND churn =1  
        THEN 1 
    END) AS ABOVE30ChurnCustomers,
    COUNT(CASE 
        WHEN age >50 AND churn =1  
        THEN 1 
    END) AS ABOVE50ChurnCustomers

 FROM Churn_Customers

 --Churn Customers By State--
SELECT state,
COUNT(customer_id) AS TotalCustomers
FROM Churn_Customers
WHERE churn=1
GROUP BY state
ORDER BY state ASC;







