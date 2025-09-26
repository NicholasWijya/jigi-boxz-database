CREATE DATABASE JigiBoxZ
GO
USE JigiBoxZ
GO

-- Master Table for Staff
CREATE TABLE MsStaff (
    StaffID VARCHAR(5) PRIMARY KEY CHECK (StaffID LIKE 'ST[0-9][0-9][0-9]'),
    StaffName VARCHAR(50) NOT NULL,
    StaffEmail VARCHAR(50) NOT NULL,
    StaffGender VARCHAR(50) CHECK (StaffGender IN ('Male', 'Female')) NOT NULL ,
    StaffDOB DATE CHECK (StaffDOB < '2000-01-01')  NOT NULL,
    StaffAddress VARCHAR(50) NOT NULL
);

-- Master Table for Customer 
CREATE TABLE MsCustomer (
    CustomerID VARCHAR(5) PRIMARY KEY CHECK (CustomerID LIKE 'CU[0-9][0-9][0-9]'), 
    CustomerName VARCHAR(50) NOT NULL,
    CustomerGender VARCHAR(50) CHECK (CustomerGender IN ('Male', 'Female')) NOT NULL,
    CustomerEmail VARCHAR(50) NOT NULL,
    CustomerDOB DATE CHECK (CustomerDOB < '2000-01-01') NOT NULL,
    CustomerAddress VARCHAR(50) NOT NULL
);

-- Master Table for Vendor 
CREATE TABLE MsVendor (
    VendorID CHAR(5) PRIMARY KEY CHECK (VendorID LIKE 'VR[0-9][0-9][0-9]'),
    VendorName VARCHAR(50) NOT NULL,
    VendorGender VARCHAR(50)CHECK (VendorGender IN ('Male', 'Female')) NOT NULL,
    VendorEmail VARCHAR(50) NOT NULL,
    VendorDOB DATE NOT NULL,
    VendorAddress VARCHAR(50) NOT NULL
);

-- Master Table for ElectronicProductCategory 
CREATE TABLE MsElectronicProductCategory (
    CategoryID VARCHAR(5) PRIMARY KEY CHECK (CategoryID LIKE 'CT[0-9][0-9][0-9]'),
    ProductCategoryName VARCHAR(50) CHECK (ProductCategoryName IN (
        'Mobile Phones', 'Smartphones', 'Android Phones', 'IOS Devices', 
        'Budget Smartphones', 'Flagship Phones', 'Phone Accessories', 
        'Phone Cases', 'Wireless Earbuds', 'Mobile Phone Chargers'
    )) NOT NULL
);

-- Master Table for ElectronicProduct 
CREATE TABLE MsElectronicProduct (
    ProductID VARCHAR(5) PRIMARY KEY CHECK (ProductID LIKE 'PT[0-9][0-9][0-9]'),
    CategoryID VARCHAR(5) FOREIGN KEY REFERENCES MsElectronicProductCategory(CategoryID) NOT NULL,
    ProductName VARCHAR(50) CHECK (LEN(ProductName) > 10) NOT NULL ,
    ProductPrice INT CHECK (ProductPrice BETWEEN 1000 AND 2200) NOT NULL ,
    ProductWeight INT NOT NULL,
    ProductStock INT NOT NULL
);

-- Transaction Table for Purchase
CREATE TABLE PurchaseHeader  (
    PurchaseID VARCHAR(5) PRIMARY KEY CHECK (PurchaseID LIKE 'PH[0-9][0-9][0-9]'),
    StaffID VARCHAR(5) FOREIGN KEY REFERENCES MsStaff(StaffID) NOT NULL,
    VendorID CHAR(5) FOREIGN KEY REFERENCES MsVendor(VendorID) NOT NULL,
    PurchaseDate DATE NOT NULL
);

-- Transaction Table for Sale
CREATE TABLE SaleHeader  (
    SaleID VARCHAR(5) PRIMARY KEY CHECK (SaleID LIKE 'SH[0-9][0-9][0-9]'),
    StaffID VARCHAR(5) FOREIGN KEY REFERENCES MsStaff(StaffID) NOT NULL,
    CustomerID VARCHAR(5) FOREIGN KEY REFERENCES MsCustomer(CustomerID) NOT NULL,
    TransactionDate DATE NOT NULL
);

-- Transaction Detil Table for Purchase
CREATE TABLE PurchaseDetail (
    PurchaseID VARCHAR(5) FOREIGN KEY REFERENCES PurchaseHeader(PurchaseID) NOT NULL,
    ProductID VARCHAR(5) FOREIGN KEY REFERENCES MsElectronicProduct(ProductID) NOT NULL,
    Quantity INT NOT NULL,
    PRIMARY KEY (PurchaseID, ProductID)
);

-- Transaction Detil Table for Sale
CREATE TABLE SaleDetail (
    SaleID VARCHAR(5) FOREIGN KEY REFERENCES SaleHeader(SaleID) NOT NULL,
    ProductID VARCHAR(5)FOREIGN KEY REFERENCES MsElectronicProduct(ProductID) NOT NULL,
    Quantity INT NOT NULL,
    PRIMARY KEY (SaleID, ProductID)
);

-- DML 
-- data for MsStaff
INSERT INTO MsStaff (StaffID, StaffName, StaffEmail, StaffGender, StaffDOB, StaffAddress)
VALUES 
    ('ST001', 'Budi Doe', 'budi.doe@example.com', 'Male', '1990-05-15', '567 Sunny Road'),
    ('ST002', 'Jane Smith', 'jane.smith@example.com', 'Female', '1985-08-20', '987 Little Starlight'),
    ('ST003', 'Toni Cristian', 'toni.cristian@example.com', 'Male', '1999-04-12', '432 Thamrin Willow'), 
    ('ST004', 'William Chia', 'william.chia@example.com', 'Male', '1997-12-23', '876 Crystal Terrace'),
    ('ST005', 'Keysa Tiara', 'keysa.tiara@example.com', 'Female', '1999-09-11', '210 Moon Circle'),
    ('ST006', 'Roman Dika', 'roman.dika@example.com', 'Male', '1994-02-08', '654 Ocean View'), 
    ('ST007', 'Nanda Fitri', 'nanda.fitri@example.com', 'Female', '1988-02-01', '123 Unicorn Lane'),
    ('ST008', 'Shara Meydi', 'shara.meydi@example.com', 'Female', '1993-01-06', '234 Dataran Street'), 
    ('ST009', 'Dylan Kusuma', 'dylan.kusuma@example.com', 'Male', '1992-07-09', '908 Aurora Ridge'), 
    ('ST010', 'Joel Gandasurya', 'joel.gandasurya@example.com', 'Male', '1991-05-10', '876 Fantasy Way');


-- data for MsCustomer
INSERT INTO MsCustomer (CustomerID, CustomerName, CustomerGender, CustomerEmail, CustomerDOB, CustomerAddress)
VALUES 
    ('CU001', 'Agnes Wendy', 'Female', 'agnes.wendy@example.com', '1995-09-18', '321 Orchard Road'),
    ('CU002', 'Bob Tanoto', 'Male', 'bob.tanoto@example.com', '1998-04-03', '654 Central District'),
	('CU003', 'Linda Theresia', 'Female', 'linda.theresia@example.com', '1993-04-14', '210 Atria Crossing'),
	('CU004', 'Mike Deri', 'Male', 'mike.deri@example.com', '1995-11-28', '789 Siam Square'), 
	('CU005', 'Steven Hui', 'Male', 'steven.hui@example.com', '1999-09-24', '901 Colombo Hills'), 
	('CU006', 'Mona Mamora', 'Female', 'mona.mamora@example.com', '1989-02-14', '546 Victoria Peak'), 
	('CU007', 'Karin Dorli', 'Female', 'karin.dorli@example.com', '1997-08-01', '634 Number Place'), 
	('CU008', 'Nathan Elbert', 'Male', 'nathan.elbert@example.com', '1987-12-03', '498 Raffles Towers'),
	('CU009', 'Diro Gaga', 'Male', 'diro.gaga@example.com', '1996-05-18', '328 Star Delight'),
	('CU010', 'Zulki Flie', 'Male', 'zulki.flie@example.com', '1992-10-04', '756 Damansara Bund'),
	('CU011', 'Aldefia Alice', 'Female', 'aldefia.alice@example.com', '1990-01-12', '325 Enchanted City'),
	('CU012', 'Katelin katty', 'Female', 'katelin.katty@example.com', '1999-11-02', '280 Iskabe City');


-- Data for MsVendor
INSERT INTO MsVendor (VendorID, VendorName, VendorGender, VendorEmail, VendorDOB, VendorAddress)
VALUES 
    ('VR001', 'Tech Company', 'Male', 'techcompanya@example.com', '1978-03-10', '789 Oak St'),
    ('VR002', 'Gadget Supplier', 'Female', 'gadgetsupplierb@example.com', '1982-11-25', '101 Pine St'),
	('VR003', 'Counter Gaban', 'Male', 'countergaban@example.com', '1992-04-15', '972 Dream Land'),
	('VR004', 'Tech Solutions', 'Male', 'techsolutions@example.com', '1990-12-26', '348 Ventures Labs'), 
	('VR005', 'Byte Technology', 'Female', 'bytetechnology@example.com', '1988-07-17', '647 East Charon'), 
	('VR006', 'Core Systems', 'Male', 'coresystems@example.com', '1995-11-09', '587 Rose Harmoni'),
	('VR007', 'Matrix Innovations', 'Female', 'matrixinnovations@example.com', '1984-03-14', '927 Blissful Court'), 
	('VR008', 'Lcd Service', 'Female', 'lcdservice@example.com', '1995-09-04', '637 West Miracle'), 
	('VR009', 'Fix Station', 'Male', 'fixstation@example.com', '1982-12-20', '143 Wonder Lane'), 
	('VR010', 'Dama Store', 'Male', 'damastory@example.com', '1984-04-11', '675 Mystic Springs');

-- Data for MsElectronicProductCategory
INSERT INTO MsElectronicProductCategory (CategoryID, ProductCategoryName)
VALUES  
    ('CT001', 'Mobile Phones'),
    ('CT002', 'Flagship Phones'),
    ('CT003', 'Smartphones'),
    ('CT004', 'Phone Accessories'),
    ('CT005', 'Android Phones'),
    ('CT006', 'Phone Cases'),
    ('CT007', 'IOS Devices'),
    ('CT008', 'Wireless Earbuds'), 
    ('CT009', 'Budget Smartphones'),
    ('CT010', 'Mobile Phone Chargers');

-- -Data for MsElectronicProduct 
INSERT INTO MsElectronicProduct (ProductID, CategoryID, ProductName, ProductPrice, ProductWeight, ProductStock)
VALUES 
    ('PT001', 'CT001', 'Tecno Phantom V Flip 5G', 2100, 190, 65), 
    ('PT002', 'CT002', 'Samsung Galaxy S23 Ultra', 2000, 180, 67), 
    ('PT003', 'CT003', 'Google Pixel 7 Pro', 1800, 170, 84), 
    ('PT004', 'CT004', 'Apple iPhone 14', 1700, 175, 76),
    ('PT005', 'CT005', 'OnePlus 11 Pro', 1500, 165, 62), 
    ('PT006', 'CT006', 'Samsung Galaxy Z Fold4', 2200, 195, 97), 
    ('PT007', 'CT007', 'Anker Power Bank', 1200, 100, 123), 
    ('PT008', 'CT008', 'Spigen Phone Case', 1100, 50, 121), 
    ('PT009', 'CT009', 'Sony WF-1000XM4', 1600, 60, 42), 
    ('PT010', 'CT010', 'Anker Phone Charger', 1000, 80, 74),
    ('PT011', 'CT010', 'Zola Mini Portable Charger', 1200, 1000, 23),
    ('PT012', 'CT008', 'Black case for iPhone 12 Pro', 1100, 300, 70),
    ('PT013', 'CT007', 'Anker 20000mah Bank', 1100, 300, 62),
    ('PT014', 'CT008', 'Glitter IPhone 12 Pro Case', 1200, 300, 54),
    ('PT015', 'CT010', 'Robot RT204 Charger', 1200, 1000, 21);

-- data for PurchaseHeader 
INSERT INTO PurchaseHeader (PurchaseID, StaffID, VendorID, PurchaseDate)
VALUES 
   	('PH001', 'ST001', 'VR001', '2019-02-01'),
  	('PH002', 'ST002', 'VR004', '2019-05-12'),
	('PH003', 'ST005', 'VR006', '2020-03-07'),
	('PH004', 'ST003', 'VR009', '2020-08-22'), 
	('PH005', 'ST008', 'VR002', '2020-11-17'), 
	('PH006', 'ST010', 'VR004', '2021-01-28'), 
	('PH007', 'ST002', 'VR003', '2021-02-09'), 
	('PH008', 'ST004', 'VR005', '2021-10-13'),
	('PH009', 'ST007', 'VR010', '2022-07-03'),
	('PH010', 'ST009', 'VR006', '2022-09-27'),
	('PH011', 'ST005', 'VR007', '2022-10-29'), 
	('PH012', 'ST006', 'VR001', '2023-01-16'),
	('PH013', 'ST002', 'VR004', '2023-04-20'), 
	('PH014', 'ST001', 'VR010', '2023-12-18'), 
	('PH015', 'ST007', 'VR009', '2024-01-22'),
    ('PH016', 'ST006', 'VR002', '2024-03-10');

-- Data for SaleHeader --
INSERT INTO SaleHeader (SaleID, StaffID, CustomerID, TransactionDate)
VALUES 
    ('SH001','ST001','CU001','2019-02-04'),
    ('SH002','ST002','CU008','2019-03-23'),
    ('SH003','ST007','CU003','2019-07-09'), 
    ('SH004','ST004','CU004','2020-01-11'),
    ('SH005','ST005','CU005','2020-04-25'),
    ('SH006','ST006','CU002','2020-08-22'),
    ('SH007','ST003','CU007','2020-11-12'),
    ('SH008','ST008','CU004','2021-01-18'),
    ('SH009','ST009','CU009','2021-03-08'),
    ('SH010','ST010','CU010','2021-06-21'),
    ('SH011','ST007','CU006','2022-05-24'),
    ('SH012','ST004','CU009','2022-04-05'),
    ('SH013','ST001','CU011','2022-01-28'),
    ('SH014','ST003','CU005','2023-02-04'),
    ('SH015','ST003','CU004','2023-05-27'),
	('SH016', 'ST006','CU002','2023-08-28'),
	('SH017', 'ST006','CU012','2023-09-28'),
	('SH018', 'ST010', 'CU012','2023-12-13'),
	('SH019', 'ST008','CU010','2024-01-07'),
	('SH020', 'ST001','CU009','2024-03-22'),
	('SH021', 'ST007', 'CU003', '2024-04-01'),
    ('SH022', 'ST006', 'CU001', '2024-06-02'), 
    ('SH023', 'ST009', 'CU010', '2024-06-02'), 
    ('SH024', 'ST005', 'CU004', '2024-06-04'), 
    ('SH025', 'ST003', 'CU007', '2024-06-05'), 
    ('SH026', 'ST001', 'CU011', '2024-06-06');

-- Data for PurchaseDetail
INSERT INTO PurchaseDetail (PurchaseID, ProductID, Quantity)
VALUES 
    ('PH001', 'PT001', 10),
    ('PH002', 'PT002', 13),
	('PH002', 'PT009', 2),
    ('PH003', 'PT003', 15),
    ('PH004', 'PT004', 5),
	('PH005', 'PT002', 1),
    ('PH006', 'PT006', 8),
    ('PH007', 'PT007', 12),
    ('PH008', 'PT008', 6),
    ('PH009', 'PT009', 4),
    ('PH010', 'PT010', 10),
    ('PH011', 'PT001', 8),
    ('PH012', 'PT002', 5),
    ('PH013', 'PT003', 7),
    ('PH014', 'PT004', 3),
    ('PH015', 'PT005', 2),
	('PH016', 'PT009', 2); 

-- Data for SaleDetail 
INSERT INTO SaleDetail (SaleID, ProductID, Quantity)
VALUES
    ('SH001', 'PT001', 3),  
	('SH001', 'PT006', 1),
    ('SH002', 'PT002', 1),  
    ('SH003', 'PT003', 3),  
    ('SH004', 'PT004', 2), 
	('SH004', 'PT010', 3),
    ('SH005', 'PT005', 1),  
    ('SH006', 'PT006', 2),  
    ('SH007', 'PT007', 3),  
    ('SH008', 'PT008', 1), 
    ('SH009', 'PT009', 2),  
    ('SH010', 'PT010', 3), 
    ('SH011', 'PT011', 1),  
    ('SH012', 'PT012', 2),  
    ('SH013', 'PT013', 1),  
    ('SH014', 'PT014', 4), 
	('SH014', 'PT012', 5),
    ('SH015', 'PT015', 2), 
	('SH015', 'PT002', 1),
    ('SH016', 'PT011', 7),  
    ('SH016', 'PT002', 1),  
    ('SH017', 'PT003', 2), 
    ('SH017', 'PT004', 1),  
    ('SH018', 'PT005', 1), 
	('SH018', 'PT004', 1),
    ('SH019', 'PT006', 3), 
	('SH019', 'PT003', 1),
    ('SH020', 'PT007', 1), 
    ('SH020', 'PT008', 1),  
    ('SH020', 'PT009', 2),
    ('SH021', 'PT010', 4),
	('SH021', 'PT001',6),
    ('SH022', 'PT011', 2), 
	('SH022', 'PT005', 8),
    ('SH023', 'PT012', 1), 
    ('SH023', 'PT013', 1),  
    ('SH023', 'PT014', 1),  
    ('SH024', 'PT015', 3),
	('SH024', 'PT013', 6),
    ('SH025', 'PT001', 2),  
    ('SH025', 'PT002', 1),
	('SH026', 'PT006', 1); 
