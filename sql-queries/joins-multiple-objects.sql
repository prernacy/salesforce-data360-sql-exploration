SELECT i."ssot__FirstName__c",
       i."ssot__LastName__c",
       e."ssot__EmailAddress__c"
FROM "ssot__Individual__dlm" i
INNER JOIN "ssot__ContactPointEmail__dlm" e
  ON i."ssot__Id__c" = e."ssot__PartyId__c"

  SELECT i."ssot__FirstName__c",
       i."ssot__LastName__c",
       e."ssot__EmailAddress__c"
FROM "ssot__Individual__dlm" i
LEFT JOIN "ssot__ContactPointEmail__dlm" e
  ON i."ssot__Id__c" = e."ssot__PartyId__c"

  ON i."ssot__Id__c" = e."ssot__IndividualId__c"
  AND i."KQ_Id__c" IS NOT DISTINCT FROM c."KQ_PartyId__c"