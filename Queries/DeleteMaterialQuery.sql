-- Ta bort Vispgrädde... Först SupplierMaterials och Inventory
-- för att till slut ta bort den från RawMaterials för att inte få
-- "foreign key constract failed"

-- Efter ny insert av "Vispgrädde" på RawMaterials får den dock ett nytt Id(14),
-- eftersom Id 13 inte går att återanvända. Detta får man vara uppmärksam på
-- när man fyller Id i MaterialId under "InsertQueries".
DELETE FROM SupplierMaterials
WHERE MaterialId = (SELECT Id FROM RawMaterials WHERE MaterialName = 'Vispgrädde');

DELETE FROM Inventory
WHERE MaterialId = (SELECT Id FROM RawMaterials WHERE MaterialName = 'Vispgrädde');

DELETE FROM RawMaterials
WHERE MaterialName = 'Vispgrädde';