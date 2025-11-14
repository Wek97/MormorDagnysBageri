-- Lägg till ny råvara...

INSERT INTO 
    RawMaterials (ArticleNumber, MaterialName)
VALUES
    ('RM54', 'Vispgrädde');

INSERT INTO 
    SupplierMaterials (SupplierId, MaterialId, PricePerKg)
VALUES
    (3, 13, 50.00);

INSERT INTO 
    Inventory (MaterialId, OnHandKg)
VALUES
    (13, 12.0);
