-- ====================== Inköpsorder ======================
SELECT
    PurchaseOrders.Id AS OrderID,
    OrderDate AS Orderdatum,
    SupplierName AS Leverantör,
    LineNo,
    MaterialName AS Materialnamn,
    QtyKg,
    UnitPricePerKg AS Kilopris,
    PurchaseOrderLines.QtyKg * PurchaseOrderLines.UnitPricePerKg AS Radsumma
FROM PurchaseOrders
INNER JOIN Suppliers ON PurchaseOrders.SupplierId = Suppliers.Id
INNER JOIN PurchaseOrderLines ON PurchaseOrders.Id = PurchaseOrderLines.OrderId
INNER JOIN RawMaterials ON PurchaseOrderLines.MaterialId = RawMaterials.Id;


-- ====================== Totalsumma ======================
SELECT 
    SUM(PurchaseOrderLines.QtyKg * PurchaseOrderLines.UnitPricePerKg) AS TOTALSUMMA
FROM PurchaseOrders
INNER JOIN PurchaseOrderLines ON PurchaseOrders.Id = PurchaseOrderLines.OrderId;