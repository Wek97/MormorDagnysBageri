-- ======================= Leverantörsinformation =======================

SELECT 
    SupplierName AS Leverantör,
    FirstName || ' ' || LastName AS Kontaktperson,
    Role AS Ansvarsroll,
    Email,
    Phone AS Telefon,
    AddressLine AS Adress,
    PostalCode AS Postkod,
    City AS Stad

FROM Suppliers 
INNER JOIN SupplierContacts ON Suppliers.Id = SupplierContacts.SupplierId
INNER JOIN Addresses ON Suppliers.Id = Addresses.SupplierId;