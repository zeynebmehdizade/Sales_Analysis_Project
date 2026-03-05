CREATE VIEW Sales_Analysis2 AS
SELECT 
    c.CustomerID, 
    c.PersonID,
    ISNULL(per.FirstName + ' ' + ISNULL(per.MiddleName + ' ', '') + per.LastName, 'Unknown Customer') AS CustomerFullName,
    ISNULL(st.Name, 'No Region') AS RegionName,
    DAY(soh.OrderDate) AS OrderDay,
    MONTH(soh.OrderDate) AS OrderMonth,
    YEAR(soh.OrderDate) AS OrderYear,
    pr.Name AS ProductName,
    ISNULL(pc.Name, 'No Category') AS CategoryName, 
    ISNULL(ps.Name, 'No Subcategory') AS SubCategoryName,
    ISNULL(sod.OrderQty, 0) AS OrderQuantity,
    ISNULL(sod.LineTotal, 0) AS TotalRevenue,
    soh.SalesOrderID AS OrderID
FROM Sales.SalesOrderHeader AS soh
JOIN Sales.SalesOrderDetail AS sod ON soh.SalesOrderID = sod.SalesOrderID
JOIN Sales.Customer AS c ON soh.CustomerID = c.CustomerID
JOIN Person.Person AS per ON c.PersonID = per.BusinessEntityID
JOIN Production.Product AS pr ON sod.ProductID = pr.ProductID
LEFT JOIN Production.ProductSubcategory AS ps ON pr.ProductSubcategoryID = ps.ProductSubcategoryID
LEFT JOIN Production.ProductCategory AS pc ON ps.ProductCategoryID = pc.ProductCategoryID
JOIN Sales.SalesTerritory AS st ON soh.TerritoryID = st.TerritoryID
WHERE soh.OrderDate IS NOT NULL AND sod.LineTotal > 0;


SELECT 
  *
FROM Sales_Analysis2

