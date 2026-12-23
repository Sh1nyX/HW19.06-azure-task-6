CREATE DATABASE MigrationTestDB;
GO

USE MigrationTestDB;
GO

CREATE TABLE Products (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(100) NOT NULL,
    Price DECIMAL(18,2) NOT NULL,
    CreatedAt DATETIME2 NOT NULL DEFAULT GETUTCDATE()
);
GO

INSERT INTO Products (Name, Price) VALUES
('Laptop', 999.99),
('Mouse', 25.50),
('Keyboard', 75.00);
GO
