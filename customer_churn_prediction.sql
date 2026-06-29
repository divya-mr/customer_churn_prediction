CREATE DATABASE if not exists Customer_Churn_Analysis;
USE anti_counterfeit;
CREATE TABLE if not exists customer_churn (
    CustomerID INT PRIMARY KEY,
    Churn TINYINT,
    Tenure INT,
    PreferredLoginDevice VARCHAR(50),
    CityTier INT,
    WarehouseToHome INT,
    PreferredPaymentMode VARCHAR(50),
    Gender VARCHAR(10),
    HourSpendOnApp INT,
    NumberOfDeviceRegistered INT,
    PreferedOrderCat VARCHAR(50),
    SatisfactionScore INT,
    MaritalStatus VARCHAR(20),
    NumberOfAddress INT,
    Complain TINYINT,
    OrderAmountHikeFromlastYear INT,
    CouponUsed INT,
    OrderCount INT,
    DaySinceLastOrder INT,
    CashbackAmount DECIMAL(10,2)
);
SELECT COUNT(*) AS Total_Customers
FROM data_ecommerce_customer_churn;
SELECT COUNT(*) AS Churned_Customers
FROM data_ecommerce_customer_churn
WHERE Churn = 1;
SELECT
ROUND((SUM(Churn) * 100.0) / COUNT(*), 2) AS Churn_Rate
FROM data_ecommerce_customer_churn;
SELECT
ROUND(AVG(Tenure), 2) AS Average_Tenure
FROM data_ecommerce_customer_churn;
SELECT
MaritalStatus,
COUNT(*) AS Total_Customers,
SUM(Churn) AS Churned_Customers,
ROUND((SUM(Churn) * 100.0) / COUNT(*), 2) AS Churn_Rate
FROM data_ecommerce_customer_churn
GROUP BY MaritalStatus;
SELECT
Complain,
COUNT(*) AS Total_Customers,
SUM(Churn) AS Churned_Customers,
ROUND((SUM(Churn) * 100.0) / COUNT(*), 2) AS Churn_Rate
FROM data_ecommerce_customer_churn
GROUP BY Complain;
SELECT * FROM data_ecommerce_customer_churn;

SELECT 
       Tenure,
       CASE
           WHEN Tenure <= 6 THEN 'New Customer'
           WHEN Tenure <= 12 THEN 'Regular Customer'
           ELSE 'Loyal Customer'
       END AS Customer_Type
FROM data_ecommerce_customer_churn;

SELECT 
       CashbackAmount,
       CASE
           WHEN CashbackAmount < 150 THEN 'Low Cashback'
           WHEN CashbackAmount BETWEEN 150 AND 250 THEN 'Medium Cashback'
           ELSE 'High Cashback'
       END AS Cashback_Category
FROM data_ecommerce_customer_churn;

SELECT PreferedOrderCat,
       COUNT(*) AS Total_Customers
FROM data_ecommerce_customer_churn
GROUP BY PreferedOrderCat
HAVING COUNT(*) > 500;

SELECT
PreferedOrderCat,
COUNT(*) AS Total_Customers
FROM data_ecommerce_customer_churn
GROUP BY PreferedOrderCat
HAVING COUNT(*) > 500;

SELECT *
FROM data_ecommerce_customer_churn
WHERE CashbackAmount >
(
SELECT AVG(CashbackAmount)
FROM data_ecommerce_customer_churn
);

SELECT 
       Tenure
FROM data_ecommerce_customer_churn
WHERE Tenure >
(
SELECT AVG(Tenure)
FROM data_ecommerce_customer_churn
);

WITH Cashback_CTE AS
(
SELECT 
       CashbackAmount
FROM data_ecommerce_customer_churn
)
SELECT *
FROM Cashback_CTE
ORDER BY CashbackAmount DESC
LIMIT 10;

SELECT 
       CashbackAmount,
       RANK() OVER(ORDER BY CashbackAmount DESC) AS Cashback_Rank
FROM data_ecommerce_customer_churn;