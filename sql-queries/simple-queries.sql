SELECT *
FROM ssot__Individual__dlm

SELECT ssot__FirstName__c,
       ssot__Id__c
FROM ssot__Individual__dlm

/*
This query retrieves all essential individual
records for Cara Ng's initial customer report.
The field list is explicit for performance optimization.
*/
SELECT ssot__FirstName__c,
       ssot__LastName__c,
       ssot__Id__c, -- Individual ID is critical for matching with other systems
	KQ_Id__c
FROM ssot__Individual__dlm
LIMIT 10