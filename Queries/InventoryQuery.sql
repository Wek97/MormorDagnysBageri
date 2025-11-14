-- ================== Lagersaldo ==================

SELECT
    ArticleNumber AS Artikelnummer,
    MaterialName AS Material,
    OnHandKg AS Kg
FROM RawMaterials
INNER JOIN Inventory ON RawMaterials.Id = Inventory.MaterialId;