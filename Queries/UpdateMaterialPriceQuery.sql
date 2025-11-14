-- Uppdaterar priset på smör från KåKå AB

UPDATE SupplierMaterials
SET PricePerKg = 60.00
WHERE SupplierId = 1 AND MaterialId = 4;