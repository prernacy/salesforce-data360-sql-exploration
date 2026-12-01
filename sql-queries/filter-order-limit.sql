SELECT "ssot__FirstName__c",
       "ssot__LastName__c",
       "ssot__CreatedDate__c"
FROM "ssot__Individual__dlm"
WHERE "ssot__createdDate__c" > DATE '2024-01-01'
AND "ssot__BirthDate__c" IS NULL

SELECT "ssot__FirstName__c", "ssot__LastName__c"
FROM "ssot__Individual__dlm"
WHERE "ssot__LastName__c" LIKE 'S%'

SELECT "ssot__FirstName__c", "ssot__CreatedDate__c"
FROM "ssot__Individual__dlm"
ORDER BY "ssot__CreatedDate__c" DESC

SELECT "ssot__FirstName__c", "ssot__CreatedDate__c"
FROM "ssot__Individual__dlm"
ORDER BY "ssot__CreatedDate__c" DESC
LIMIT 20