CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    OrderDate DATE,
    City VARCHAR(100),
    TotalAmount DECIMAL(10,2)
);

INSERT INTO Orders (OrderID, OrderDate, City, TotalAmount) VALUES
(1, '2025-01-01', 'Lahore', 5000),
(2, '2025-01-02', 'Karachi', 7000),
(3, '2025-01-03', 'Lahore', 3000),
(4, '2025-01-04', 'Islamabad', 4000),
(5, '2025-01-05', 'Karachi', 2000);

SELECT 
    City,
    SUM(TotalAmount) AS TotalRevenue
FROM Orders
GROUP BY City;