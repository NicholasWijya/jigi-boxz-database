-- SIMULASI
-- Insert data into MsElectronicProductCategory
INSERT INTO MsElectronicProductCategory (CategoryID, ProductCategoryName) VALUES
('CT001', 'Mobile Phones'),
('CT002', 'Flagship Phones');

-- Insert data into MsElectronicProduct
INSERT INTO MsElectronicProduct (ProductID, CategoryID, ProductName, ProductPrice, ProductWeight, ProductStock) VALUES
('PT016', 'CT001', 'Xiaomi Redmi 10A', 1700, 150, 11),
('PT017', 'CT002', 'Infinix GT 20 Pro Flagship Launch', 2000, 188, 20);

-- Insert data into MsStaff
INSERT INTO MsStaff (StaffID, StaffName, StaffEmail, StaffGender, StaffDOB, StaffAddress) VALUES
('ST011', 'Riko Indra', 'riko.indra@example.com', 'Male', '1985-01-19', '732 Recent Sisir'),
('ST012', 'Jenika Moi', 'jenika.moi@example.com', 'Female', '1988-03-15', '126 Blue Print');

-- Insert data into MsCustomer
INSERT INTO MsCustomer (CustomerID, CustomerName, CustomerGender, CustomerEmail, CustomerDOB, CustomerAddress) VALUES
('CU013', 'Widi Yunie', 'Female', 'widi.yunie@example.com', '1999-03-11', '136 Merbabu Pino'),
('CU014', 'Marlie Jie', 'Male', 'Marlie.jie@example.com', '1995-01-15', '328 Sky Star'),
('CU015', 'Alvin Charlie', 'Male', 'alvin.charlie@example.com', '1988-07-20', '749 Ocleen Very');

-- Insert data into MsVendor
INSERT INTO MsVendor (VendorID, VendorName, VendorGender, VendorEmail, VendorDOB, VendorAddress) VALUES
('VR011', 'Kang Counter', 'Male', 'kangcounter@example.com', '1975-12-31', '101 Loka Drive'),
('VR012', 'Beelin Square', 'Female', 'beelinsquare@example.com', '1980-05-25', '293 Printer Press');

-- Insert data into Sale
-- Widi Yunie buys 2 Xiaomi Redmi 10A
-- Marlie Jie buys 1 Infinix GT 20 Pro Flagship Launch
-- Alvin Charlie buys 3 Xiaomi Redmi 10A
INSERT INTO SaleHeader (SaleID, StaffID, CustomerID, TransactionDate) VALUES
('SH027', 'ST011', 'CU013', '2024-06-11'), 
('SH028', 'ST012', 'CU014', '2024-06-13'), 
('SH029', 'ST012', 'CU015', '2024-06-13'); 

-- Insert data into SaleDetail
INSERT INTO SaleDetail (SaleID, ProductID, Quantity) VALUES
('SH019', 'PT016', 2),
('SH020', 'PT017', 1),
('SH021', 'PT016', 3);

-- Update ProductStock in MsElectronicProduct table after sales
-- 5 Xiaomi Redmi 10A sold
-- 1 Infinix GT 20 Pro Flagship Launch
UPDATE MsElectronicProduct 
SET ProductStock = ProductStock - 5 
WHERE ProductID = 'PT016';

UPDATE MsElectronicProduct 
SET ProductStock = ProductStock - 1 
WHERE ProductID = 'PT017'; 

-- Insert data into Purchase
-- Kang Counter supplies 8 Xiaomi Redmi 10A
-- Beelin Square supplies 5 Xiaomi Redmi 10A
-- Beelin Square supplies 5 Infinix GT 20 Pro Flagship Launch
INSERT INTO PurchaseHeader (PurchaseID, StaffID, VendorID, PurchaseDate) VALUES
('PH017', 'ST011', 'VR012', '2024-05-15'), 
('PH018', 'ST012', 'VR011', '2024-06-01'); 


-- Insert data into PurchaseDetail
INSERT INTO PurchaseDetail (PurchaseID, ProductID, Quantity) VALUES
('PH017', 'PT016', 8),
('PH018', 'PT016', 5),
('PH018', 'PT017', 5);

-- Update ProductStock in MsElectronicProduct table after purchases
-- 13 Xiaomi Redmi 10A purchased
-- 5 XInfinix GT 20 Pro Flagship Launch
UPDATE MsElectronicProduct 
SET ProductStock = ProductStock + 13
WHERE ProductID = 'PT016'; 

UPDATE MsElectronicProduct 
SET ProductStock = ProductStock + 5 
WHERE ProductID = 'PT017'; 
