USE project3;

SELECT * FROM ecommerce_sales;
SELECT OrderStatus,
       COUNT(*) AS Orders
FROM ecommerce_sales
GROUP BY OrderStatus;
SELECT CouponCode,
       COUNT(*) AS CouponUsage
FROM ecommerce_sales
GROUP BY CouponCode
ORDER BY CouponUsage DESC;
SELECT PaymentMethod,
       COUNT(*) AS UsageCount
FROM ecommerce_sales
GROUP BY PaymentMethod
ORDER BY UsageCount DESC;
SELECT Product,
       SUM(Quantity) AS TotalSold
FROM ecommerce_sales
GROUP BY Product
ORDER BY TotalSold DESC;
SELECT AVG(TotalPrice) AS AverageOrderValue
FROM ecommerce_sales;
SELECT SUM(TotalPrice) AS TotalRevenue
FROM ecommerce_sales;
SELECT COUNT(*) AS TotalOrders
FROM ecommerce_sales;
SELECT OrderID,
       Product,
       TotalPrice
FROM ecommerce_sales
ORDER BY TotalPrice DESC
LIMIT 10;