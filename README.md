# Product Management System — SMT Lab 08

A web application to manage the products of a store. Every product has a
photo, price, quantity and status. This project is Lab 08 of the Software
Modeling Technologies (Lab) course.

**Prepared by:** Ali Rizwan (25-ST-020)
**Class:** BS Software Engineering Technology, Semester 3 (B), PTUT Lahore
**Submitted to:** Sir Umar Hayat

## Features

- Product list with photo thumbnails and search by title
- Add a product with photo upload (only .jpg/.jpeg/.png/.webp, max 2 MB)
- Product details page
- Edit a product; a new photo can replace the old one (the old file is deleted)
- Delete a product together with its photo
- All SQL is inside one **Repository** class (`Data/ProductRepository.cs`);
  the pages never write SQL themselves

## Technology

- ASP.NET Core Razor Pages (.NET 10)
- Repository pattern + ADO.NET (Microsoft.Data.SqlClient), async methods
- SQL Server LocalDB database
- Bootstrap 5

## Database setup

1. Run `database.sql` in SQL Server Management Studio (or Visual Studio SQL
   Server Object Explorer). It creates the `ProductManagementDB` database and
   the `dbo.products` table. The same table is used by Lab 09 and Lab 10.
2. If your SQL Server name is different, update `DefaultConnection` in
   `ProductManagementSystem/appsettings.json`.

## How to run

1. Open `ProductManagementSystem/ProductManagementSystem.csproj` in Visual Studio 2022 or later.
2. Press **F5** (or run `dotnet run` inside the project folder).
3. Open the **Products** page from the top menu.
