-- QUERY CASE
--1 
SELECT CONCAT('Mr./Mrs. ', mc.CustomerName) AS CustomerName, 
CONCAT(ms.StaffID, ' - ', ms.StaffName) AS StaffName, 
COUNT(s.SaleID) AS [Total Transaction Made]
FROM MsCustomer mc
JOIN SaleHeader s ON mc.CustomerID = s.CustomerID
JOIN MsStaff ms ON s.StaffID = ms.StaffID
WHERE YEAR(s.TransactionDate) = 2023 AND YEAR(mc.CustomerDOB) = 1999
GROUP BY mc.CustomerName, ms.StaffID, ms.StaffName;

--2
SELECT REPLACE(sd.SaleID, 'SH', 'SalesID ') AS SalesID, mep.ProductName, SUM(sd.Quantity) AS [Total Product Sold]
FROM SaleDetail sd
JOIN MsElectronicProduct mep ON sd.ProductID = mep.ProductID
WHERE CAST(RIGHT(sd.SaleID, 3) AS INT) % 2 = 0 AND sd.Quantity BETWEEN 1 AND 5
GROUP BY sd.SaleID,mep.ProductName

--3
SELECT p.PurchaseID,REPLACE(ms.StaffEmail, '@example.com', '@DigiBoxZ.com') AS StaffEmail,mv.VendorName,COUNT(p.PurchaseID) AS [Total Purchases Made],SUM(pd.Quantity) AS [Total Quantity]
FROM PurchaseHeader p
JOIN MsStaff ms ON p.StaffID = ms.StaffID
JOIN MsVendor mv ON p.VendorID = mv.VendorID
JOIN PurchaseDetail pd ON p.PurchaseID = pd.PurchaseID
WHERE LEN(ms.StaffName) > 5 AND pd.Quantity BETWEEN 1 AND 5
GROUP BY p.PurchaseID, ms.StaffEmail, mv.VendorName;

--4
SELECT REPLACE(s.SaleID, 'SH', 'SalesID ') AS SalesID, mc.CustomerName, convert(varchar, TransactionDate, 107 ) AS [Sales Date],DATEPART(QUARTER, TransactionDate) AS SalesDateQuarter,SUM(sd.Quantity) AS [Total Product Sold],COUNT(*) AS [Total Sales Transactions Made]
FROM SaleHeader s
JOIN MsCustomer mc ON s.CustomerID = mc.CustomerID
JOIN SaleDetail sd ON S.SaleID = SD.SaleID
WHERE YEAR(TransactionDate) = 2023 AND (DATEPART(QUARTER, TransactionDate) = 1 OR DATEPART(QUARTER, TransactionDate) = 2)
GROUP BY s.SaleID, mc.CustomerName,TransactionDate

--5
SELECT 
RIGHT(mep.ProductID, 3) AS [Product ID],
    CONCAT(REPLACE(ms.StaffID,'ST', 'Staff'),' - ', ms.StaffName )AS [Staff Name],
    CONCAT(REPLACE(mep.ProductID, 'PT', 'Product'),' - ', mep.ProductName) AS [Product Name],
    mep.ProductPrice as [Product Price],
    avg_price.Average_Price AS [Average Price]
FROM MsStaff ms
JOIN PurchaseHeader ph ON ms.StaffID = ph.StaffID 
JOIN PurchaseDetail ON ph.PurchaseID = PurchaseDetail.PurchaseID
JOIN MsElectronicProduct mep ON PurchaseDetail.ProductID = mep.ProductID,
(SELECT AVG(ProductPrice) AS Average_Price FROM MsElectronicProduct) AS avg_price 
WHERE CAST(RIGHT(ph.PurchaseID, 3) AS INT) % 2 = 1 AND mep.ProductPrice > avg_price.Average_Price
ORDER BY [Product ID];

--6
SELECT sh.SaleID,
CONVERT(VARCHAR, TransactionDate, 106) AS [Sales Date],
ProductName,
ProductCategoryName,
CONCAT(sd.Quantity, ' PCS') AS [Quantity],
CONCAT('$', ProductPrice) AS [Product Price]
FROM SaleHeader sh JOIN SaleDetail sd 
ON sh.SaleID = sd.SaleID
JOIN MsElectronicProduct mep ON sd.ProductID = mep.ProductID
JOIN MsElectronicProductCategory mepc ON mep.CategoryID = mepc.CategoryID,
(SELECT SUM(ProductPrice) AS TotalPrice FROM MsElectronicProduct)x
WHERE YEAR(TransactionDate) = 2023 AND (x.TotalPrice - ProductPrice) > 14000

--7
SELECT sh.SaleID,
REPLACE(CustomerEmail, '@example.com', '@DigiBoxZ.com') AS [Customer Email],
CONVERT(VARCHAR, TransactionDate, 107) AS [Sales Date],
ProductName,
ProductPrice,
x.[Result of MaxPrice - MinPrice]
FROM MsCustomer mc JOIN SaleHeader sh ON mc.CustomerID = sh.CustomerID
JOIN SaleDetail sd ON sh.SaleID = sd.SaleID
JOIN MsElectronicProduct mep ON sd.ProductID = mep.ProductID,
(SELECT MAX(ProductPrice) - MIN(ProductPrice) AS [Result of MaxPrice - MinPrice] FROM MsElectronicProduct)x
WHERE sd.Quantity > 4 AND ProductPrice <= x.[Result of MaxPrice - MinPrice]

--8
SELECT sh.SaleID,
    CONCAT('VIP CUSTOMER - ', UPPER(mc.CustomerName)) AS [VIP Customer],
	DATENAME(MONTH, sh.TransactionDate) AS [Month],
    CONCAT('$ ', CAST(SUM(sd.Quantity * ep.ProductPrice) AS VARCHAR)) AS [Total Expenses]
FROM SaleHeader sh
JOIN MsCustomer mc ON sh.CustomerID = mc.CustomerID
JOIN SaleDetail sd ON sh.SaleID = sd.SaleID
JOIN MsElectronicProduct ep ON sd.ProductID = ep.ProductID
JOIN 
(SELECT AVG(sd.Quantity * ep.ProductPrice) AS avg_expense
        FROM 
        SaleHeader sh
        JOIN SaleDetail sd ON SH.SaleID = sd.SaleID
        JOIN MsElectronicProduct EP ON sd.ProductID = EP.ProductID
)x ON sd.Quantity * EP.ProductPrice > x.avg_expense
WHERE DATENAME(MONTH, sh.TransactionDate) IN ('February', 'April', 'July')
GROUP BY sh.SaleID, mc.CustomerName, sh.TransactionDate;

--9 
CREATE VIEW MostAndLessBoughtProductPerCustomer AS
SELECT REPLACE(sh.SaleID, 'SH', 'Sales ID ') AS [Sales ID],
    REPLACE(sd.ProductID, 'PT', 'Product ID ') AS [Product ID],
    CONVERT(VARCHAR, sh.TransactionDate, 107) AS [Sales Date],
    MAX(sd.Quantity) AS [Most Bought Product],
    MIN(sd.Quantity) AS [Less Bought Product]
FROM SaleHeader sh
INNER JOIN SaleDetail sd ON SH.SaleID = sd.SaleID
INNER JOIN MsElectronicProduct ep ON sd.ProductID = ep.ProductID
WHERE ep.ProductWeight > 180 AND ep.ProductPrice > 1500
GROUP BY sh.SaleID, sd.ProductID, sh.TransactionDate;

--10
CREATE VIEW SpentAboveMaximumTotalSalesCustomerIn2023 AS
SELECT UPPER(mc.CustomerName) AS [Customer Name],
    SUM(sd.Quantity * mep.ProductPrice) AS [Total Transaction],
    MAX(sd.Quantity * mep.ProductPrice) AS [Max Total Transaction]
FROM SaleHeader sh
JOIN MsCustomer mc ON sh.CustomerID = mc.CustomerID
JOIN SaleDetail sd ON sh.SaleID = sd.SaleID
JOIN MsElectronicProduct mep ON sd.ProductID = mep.ProductID
WHERE YEAR(sh.TransactionDate) = 2023
GROUP BY mc.CustomerName
HAVING SUM(sd.Quantity *mep.ProductPrice) > MAX(sd.Quantity * mep.ProductPrice);