SELECT COUNT(*) AS "Total_Orders",
       SUM("ssot__GrandTotalAmount__c") AS "Total_Revenue",
       AVG("ssot__GrandTotalAmount__c") AS "Average_Order_Value"
FROM "ssot__SalesOrder__dlm"

SELECT "ssot__CountryId__c" AS "Country",
       AVG("ssot__GrandTotalAmount__c") AS "Average_Order_Value"
FROM "ssot__SalesOrder__dlm"
GROUP BY "ssot__CountryId__c"

SELECT "ssot__CountryId__c" AS "Country",
       AVG("ssot__GrandTotalAmount__c") AS "Average_Order_Value"
FROM "ssot__SalesOrder__dlm"
GROUP BY "ssot__CountryId__c"
HAVING AVG("ssot__GrandTotalAmount__c") > 500