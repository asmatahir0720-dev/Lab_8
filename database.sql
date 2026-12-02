-- Product Management System (SMT Lab 08) - database script
-- The same products table is also used by Lab 09 (MVC) and Lab 10 (API).
-- Run this script in SQL Server / LocalDB before running the application.

CREATE DATABASE ProductManagementDB;
GO

USE ProductManagementDB;
GO

CREATE TABLE dbo.products
(
    Id          INT IDENTITY(1,1) PRIMARY KEY,
    Title       NVARCHAR(50)  NOT NULL,
    Description NVARCHAR(250) NOT NULL,
    ImagePath   NVARCHAR(255) NOT NULL DEFAULT '',
    Price       INT           NOT NULL DEFAULT 0,
    Quantity    INT           NOT NULL DEFAULT 0,
    Status      NVARCHAR(20)  NOT NULL DEFAULT 'Active'
);
GO

INSERT INTO dbo.products (Title, Description, ImagePath, Price, Quantity, Status)
VALUES
('Wireless Mouse', '2.4 GHz wireless mouse with USB receiver.', '', 1450, 40, 'Active'),
('Mechanical Keyboard', 'RGB backlit mechanical keyboard, blue switches.', '', 6850, 25, 'Active'),
('USB-C Fast Charger', '65W USB-C fast charger for laptops and phones.', '', 3200, 60, 'Active');
GO
