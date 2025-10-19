-- 3)
-- 1. Топ-5 наиболее рентабельных велосипедов
SELECT TOP 5 
    b.Brand,
    SUM(rb.Time * b.RentPrice) AS Revenue,
    ISNULL(SUM(sb.Price),0) AS RepairCost,
    SUM(rb.Time * b.RentPrice) - ISNULL(SUM(sb.Price),0) AS Profit
FROM Bicycle b
LEFT JOIN RentBook rb ON b.Id = rb.BicycleId
LEFT JOIN ServiceBook sb ON b.Id = sb.BicycleId
GROUP BY b.Brand
ORDER BY Profit DESC;
-- 2. Общая выручка по клиентам
SELECT c.Name, SUM(rb.Time * b.RentPrice) AS TotalSpent
FROM Client c
JOIN RentBook rb ON c.Id = rb.ClientId
JOIN Bicycle b ON rb.BicycleId = b.Id
WHERE rb.Paid = 1
GROUP BY c.Name
ORDER BY TotalSpent DESC;
-- 3. Количество ремонтов и общая стоимость деталей, которые установил каждый сотрудник
SELECT s.Name AS StaffName, COUNT(sb.BicycleId) AS RepairsCount, SUM(sb.Price) AS TotalRepairCost
FROM Staff s
JOIN ServiceBook sb ON s.Id = sb.StaffId
GROUP BY s.Name;
-- 4. Топ деталей, используемых для велосипедов
SELECT d.Name, d.Type, COUNT(df.BicycleId) AS UsedForBicycles
FROM Detail d
JOIN DetailForBicycle df ON d.Id = df.DetailId
GROUP BY d.Name, d.Type
ORDER BY UsedForBicycles DESC;
-- 5. Сводная информация: аренда и ремонт по велосипедам
SELECT b.Brand,
    COUNT(DISTINCT rb.Id) AS Rentals,
    SUM(rb.Time * b.RentPrice) AS Revenue,
    COUNT(DISTINCT sb.Date) AS ServiceCount,
    ISNULL(SUM(sb.Price),0) AS ServiceCost
FROM Bicycle b
LEFT JOIN RentBook rb ON b.Id = rb.BicycleId
LEFT JOIN ServiceBook sb ON b.Id = sb.BicycleId
GROUP BY b.Brand;