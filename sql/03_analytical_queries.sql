-- LocalFarmer: 8 analytical queries (numbered 3-10 in the original assignment)

--3
SELECT c.CustomerName, s.StaffName, COUNT(st.SalesTransactionID) AS TotalTransaction
FROM SalesTransaction st 
JOIN Customer c ON st.CustomerID = c.CustomerID
JOIN Staff s ON st.StaffID = s.StaffID
WHERE s.StaffGender = 'Female'
GROUP BY c.CustomerName, s.StaffName
ORDER BY s.StaffName, c.CustomerName;

--4
SELECT pt.ProductTypeName,'$' || SUM(p.ProductPurchasePrice * dpt.Quantity) AS TotalPrice
FROM DetailPurchaseTransaction dpt
JOIN Product p ON dpt.ProductID = p.ProductID
JOIN ProductType pt ON p.ProductTypeID = pt.ProductTypeID
GROUP BY pt.ProductTypeName
HAVING SUM(p.ProductPurchasePrice * dpt.Quantity) > 100000
ORDER BY pt.ProductTypeName;

--5
SELECT TO_CHAR (pt.PurchaseDate, 'dd, mm, yyyy') AS FomattedPurchaseDate, f.FarmerName, COUNT(dpt.ProductID) AS TotalProduct, SUM(dpt.Quantity) AS TotalQuantity
FROM PurchaseTransaction pt
JOIN Farmer f ON pt.FarmerID = f.FarmerID
JOIN DetailPurchaseTransaction dpt ON pt.PurchaseTransactionID = dpt.PurchaseTransactionID
WHERE EXTRACT(MONTH FROM pt.PurchaseDate) = 3 AND LENGTH(f.FarmerName) > 4
GROUP BY pt.PurchaseDate, f.FarmerName;

--6
SELECT s.StaffName, p.ProductName, SUM(dst.Quantity) AS TotalProduct, '$' || SUM(p.ProductSalesPrice * dst.Quantity) AS TotalPrice
FROM DetailSalesTransaction dst
JOIN Product p ON dst.ProductID = p.ProductID
JOIN SalesTransaction st ON dst.SalesTransactionID = st.SalesTransactionID
JOIN Staff s ON st.StaffID = s.StaffID
WHERE s.StaffGender = 'Female'
GROUP BY s.StaffName, p.ProductName
HAVING SUM(dst.Quantity) > 1
ORDER BY SUM(p.ProductSalesPrice * dst.Quantity) DESC;

--7
SELECT SUBSTR(c.CustomerID, 3, 3) AS CustomerIDExtracted, c.CustomerName AS CustName, SUBSTR(c.CustomerGender, 1, 1) AS Gender, ca.TotalQuantity, ca.AverageQuantity
FROM Customer c
JOIN
    (
        SELECT st.CustomerID, SUM(dst.Quantity) AS TotalQuantity, AVG(dst.Quantity) AS AverageQuantity
        FROM SalesTransaction st
        JOIN DetailSalesTransaction dst ON st.SalesTransactionID = dst.SalesTransactionID
        GROUP BY st.CustomerID
) ca ON c.CustomerID = ca.CustomerID 
WHERE c.CustomerName LIKE '% %' AND ca.AverageQuantity > 15 
ORDER BY c.CustomerName;

--8
SELECT s.StaffName, TO_CHAR(st.SalesDate, 'dd, mm, yyyy') AS SalesDateFormat, fp.ProductName, '$' || SUM(fp.ProductSalesPrice * dst.Quantity) AS TotalPrice
FROM Staff s 
JOIN SalesTransaction st ON s.StaffID = st.StaffID
JOIN DetailSalesTransaction dst ON st.SalesTransactionID = dst.SalesTransactionID
JOIN(
    SELECT p.ProductID, p.ProductName, p.ProductSalesPrice 
    FROM Product p
    JOIN ProductType pt ON p.ProductTypeID = pt.ProductTypeID
    WHERE pt.ProductTypeName IN ('Fresh Vegetables', 'Livestock Products')
) fp ON dst.ProductID = fp.ProductID
WHERE s.StaffName LIKE '%a%'
GROUP BY s.StaffName, st.SalesDate, fp.ProductName
ORDER BY s.StaffName, st.SalesDate, fp.ProductName;

--9
SELECT f.FarmerName, dpt.ProductID, dpt.Quantity, TO_CHAR(pt.PurchaseDate, 'mm, dd, yyyy') AS FormattedPurchaseDate
FROM Farmer f
JOIN PurchaseTransaction pt ON f.FarmerID = pt.FarmerID
JOIN DetailPurchaseTransaction dpt ON pt.PurchaseTransactionID = dpt.PurchaseTransactionID
CROSS JOIN (   
    SELECT AVG(Quantity) AS OverallAverageQuantity
    FROM DetailPurchaseTransaction
) AvgQtyData 
WHERE dpt.Quantity > AvgQtyData.OverallAverageQuantity AND pt.PurchaseDate < TO_DATE('2024-04-15', 'YYYY-MM-DD')
ORDER BY dpt.Quantity ASC;

--10
SELECT REPLACE(s.StaffID, 'ST', 'Staff') AS StaffIDFormatted, UPPER(s.StaffEmail) AS Email, '+62' || SUBSTR(s.StaffPhone, 2) AS PhoneNumber, ssa.TotalQuantity, ssa.AverageQuantity                                      
FROM Staff s
JOIN(
    SELECT st.StaffID, SUM(dst.Quantity) AS TotalQuantity, AVG(dst.Quantity) AS AverageQuantity
    FROM SalesTransaction st
    JOIN DetailSalesTransaction dst ON st.SalesTransactionID = dst.SalesTransactionID
    GROUP BY st.StaffID
) ssa ON s.StaffID = ssa.StaffID 
WHERE s.StaffGender = 'Male' AND ssa.AverageQuantity > 60;
