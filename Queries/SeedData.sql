

-- ============================ Suppliers, Contacts och Addresses ============================


INSERT INTO
    Suppliers (SupplierName)

VALUES 
    ('KåKå AB'),
    ('Lantmännen AB'),
    ('Bakels Sweden AB');

INSERT INTO 
    SupplierContacts (SupplierId, FirstName, LastName, Email, Phone, Role)

VALUES
    (1, 'Lisa', 'Larsson', 'info@kaka.se', '010-4849900', 'Försäljning'),
    (2, 'Monica', 'Zetterlund', 'info@lantmannen.se', '010-5562200', 'Försäljning'),
    (3, 'Uno', 'Svenningson', 'info@bakelsweden.se', '031-7553500', 'Försäljning');

INSERT INTO
    Addresses (SupplierId,AddressLine,PostalCode,City)

VALUES 
    (1,'Kastanjevägen 17','23535','Lomma'),
    (2,'Bassängkajen 14','21118','Malmö'),
    (3, 'Von Utfallsgatan 26', '41505','Göteborg');


-- ============================ RawMaterials ============================


INSERT INTO
    RawMaterials (ArticleNumber, MaterialName)

VALUES 
    ('RM11', 'Vetemjöl'),       -- 1
    ('RM46','Strösocker'),      -- 2
    ('RM24', 'Bakpulver'),      -- 3
    ('RM87', 'Smör'),           -- 4  
    ('RM43', 'Vit Choklad'),    -- 5
    ('RM02', 'Färskost'),       -- 6
    ('RM49', 'Ägg'),            -- 7
    ('RM06', 'Salt'),           -- 8
    ('RM17', 'Jäst'),           -- 9
    ('RM19', 'Malen Kanel'),    -- 10
    ('RM91', 'Mörk Choklad'),   -- 11
    ('RM98', 'Sötmandel');      -- 12


-- ============================ SupplierMaterials ============================


INSERT INTO
    SupplierMaterials (SupplierId,MaterialId,PricePerKg)

VALUES 
    -- KåKå
    (1, 1,  12.50),     -- Vetemjöl
    (1, 2,  13.90),     -- Strösocker
    (1, 4,  65.00),     -- Smör
    (1, 7,  25.00),     -- Ägg
    (1, 9,  34.00),     -- Jäst
    (1, 10, 85.00),     -- Malen Kanel

    -- Lantmännen
    (2, 1,  10.90),     -- Vetemjöl
    (2, 2,  12.90),     -- Strösocker
    (2, 3,  41.00),     -- Bakpulver
    (2, 4,  61.00),     -- Smör
    (2, 6,  80.00),     -- Färskost
    (2, 12, 149.00),    -- Sötmandel

    -- Bakels Sweden
    (3, 5,  120.00),     -- Vit Choklad
    (3, 11, 115.00);     -- Mörk Choklad


-- ============================ Products ============================

INSERT INTO
    Products (ProductName, ProductDescription)

VALUES 
    ('Mormors Cheesecake', 'Farligt krämig Cheesecake, toppad med citronzest'),
    ('Kanelbullar, på mormors vis', 'Syndigt läckra bullar med extremt mycket kanelfyllning'),
    ('Dagnys Biskvier', 'Tråkig på utsidan, men det är den krämiga insidan som räknas');


-- ============================ Recipes ============================


INSERT INTO
    Recipes (productId)

VALUES
    (1),
    (2),
    (3);


-- ============================ RecipeIngredients ============================

-- Mormors Cheesecake (Recept 1)
INSERT INTO 
    RecipeIngredients (RecipeId, MaterialId, QtyKg)
VALUES
    (1, 6,  0.600),
    (1, 2,  0.150),
    (1, 7,  0.150),
    (1, 4,  0.100),
    (1, 5,  0.150);

-- Kanelbullar (Recept 2)
INSERT INTO
    RecipeIngredients (RecipeId, MaterialId, QtyKg)
VALUES
    (2, 1,  0.450),
    (2, 9,  0.050),
    (2, 4,  0.100),
    (2, 8,  0.008),
    (2, 10, 0.020),
    (2, 2,  0.080);

-- Biskvier (Recept 3)
INSERT INTO
    RecipeIngredients (RecipeId, MaterialId, QtyKg)
VALUES
    (3, 12, 0.200),
    (3, 2,  0.150),
    (3, 4,  0.150),
    (3, 11, 0.200);


-- ============================ PurchaseOrders ============================

INSERT INTO
    PurchaseOrders (SupplierId)
VALUES
    (1),
    (2);


-- ============================ PurchaseOrderLines ============================

INSERT INTO
    PurchaseOrderLines(OrderId, LineNo, MaterialId, QtyKg, UnitPricePerKg)
VALUES
-- Order 1 från KåKå
    (1, 1, 1, 100.0, 12.50),
    (1, 2, 2, 50.0,  13.90),
    (1, 3, 4, 20.0,  65.00),

-- Order 2 från Lantmännen
    (2, 1, 3, 10.0,  41.00),
    (2, 2, 6, 10.0,  80.00),
    (2, 3, 12, 5.0,  149.00); 


-- ============================ Inventory ============================

INSERT INTO 
    Inventory(MaterialId, OnHandKg)
VALUES
    (1, 120.0),
    (2,  60.0),
    (3,  10.0),
    (4,  25.0),
    (5,   5.0),
    (6,   8.0),
    (7,   5.0),
    (8,   2.0),
    (9,   8.0),
    (10,  3.0),
    (11,  6.0),
    (12,  7.0);