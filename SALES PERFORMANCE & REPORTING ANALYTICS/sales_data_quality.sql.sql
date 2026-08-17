-- Profile missing and anomalous records
SELECT Region, COUNT(*) as Total_Records,
       SUM(CASE WHEN Total_Sales IS NULL OR Total_Sales < 0 THEN 1 ELSE 0 END) as Invalid_Sales_Records
FROM Sales_Data GROUP BY Region;

-- Revenue Performance
SELECT Product_Category, SUM(Total_Sales) AS Revenue
FROM Sales_Data WHERE Fulfillment_Status != 'Exception'
GROUP BY Product_Category ORDER BY Revenue DESC;