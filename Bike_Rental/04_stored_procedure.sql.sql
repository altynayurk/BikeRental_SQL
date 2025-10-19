GO 
CREATE OR ALTER PROCEDURE LoadEmployeeBonusMart
AS
BEGIN
    SET NOCOUNT ON;

    TRUNCATE TABLE EmployeeBonusMart;

    INSERT INTO EmployeeBonusMart (Year, Month, StaffName, BonusAmount)
    SELECT
        YEAR(rb.Date) AS [Year],
        MONTH(rb.Date) AS [Month],
        s.Name AS StaffName,

        (
            (
                ISNULL(SUM(rb.Time * b.RentPrice), 0) * 0.3 +        -- аренда
                ISNULL(SUM(sb.Price), 0) * 0.8                       -- ремонт
            ) *
            CASE 
                WHEN DATEDIFF(YEAR, s.[Date], GETDATE()) < 1 THEN 0.05
                WHEN DATEDIFF(YEAR, s.[Date], GETDATE()) BETWEEN 1 AND 2 THEN 0.10
                ELSE 0.15
            END
        ) AS BonusAmount
    FROM Staff s
    LEFT JOIN RentBook rb ON rb.StaffId = s.Id
    LEFT JOIN Bicycle b ON rb.BicycleId = b.Id
    LEFT JOIN ServiceBook sb ON sb.StaffId = s.Id
    GROUP BY YEAR(rb.Date), MONTH(rb.Date), s.Name, s.[Date];
END;


EXEC LoadEmployeeBonusMart;

SELECT * FROM EmployeeBonusMart;

