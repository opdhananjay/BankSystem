use BankingSystemDB

SELECT * FROM INFORMATION_SCHEMA.TABLES

-- 1. Banks Mater - Store Information about register banks 

CREATE TABLE Banks (
	BankId INT IDENTITY(1,1) PRIMARY KEY,
	BankName NVARCHAR(100) NOT NULL,
	BankCode VARCHAR(20) NOT NULL UNIQUE,
	Status VARCHAR(20) NOT NULL CONSTRAINT DF_Bank_Status DEFAULT ('Active'),
	CreatedAt DATETIME2 NOT NULL CONSTRAINT DF_Banks_CreatedAt DEFAULT (SYSUTCDATETIME()),
	CONSTRAINT CK_Bank_Status CHECK (Status IN ('Active','Inactive'))
)



--2. Customer - Store Information about customers

CREATE TABLE Customers (
	CustomerId INT IDENTITY(1,1) PRIMARY KEY,
	CustomerNumber VARCHAR(20) NOT NULL UNIQUE,
	FullName NVARCHAR(150) NOT NULL,
	Email VARCHAR(150) NOT NULL UNIQUE,
	Mobile VARCHAR(15) NOT NULL UNIQUE,
	Address NVARCHAR(150) NULL,
	Status VARCHAR(20) NOT NULL CONSTRAINT DF_Customer_Status DEFAULT ('Active'),
	CreatedAt DATETIME2 NOT NULL CONSTRAINT DF_Customers_CreatedAt DEFAULT (SYSUTCDATETIME()),
	CONSTRAINT CK_Customer_Status CHECK (Status IN ('Active','Inactive'))
)


-- 3. Employee - Store Information about employees each employee belong to one bank 

CREATE TABLE Employees (
	EmployeeId INT IDENTITY(1,1) PRIMARY KEY,
	EmpoyeeNumber VARCHAR(20) NOT NULL UNIQUE,
	FullName NVARCHAR(150) NOT NULL,
	Email VARCHAR(150) NOT NULL UNIQUE,
	Mobile VARCHAR(15) NOT NULL UNIQUE,
	BankId INT NOT NULL,
	Status VARCHAR(20) NOT NULL CONSTRAINT DF_Employee_Status DEFAULT ('Active '),
	CreatedAt DATETIME2 NOT NULL CONSTRAINT DF_Employees_CreatedAt DEFAULT (SYSUTCDATETIME()),
	CONSTRAINT FK_Employee_Banks FOREIGN KEY (BankId) REFERENCES Banks(BankId),
	CONSTRAINT CK_Employee_Status CHECK (Status IN ('Active','Inactive'))
)


--4 - AccountType - Store Availabel Account Type and Theire Minimum balance requirement 

CREATE TABLE AccountTypes (
	AccountTypeId INT IDENTITY(1,1) PRIMARY KEY,
	AccountTypeName VARCHAR(30) NOT NULL UNIQUE,
	MinimumBalance DECIMAL(19,2) NOT NULL,
	Status VARCHAR(20) NOT NULL CONSTRAINT DF_Account_Type DEFAULT ('Active'),
	CreateAt DATETIME2 NOT NULL CONSTRAINT DF_AccountTypes_CreatedAt DEFAULT (SYSUTCDATETIME()),
	CONSTRAINT CK_AccountTypes_MinimumBalance CHECK (MinimumBalance >= 0),
	CONSTRAINT CK_AccountTypes_Status CHECK (Status IN ('Active','Inactive'))
)


-- 5 Roles - Store Application Roles 

CREATE TABLE Roles (
	RoleId INT IDENTITY(1,1) PRIMARY KEY,
	RoleName VARCHAR(30) NOT NULL UNIQUE,
	CreateAt DATETIME2 NOT NULL CONSTRAINT DF_Roles_CreatedAt DEFAULT (SYSUTCDATETIME())
)



/* Banks */

INSERT INTO Banks (BankName, BankCode)
VALUES
('ABC Bank', 'ABC001'),
('XYZ Bank', 'XYZ001');

/* Account Types */

INSERT INTO AccountTypes (AccountTypeName, MinimumBalance)
VALUES
('Savings', 1000.00),
('Current', 5000.00);

INSERT INTO Roles (RoleName)
VALUES
('Admin'),
('Employee'),
('Customer');



SELECT * FROM Banks;
SELECT * FROM AccountTypes;
SELECT * FROM Roles;


-- 
-- 1.  Users - Common Login Table for Admin,Employee and Customer 
--
CREATE TABLE Users(
	UserId INT IDENTITY(1,1) PRIMARY KEY,
	UserName VARCHAR(50) NOT NULL,
	PasswordHash NVARCHAR(255) NOT NULL,
	RoleId INT NULL,
	CustomerId INT NULL,
	EmployeeId INT NULL,
	IsActive BIT NOT NULL CONSTRAINT DF_Users_IsActive DEFAULT (1),
	CreatedAt DATETIME2 NOT NULL CONSTRAINT DF_Users_CreatedAt DEFAULT (SYSUTCDATETIME()),
	CONSTRAINT UQ_Users_UserName UNIQUE (UserName),
	
	CONSTRAINT FK_Users_Roles FOREIGN KEY (RoleId) REFERENCES Roles(RoleId),
	CONSTRAINT FK_Users_Customers FOREIGN KEY (CustomerId) REFERENCES Customers(CustomerId),
	CONSTRAINT FK_Users_Employees FOREIGN KEY (EmployeeId) REFERENCES Employees(EmployeeId),
	
    /* Role 1 = Admin, 2 = Employee, 3 = Customer */
    CONSTRAINT CK_Users_RoleProfile
        CHECK
        (
            (RoleId = 1 AND CustomerId IS NULL AND EmployeeId IS NULL)
            OR
            (RoleId = 2 AND CustomerId IS NULL AND EmployeeId IS NOT NULL)
            OR
            (RoleId = 3 AND CustomerId IS NOT NULL AND EmployeeId IS NULL)
        )

)

CREATE UNIQUE INDEX UX_Users_CustomerId
ON Users(CustomerId)
WHERE CustomerId IS NOT NULL;

CREATE UNIQUE INDEX UX_Users_EmployeeId
ON Users(EmployeeId)
WHERE EmployeeId IS NOT NULL;


--
-- Bank Accounts - Store Customer Bank Account Information 
--

CREATE TABLE BankAccounts (
	AccountId BIGINT IDENTITY(1,1) PRIMARY KEY,
	AccountNumber VARCHAR(25) NOT NULL,
	CustomerId INT NOT NULL,
	BankId INT NOT NULL,
	AccountTypeId INT NOT NULL,
	Balance DECIMAL(19,2) NOT NULL CONSTRAINT DF_BankAccounts_Balance DEFAULT (0.00),
	Status VARCHAR(20) NOT NULL CONSTRAINT DF_BankAccounts_Status DEFAULT ('Active'),
	CreatedAt DATETIME2 NOT NULL CONSTRAINT DF_BankAccounts_CreatedAt DEFAULT (SYSUTCDATETIME()),
	CONSTRAINT UQ_BankAccounts_AccountNumber UNIQUE (AccountNumber),
	CONSTRAINT FK_BankAccounts_Customers FOREIGN KEY (CustomerId) REFERENCES Customers(CustomerId),
	CONSTRAINT FK_BankAccounts_Banks FOREIGN KEY (BankId) REFERENCES Banks(BankId),
	CONSTRAINT FK_BankAccounts_AccountTypes FOREIGN KEY (AccountTypeId) REFERENCES AccountTypes(AccountTypeId),
	CONSTRAINT CK_BankAccounts_Balance CHECK (Balance >= 0),
	CONSTRAINT CK_BankAcccount_Status CHECK (Status IN ('Active','Inactive'))
)

CREATE UNIQUE INDEX UX_BankAccounts_CustomerId_AccountTypeId 
ON BankAccounts (CustomerId,BankId,AccountTypeId)



SELECT * FROM INFORMATION_SCHEMA.TABLES;


-- 
-- AccountOpeningRequest - Store Customer Account Opening Request Information 
-- 

CREATE TABLE AccountOpeningRequests (
	RequestId BIGINT IDENTITY(1,1) PRIMARY KEY,
	CustomerId INT NOT NULL,
	BankId INT NOT NULL,
	AccountTypeId INT NOT NULL,
	InitialDeposit DECIMAL(19,2) NOT NULL,
	Status VARCHAR(20) NOT NULL CONSTRAINT DF_AccountOpeningRequests_Status DEFAULT ('Pending'),
	ReviewedBy INT NULL,
	ReviewedAt DATETIME2 NULL,
	RejectionReason NVARCHAR(255) NULL,
	CreatedAt DATETIME2 NOT NULL CONSTRAINT DF_AccountOpeningRequests_CreatedAt DEFAULT (SYSUTCDATETIME()),
	CONSTRAINT FK_AccountOpeningRequests_Customers FOREIGN KEY (CustomerId) REFERENCES Customers(CustomerId),
	CONSTRAINT FK_AccountOpeningRequests_Banks FOREIGN KEY (BankId) REFERENCES Banks(BankId),
	CONSTRAINT FK_AccountOpeningRequests_AccountTypes FOREIGN KEY (AccountTypeId) REFERENCES AccountTypes(AccountTypeId),
	CONSTRAINT FK_AccountOpeningRequests_Employees FOREIGN KEY (ReviewedBy) REFERENCES Employees(EmployeeId),
	CONSTRAINT CK_AccountOpeningRequests_InitialDeposit CHECK (InitialDeposit >= 0),
	CONSTRAINT CK_AccountOpeningRequests_Status CHECK (Status IN ('Pending','Approved','Rejected'))
)




--
-- 2nd Session DJ Starts 
-- 


-- Transactions - Store Transaction Information 
-- 

CREATE Table Transactions (
	TransactionId BIGINT IDENTITY(1,1) PRIMARY KEY,
	TransactionReference UNIQUEIDENTIFIER NOT NULL
        CONSTRAINT DF_Transactions_Reference
        DEFAULT (NEWID()),
	TransactionType VARCHAR(20) NOT NULL,
	Amount DECIMAL(19,2) NOT NULL,
	Status VARCHAR(20) NOT NULL CONSTRAINT DF_Transactions_Status DEFAULT ('Pending'),
	InitiatedByUserId INT NOT NULL,
	CreatedAt DATETIME2 NOT NULL CONSTRAINT DF_Transactions_CreatedAt DEFAULT (SYSUTCDATETIME()),
	CONSTRAINT UQ_Transactions_Reference UNIQUE (TransactionReference),
	CONSTRAINT FK_Transactions_Users FOREIGN KEY (InitiatedByUserId) REFERENCES Users(UserId),
	CONSTRAINT CK_Transactions_Type CHECK (TransactionType IN ('DEPOSIT','WITHDRAWAL','TRANSFER')),
	CONSTRAINT CK_Transactions_Amount CHECK (Amount > 0),
	CONSTRAINT CK_Transactions_Status CHECK (STATUS IN ('Active','Inactive'))
)



--
-- Transfer Table - Store Sender and Receiver Transaction Information 
--

CREATE TABLE Transfers (
	TransferId BIGINT IDENTITY(1,1) PRIMARY KEY,
	TransactionId BIGINT NOT NULL,
	FromAccountId BIGINT NOT NULL,
	ToAccountId BIGINT NOT NULL,
	CONSTRAINT UQ_Transfers_TransactionId UNIQUE (TransactionId),
	CONSTRAINT FK_Transfers_Transactions FOREIGN KEY (TransactionId) REFERENCES Transactions(TransactionId),
	CONSTRAINT FK_Transfers_FromAccount FOREIGN KEY (FromAccountId) REFERENCES BankAccounts(AccountId),
	CONSTRAINT FK_Transfers_ToAccount FOREIGN KEY (ToAccountId) REFERENCES BankAccounts(AccountId),
	CONSTRAINT CK_Transfers_FromToAccount CHECK (FromAccountId <> ToAccountId)
)


--
--  Account Ledger - Store Debit and Credit entries for each transaction
--

CREATE TABLE AccountLedger (
	LedgerId BIGINT IDENTITY(1,1) PRIMARY KEY,
	TransactionId BIGINT NOT NULL,
	AccountId BIGINT NOT NULL,
	EntryType VARCHAR(10) NOT NULL,
	Amount DECIMAL(19,2) NOT NULL,
	CreatedAt DATETIME2 NOT NULL
        CONSTRAINT DF_AccountLedger_CreatedAt
        DEFAULT (SYSUTCDATETIME()),

    CONSTRAINT FK_AccountLedger_Transactions
        FOREIGN KEY (TransactionId)
        REFERENCES Transactions(TransactionId),

    CONSTRAINT FK_AccountLedger_BankAccounts
        FOREIGN KEY (AccountId)
        REFERENCES BankAccounts(AccountId)
)



--
--
--

use BankingSystemDB


SELECT * FROM Banks;
































































