USE RetailInventoryDB;

INSERT INTO Supplier (supplier_id, supplier_name, supplier_phone) VALUES
(1, 'ABC Suppliers', '9876543210'),
(2, 'Global Traders', '9876543211'),
(3, 'Fresh Products Ltd', '9876543212'),
(4, 'Tech Distributors', '9876543213'),
(5, 'Smart Wholesale', '9876543214'),
(6, 'Prime Suppliers', '9876543215'),
(7, 'City Distributors', '9876543216'),
(8, 'Best Goods', '9876543217'),
(9, 'Metro Suppliers', '9876543218'),
(10, 'Quality Traders', '9876543219');

INSERT INTO Warehouse (warehouse_id, warehouse_name, location) VALUES
(1, 'Central Warehouse', 'Chennai'),
(2, 'North Warehouse', 'Coimbatore'),
(3, 'South Warehouse', 'Madurai'),
(4, 'East Warehouse', 'Trichy'),
(5, 'West Warehouse', 'Salem'),
(6, 'City Warehouse', 'Erode'),
(7, 'Main Warehouse', 'Tirunelveli'),
(8, 'Storage Unit A', 'Thanjavur'),
(9, 'Storage Unit B', 'Vellore'),
(10, 'Storage Unit C', 'Tiruppur');

INSERT INTO Category (category_id, category_name) VALUES
(1, 'Electronics'),
(2, 'Clothing'),
(3, 'Groceries'),
(4, 'Furniture'),
(5, 'Footwear'),
(6, 'Books'),
(7, 'Beauty'),
(8, 'Sports'),
(9, 'Toys'),
(10, 'Home Appliances');

INSERT INTO Product (SKU, product_name, category_id, supplier_id) VALUES
('P001', 'Laptop', 1, 4),
('P002', 'Cotton Shirt', 2, 2),
('P003', 'Rice Bag', 3, 3),
('P004', 'Office Chair', 4, 5),
('P005', 'Running Shoes', 5, 1),
('P006', 'Python Book', 6, 6),
('P007', 'Face Cream', 7, 7),
('P008', 'Football', 8, 8),
('P009', 'Toy Car', 9, 9),
('P010', 'Mixer Grinder', 10, 10);

INSERT INTO Inventory
(inventory_id, SKU, warehouse_id, quantity, reorder_level)
VALUES
(1, 'P001', 1, 50, 10),
(2, 'P002', 2, 100, 20),
(3, 'P003', 3, 200, 30),
(4, 'P004', 4, 40, 10),
(5, 'P005', 5, 75, 15),
(6, 'P006', 6, 60, 10),
(7, 'P007', 7, 90, 20),
(8, 'P008', 8, 120, 25),
(9, 'P009', 9, 150, 30),
(10, 'P010', 10, 80, 15);

SELECT * FROM Supplier;

SELECT * FROM Warehouse;

SELECT * FROM Category;

SELECT * FROM Product;

SELECT * FROM Inventory;

-- Duplicate key violation
INSERT INTO Supplier
(supplier_id, supplier_name, supplier_phone)
VALUES
(1, 'New Supplier', '9000000001');

-- Foreign Key violation
INSERT INTO Product
(SKU, product_name, category_id, supplier_id)    
VALUES
    ('P011', 'Smart Watch', 99, 1);

-- Negative quantity violation
INSERT INTO Inventory
(SKU, warehouse_id, quantity, reorder_level)
VALUES
('P001', 2, -10, 5);

-- NULL in a mandatory column
INSERT INTO Supplier
(supplier_id, supplier_name, supplier_phone)
VALUES
(11, NULL, '9000000011');

SELECT COUNT(*) AS Supplier_Count FROM Supplier;
SELECT COUNT(*) AS Warehouse_Count FROM Warehouse;
SELECT COUNT(*) AS Category_Count FROM Category;
SELECT COUNT(*) AS Product_Count FROM Product;
SELECT COUNT(*) AS Inventory_Count FROM Inventory;




