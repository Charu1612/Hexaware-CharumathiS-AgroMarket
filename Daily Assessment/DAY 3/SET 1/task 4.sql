SELECT *
FROM Supplier
WHERE supplier_id = 1;

UPDATE Supplier
SET supplier_phone = '9998887770'
WHERE supplier_id = 1;

SELECT *
FROM Supplier
WHERE supplier_id = 1;

SELECT *
FROM Inventory
WHERE SKU = 'P009';

DELETE FROM Product
WHERE SKU = 'P009';

SELECT *
FROM Product
WHERE SKU = 'P009';

SELECT *
FROM Inventory
WHERE SKU = 'P009';

SELECT * FROM Supplier;

SELECT * FROM Product;

SELECT * FROM Inventory;






