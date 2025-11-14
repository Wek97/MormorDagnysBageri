-- ======================== Innehåll hos leverantör ========================

SELECT
    SupplierName AS Leverantör,
    ArticleNumber AS Artikelnummer,
    MaterialName AS Material,
    PricePerKg AS Kilopris
FROM Suppliers 
INNER JOIN SupplierMaterials ON Suppliers.Id = SupplierMaterials.SupplierId
INNER JOIN RawMaterials ON SupplierMaterials.MaterialId = RawMaterials.Id;