@{
    Command  = 'Show-SqlBasics'
    Alias    = 'sqlbasic'
    Synopsis = 'T-SQL basics: select, join, write, keys'
    Group    = 'CHEAT-SHEETS'
    Order    = 10
    Index    = 'Show-SqlCommands'
    Title    = 'SQL - T-SQL BASICS'

    Sections = @(
        @{
            Title  = 'READ'
            Rows   = @'
SELECT ColA, ColB FROM dbo.Table1 :: Prefer named columns over SELECT * in scripts
SELECT TOP (10) * FROM dbo.Table1 ORDER BY Id DESC :: Newest ten rows (SQL Server). ORDER BY is required for a stable TOP.
SELECT DISTINCT City FROM dbo.Customers :: Unique values
WHERE Salary >= 40000 AND City = N'Aarhus' :: Filter. N'...' is Unicode (nvarchar)
WHERE Name LIKE N'Sm%' :: Starts with Sm. % = any string, _ = one character
WHERE CreatedAt >= DATEADD(day, -7, SYSUTCDATETIME()) :: Last seven days (UTC)
'@
        }
        @{
            Title  = 'JOIN AND GROUP'
            Rows   = @'
FROM dbo.Orders o INNER JOIN dbo.Customers c ON c.Id = o.CustomerId :: Only rows that match on both sides
LEFT JOIN dbo.Customers c ON c.Id = o.CustomerId :: Keep all orders; customer columns null when missing
GROUP BY c.City :: One row per city (use with COUNT, SUM, ...)
SELECT c.City, COUNT(*) AS Orders FROM ... GROUP BY c.City HAVING COUNT(*) > 5 :: Filter groups after GROUP BY
'@
        }
        @{
            Title  = 'WRITE'
            Rows   = @'
INSERT INTO dbo.Table1 (ColA, ColB) VALUES (1, N'text') :: One row. List the columns.
INSERT INTO dbo.Table1 (ColA) SELECT ColA FROM dbo.Other :: Insert from a query
UPDATE dbo.Table1 SET ColB = N'new' WHERE Id = 5 :: Always use WHERE unless you mean every row
DELETE FROM dbo.Table1 WHERE Id = 5 :: Same: WHERE matters. Prefer soft-delete columns in apps when you can.
MERGE dbo.Target t USING dbo.Source s ON t.Id = s.Id WHEN MATCHED THEN UPDATE ... WHEN NOT MATCHED THEN INSERT ... :: Upsert (know the shape before you use it)
'@
        }
        @{
            Title  = 'KEYS AND TYPES (SHORT)'
            Rows   = @'
Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY :: Surrogate key that counts itself
CONSTRAINT FK_Orders_Customers FOREIGN KEY (CustomerId) REFERENCES dbo.Customers(Id) :: Child points at parent
NVARCHAR(50) :: Unicode text. Prefer NVARCHAR over VARCHAR for names and free text.
DECIMAL(18, 2) :: Money-like amounts (not FLOAT)
SYSUTCDATETIME() :: Current UTC time as datetime2
Note: Do not store passwords in plain varchar columns. Hash them in the app (or use a directory).
'@
        }
        @{
            Title  = 'LOOK AROUND'
            Rows   = @'
SELECT DB_NAME() :: Current database
SELECT name FROM sys.tables ORDER BY name :: User tables in this database
EXEC sp_help N'dbo.Table1' :: Columns, keys and indexes for one object
SET NOCOUNT ON :: Stops the "N rows affected" noise in scripts
'@
        }
    )
}
