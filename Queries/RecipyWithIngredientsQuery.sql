-- ==================== Recept med ingredienser ====================

SELECT
    ProductName AS Produktnamn,
    ProductDescription AS Produktbeskrivning,
    QtyKg,
    ArticleNumber AS Artikelnummer,
    MaterialName AS Ingredienser
FROM Products 
INNER JOIN Recipes ON Products.Id = Recipes.ProductId
INNER JOIN RecipeIngredients ON Recipes.Id = RecipeIngredients.RecipeId
INNER JOIN RawMaterials ON RecipeIngredients.MaterialId = RawMaterials.Id;

-- WHERE ProductName = 'Mormors Cheesecake'



-- =========== Listar råmaterial där lagersaldot är under specifik vikt ============
SELECT
    MaterialName AS Råvara,
    OnHandKg AS Lagersaldo
FROM RawMaterials
INNER JOIN Inventory ON RawMaterials.Id = Inventory.MaterialId
WHERE OnHandKg < 10;
