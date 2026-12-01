CASE
    WHEN condition_1 THEN result_1
    WHEN condition_2 THEN result_2
    ...
    ELSE result_default
END AS "New_Column_Alias"

SELECT "ssot__AccountId__c",
       "ssot__AnnualRevenueAmount__c",
       CASE
           WHEN "ssot__AnnualRevenueAmount__c" > 100000 THEN 'High-Value'
           WHEN "ssot__AnnualRevenueAmount__c" IS NULL THEN 'Unqualified'
           ELSE 'Standard'
       END AS "Account_Segment"
FROM "ssot__Account__dlm"

SELECT TRIM(UPPER("ssot__FirstName__c")) AS "Clean_FirstName"
FROM "ssot__Individual__dlm"

SELECT "std__ProductCode__c",
       SUBSTRING("std__ProductCode__c", 1, 3) AS "Product_Family"
FROM "std__Product__dlm"

WITH HighValueAccounts AS (
  SELECT "ssot__Id__c"
  FROM "ssot__Account__dlm"
  WHERE "ssot__AnnualRevenue__c" > 100000
)
SELECT AVG(o."OrderTotalAmount__c") AS "Avg_HighValue_Order_Amount"
FROM "ssot__SalesOrder__dlm" o
INNER JOIN HighValueAccounts h ON o."ssot__AccountId__c" = h."ssot__Id__c"

SELECT "ssot__FirstName__c",
       "ssot__LastName__c"
FROM "ssot__Individual__dlm" i
WHERE EXISTS (
  SELECT 1
  FROM "ssot__SalesOrder__dlm" o
  WHERE o."ssot__IndividualId__c" = i."ssot__Id__c"
)

WHERE NOT EXISTS (
  SELECT 1
  FROM "ssot__SalesOrder__dlm" o
  WHERE o."ssot__IndividualId__c" = i."ssot__Id__c"
)