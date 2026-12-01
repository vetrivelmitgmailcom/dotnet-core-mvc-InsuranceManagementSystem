# Insurance Management System

A full-stack ASP.NET Core MVC application for managing insurance customers, policies, nominees, and payments. The application uses Entity Framework Core with SQL Server and follows a controller -> business object -> repository -> database architecture.

## Features

- Administrator login and logout using server-side sessions
- Customer registration, update, search, information, and deletion
- Country, state, and city dependent lookups
- Policy creation, search, detailed view, and deletion
- Nominee management and nominee information
- Payment records and payment information
- Policy premium and offer calculations using SQL Server stored procedures
- Razor views with validation, partial views, custom tag helpers, and shared layouts
- Console, debug, and Serilog file logging
- Custom middleware, exception handling, and global administrator authentication filter

## Technology Stack

- .NET 6
- ASP.NET Core MVC
- Razor views
- Entity Framework Core 7
- SQL Server / SQL Server Express LocalDB
- Serilog
- AutoMapper
- Bootstrap, jQuery, and JavaScript
- SQL Server Data Tools / SQL database project

## Solution Structure

```text
InsuranceManagementSystemMVC.sln
|-- InsuranceManagementSystemMVC/
|   |-- BO/                     Business orchestration (InsuranceBO)
|   |-- Controllers/            MVC controllers
|   |-- Filters/                Session authentication filters
|   |-- Helper/                 Custom Razor tag helper
|   |-- InsuranceException/     Application-specific exceptions
|   |-- Middleware/             Custom HTTP middleware
|   |-- Migrations/             EF Core migrations
|   |-- Models/                 EF Core entities and DbContext
|   |-- Repository/             Data access interfaces and implementations
|   |-- Views/                  Razor views and partial views
|   |-- wwwroot/                CSS, images, and client libraries
|   |-- appsettings.json        Base application configuration
|   `-- appsettings.Development.json
|       Development database connection
|-- CommonUtility/              Shared Serilog logger configuration
|-- Database/                   SQL Server backup, BACPAC, and SQL scripts
`-- insurance(29-11-2026)/       SQL Server database project definition
```

## Key Routes

| Area | Route | Description |
|---|---|---|
| Login | `/Login` | Administrator sign-in |
| Logout | `/Logout` | End the current session |
| Customer registration | `/Customer/Register` | Register a customer and personal details |
| Customer updates | `/Customer/Update/{id}` | Update an existing customer |
| Customers | `/Customer/All` | View all customer records |
| Policy creation | `/Policy/AddPolicy/{customerId}` | Add a policy to a customer |
| Policies | `/Policy/All` | View all policy records |
| Nominees | `/Policy/Nominee/All` | View all nominee records |
| Payments | `/Policy/Payments/All` | View all payment records |

## Prerequisites

- Windows 10 or later
- Visual Studio 2022 or later with:
  - ASP.NET and web development workload
  - .NET 6 SDK
  - SQL Server / LocalDB or SQL Server Express
- SQL Server Management Studio or Azure Data Studio (for database import)

Verify the SDK:

```powershell
dotnet --version
```

## Database Setup

The default development connection uses SQL Server LocalDB:

```json
Server=(localdb)\MSSQLLocalDB;Database=insurance;Trusted_Connection=True;TrustServerCertificate=True;
```

This is configured in `InsuranceManagementSystemMVC/appsettings.Development.json`.

Choose one of the following setup methods.

### Option 1: Import a BACPAC in SQL Server Management Studio

1. Open SQL Server Management Studio.
2. Right-click **Databases** and choose **Import Data-tier Application**.
3. Select `Database/SqlServer backup/29-11-2026/insurance.bacpac`.
4. Import it as a database named `insurance`.

A SQL package import command can also be used:

```powershell
SqlPackage /Action:Import /SourceFile:"Database\SqlServer backup\29-11-2026\insurance.bacpac" /TargetServerName:"(localdb)\MSSQLLocalDB" /TargetDatabaseName:"insurance" /TargetTrustServerCertificate:True
```

### Option 2: Restore or use a SQL backup

A SQL Server `.bak` file is available at:

```text
Database/SqlServer backup/29-11-2026/insurance.bak
```

Restore it in SQL Server Management Studio and name the database `insurance`.

### Option 3: Run the SQL Server database project

The `insurance(29-11-2026)` folder contains a SQL Server database project with tables and stored procedures. Open or publish it with SQL Server Data Tools if it is supported by your Visual Studio installation.

### Apply EF Core migrations

From the repository root:

```powershell
dotnet ef database update --project .\InsuranceManagementSystemMVC\InsuranceManagementSystemMVC.csproj --startup-project .\InsuranceManagementSystemMVC\InsuranceManagementSystemMVC.csproj
```

The migrations are under `InsuranceManagementSystemMVC/Migrations`. The database must already be available or named as configured.

## Configuration

For a different SQL Server instance, update `DefaultConnection` in:

```text
InsuranceManagementSystemMVC/appsettings.Development.json
```

For a non-development environment, add the same `ConnectionStrings:DefaultConnection` section to `InsuranceManagementSystemMVC/appsettings.json` or provide it through environment variables:

```powershell
$env:ASPNETCORE_ENVIRONMENT="Development"
$env:ConnectionStrings__DefaultConnection="Server=YOUR_SERVER;Database=insurance;Trusted_Connection=True;TrustServerCertificate=True;"
```

Serilog reads its file sink configuration from `appsettings.json`. The configured output is currently an absolute Windows path. Update the `Serilog:WriteTo:Args:path` value before running it on a machine with a different user or repository location.

## Build and Run

### Visual Studio

1. Open `InsuranceManagementSystemMVC.sln`.
2. Set `InsuranceManagementSystemMVC` as the startup project.
3. Restore NuGet packages if prompted.
4. Confirm the SQL Server database connection.
5. Press **F5** or run the project.

### .NET CLI

```powershell
dotnet restore .\InsuranceManagementSystemMVC.sln
dotnet build .\InsuranceManagementSystemMVC.sln
dotnet run --project .\InsuranceManagementSystemMVC\InsuranceManagementSystemMVC.csproj
```

The launch profile opens:

```text
http://localhost:5025
```

## Authentication

The application stores the authenticated administrator ID in an ASP.NET Core session. `AdminAuthenticationFilter` is registered globally and redirects unauthenticated requests to the home/login flow.

`HomeController` and `LoginController` are exempted from the filter so the public login flow remains accessible.

## Database Domain

The main database entities are:

- Admin
- Customer
- PersonalDetail
- PolicyDetail
- PolicyValue
- NomineeDetail
- Payment
- CountryMaster
- StateMaster
- CityMaster
- GenderMaster
- MaritalStatusMaster
- InsuranceTypeMaster
- ModeOfPremiumMaster
- PaymentTypeMaster
- RelationshipMaster
- StatusMaster

The SQL project also includes stored procedures for age calculation, offer calculation, premium calculation, and premium-to-be-paid calculation.

## Logging and Error Handling

- Console and debug logs are enabled in `Program.cs`.
- Serilog writes file logs to the path configured in `appsettings.json`.
- Application log files are stored under `InsuranceManagementSystemMVC/Logfiles` when the configured Serilog sink resolves locally.
- Development mode shows the developer exception page.
- Production mode redirects errors to the application's error handling route.
- Controllers capture exceptions and store details in session-backed error view models.

## Project Notes

- The application uses a mixture of conventional and attribute-based routing.
- `InsuranceContext` maps EF Core entities to the `insurance` SQL Server schema.
- The repository and business-object layers are registered as scoped services in `Program.cs`.
- The project does not currently contain an automated test project.
- A database connection must be available before login or CRUD operations can execute.

## Troubleshooting

### Cannot connect to the database

- Confirm SQL Server / LocalDB is running.
- Confirm the `insurance` database exists.
- Confirm `DefaultConnection` is valid for your SQL Server instance.
- Check that SQL Server permits Windows authentication for the current user.

### Serilog cannot write the log file

Update `Serilog:WriteTo:Args:path` in `appsettings.json` to an accessible absolute or relative path.

### Login does not work

- Confirm the database contains an administrator row in `insurance.admin`.
- Confirm `ASPNETCORE_ENVIRONMENT=Development` is active for local development.
- Verify sessions are enabled and the browser allows cookies.

### EF migrations fail

- Install the EF CLI tool if needed:

```powershell
dotnet tool install --global dotnet-ef
```

- Ensure the correct startup project and database connection are selected.
- Apply migrations only after SQL Server / LocalDB is running.

## License

No license file is currently included in this repository. Add a license before publishing or distributing the project.
