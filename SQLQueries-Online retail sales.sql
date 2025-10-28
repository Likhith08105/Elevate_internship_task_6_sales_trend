
--Top 3 Months with Highest Revenue
SELECT TOP 3
    YEAR(InvoiceDate) AS [Year],
    MONTH(InvoiceDate) AS [Month],
    SUM(Quantity * Price) AS TotalRevenue
FROM dbo.online_retail_II
GROUP BY YEAR(InvoiceDate), MONTH(InvoiceDate)
ORDER BY TotalRevenue DESC;

--Monthly Revenue and Total Orders
SELECT
    YEAR(InvoiceDate) AS [Year],
    MONTH(InvoiceDate) AS [Month],
    SUM(Quantity * Price) AS TotalRevenue,
    COUNT(DISTINCT Invoice) AS TotalOrders
FROM dbo.online_retail_II
WHERE InvoiceDate IS NOT NULL
GROUP BY YEAR(InvoiceDate), MONTH(InvoiceDate)
ORDER BY YEAR(InvoiceDate), MONTH(InvoiceDate);


--Average Order Value (AOV) Per Month
SELECT
    YEAR(InvoiceDate) AS [Year],
    MONTH(InvoiceDate) AS [Month],
    SUM(Quantity * Price) / COUNT(DISTINCT Invoice) AS AvgOrderValue
FROM dbo.online_retail_II
GROUP BY YEAR(InvoiceDate), MONTH(InvoiceDate)
ORDER BY [Year], [Month];


--Yearly Revenue and Total Orders

SELECT
    YEAR(InvoiceDate) AS [Year],
    SUM(Quantity * Price) AS TotalRevenue,
    COUNT(DISTINCT Invoice) AS TotalOrders
FROM dbo.online_retail_II
GROUP BY YEAR(InvoiceDate)
ORDER BY [Year];
