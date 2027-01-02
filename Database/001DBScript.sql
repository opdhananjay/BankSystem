USE [master]
GO
/****** Object:  Database [BankingSystemDB]    Script Date: 02-01-2027 18:37:19 ******/
CREATE DATABASE [BankingSystemDB]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'BankingSystemDB', FILENAME = N'D:\Installations\SQL 19\MSSQL15.SQLEXPRESS\MSSQL\DATA\BankingSystemDB.mdf' , SIZE = 8192KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'BankingSystemDB_log', FILENAME = N'D:\Installations\SQL 19\MSSQL15.SQLEXPRESS\MSSQL\DATA\BankingSystemDB_log.ldf' , SIZE = 8192KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
 WITH CATALOG_COLLATION = DATABASE_DEFAULT
GO
ALTER DATABASE [BankingSystemDB] SET COMPATIBILITY_LEVEL = 150
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [BankingSystemDB].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [BankingSystemDB] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [BankingSystemDB] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [BankingSystemDB] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [BankingSystemDB] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [BankingSystemDB] SET ARITHABORT OFF 
GO
ALTER DATABASE [BankingSystemDB] SET AUTO_CLOSE ON 
GO
ALTER DATABASE [BankingSystemDB] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [BankingSystemDB] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [BankingSystemDB] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [BankingSystemDB] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [BankingSystemDB] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [BankingSystemDB] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [BankingSystemDB] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [BankingSystemDB] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [BankingSystemDB] SET  ENABLE_BROKER 
GO
ALTER DATABASE [BankingSystemDB] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [BankingSystemDB] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [BankingSystemDB] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [BankingSystemDB] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [BankingSystemDB] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [BankingSystemDB] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [BankingSystemDB] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [BankingSystemDB] SET RECOVERY SIMPLE 
GO
ALTER DATABASE [BankingSystemDB] SET  MULTI_USER 
GO
ALTER DATABASE [BankingSystemDB] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [BankingSystemDB] SET DB_CHAINING OFF 
GO
ALTER DATABASE [BankingSystemDB] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [BankingSystemDB] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [BankingSystemDB] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [BankingSystemDB] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
ALTER DATABASE [BankingSystemDB] SET QUERY_STORE = OFF
GO
USE [BankingSystemDB]
GO
/****** Object:  User [new]    Script Date: 02-01-2027 18:37:20 ******/
CREATE USER [new] FOR LOGIN [new] WITH DEFAULT_SCHEMA=[new]
GO
/****** Object:  Schema [new]    Script Date: 02-01-2027 18:37:20 ******/
CREATE SCHEMA [new]
GO
USE [BankingSystemDB]
GO
/****** Object:  Sequence [dbo].[Seq_CustomerNumber]    Script Date: 02-01-2027 18:37:20 ******/
CREATE SEQUENCE [dbo].[Seq_CustomerNumber] 
 AS [bigint]
 START WITH 1
 INCREMENT BY 1
 MINVALUE -9223372036854775808
 MAXVALUE 9223372036854775807
 CACHE 
GO
USE [BankingSystemDB]
GO
/****** Object:  Sequence [dbo].[Seq_EmployeeNumber]    Script Date: 02-01-2027 18:37:20 ******/
CREATE SEQUENCE [dbo].[Seq_EmployeeNumber] 
 AS [bigint]
 START WITH 1
 INCREMENT BY 1
 MINVALUE -9223372036854775808
 MAXVALUE 9223372036854775807
 CACHE 
GO
/****** Object:  Table [dbo].[AccountLedger]    Script Date: 02-01-2027 18:37:20 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AccountLedger](
	[LedgerId] [bigint] IDENTITY(1,1) NOT NULL,
	[TransactionId] [bigint] NOT NULL,
	[AccountId] [bigint] NOT NULL,
	[EntryType] [varchar](10) NOT NULL,
	[Amount] [decimal](19, 2) NOT NULL,
	[CreatedAt] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[LedgerId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[AccountOpeningRequests]    Script Date: 02-01-2027 18:37:20 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AccountOpeningRequests](
	[RequestId] [bigint] IDENTITY(1,1) NOT NULL,
	[CustomerId] [int] NOT NULL,
	[BankId] [int] NOT NULL,
	[AccountTypeId] [int] NOT NULL,
	[InitialDeposit] [decimal](19, 2) NOT NULL,
	[Status] [varchar](20) NOT NULL,
	[ReviewedBy] [int] NULL,
	[ReviewedAt] [datetime2](7) NULL,
	[RejectionReason] [nvarchar](255) NULL,
	[CreatedAt] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[RequestId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[AccountTypes]    Script Date: 02-01-2027 18:37:20 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AccountTypes](
	[AccountTypeId] [int] IDENTITY(1,1) NOT NULL,
	[AccountTypeName] [varchar](30) NOT NULL,
	[MinimumBalance] [decimal](19, 2) NOT NULL,
	[Status] [varchar](20) NOT NULL,
	[CreateAt] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[AccountTypeId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[AccountTypeName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BankAccounts]    Script Date: 02-01-2027 18:37:20 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BankAccounts](
	[AccountId] [bigint] IDENTITY(1,1) NOT NULL,
	[AccountNumber] [varchar](25) NOT NULL,
	[CustomerId] [int] NOT NULL,
	[BankId] [int] NOT NULL,
	[AccountTypeId] [int] NOT NULL,
	[Balance] [decimal](19, 2) NOT NULL,
	[Status] [varchar](20) NOT NULL,
	[CreatedAt] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[AccountId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_BankAccounts_AccountNumber] UNIQUE NONCLUSTERED 
(
	[AccountNumber] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Banks]    Script Date: 02-01-2027 18:37:20 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Banks](
	[BankId] [int] IDENTITY(1,1) NOT NULL,
	[BankName] [nvarchar](100) NOT NULL,
	[BankCode] [varchar](20) NOT NULL,
	[Status] [varchar](20) NOT NULL,
	[CreatedAt] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[BankId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[BankCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Customers]    Script Date: 02-01-2027 18:37:20 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Customers](
	[CustomerId] [int] IDENTITY(1,1) NOT NULL,
	[CustomerNumber] [varchar](20) NOT NULL,
	[FullName] [nvarchar](150) NOT NULL,
	[Email] [varchar](150) NOT NULL,
	[Mobile] [varchar](15) NOT NULL,
	[Address] [nvarchar](150) NULL,
	[Status] [varchar](20) NOT NULL,
	[CreatedAt] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[CustomerId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[CustomerNumber] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[Mobile] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[Email] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Employees]    Script Date: 02-01-2027 18:37:20 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Employees](
	[EmployeeId] [int] IDENTITY(1,1) NOT NULL,
	[EmployeeNumber] [varchar](20) NOT NULL,
	[FullName] [nvarchar](150) NOT NULL,
	[Email] [varchar](150) NOT NULL,
	[Mobile] [varchar](15) NOT NULL,
	[BankId] [int] NOT NULL,
	[Status] [varchar](20) NOT NULL,
	[CreatedAt] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[EmployeeId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[EmployeeNumber] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[Mobile] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[Email] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Roles]    Script Date: 02-01-2027 18:37:20 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Roles](
	[RoleId] [int] IDENTITY(1,1) NOT NULL,
	[RoleName] [varchar](30) NOT NULL,
	[CreateAt] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[RoleId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[RoleName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Transactions]    Script Date: 02-01-2027 18:37:20 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Transactions](
	[TransactionId] [bigint] IDENTITY(1,1) NOT NULL,
	[TransactionReference] [uniqueidentifier] NOT NULL,
	[TransactionType] [varchar](20) NOT NULL,
	[Amount] [decimal](19, 2) NOT NULL,
	[Status] [varchar](20) NOT NULL,
	[InitiatedByUserId] [int] NOT NULL,
	[CreatedAt] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[TransactionId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_Transactions_Reference] UNIQUE NONCLUSTERED 
(
	[TransactionReference] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Transfers]    Script Date: 02-01-2027 18:37:20 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Transfers](
	[TransferId] [bigint] IDENTITY(1,1) NOT NULL,
	[TransactionId] [bigint] NOT NULL,
	[FromAccountId] [bigint] NOT NULL,
	[ToAccountId] [bigint] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[TransferId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_Transfers_TransactionId] UNIQUE NONCLUSTERED 
(
	[TransactionId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Users]    Script Date: 02-01-2027 18:37:20 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Users](
	[UserId] [int] IDENTITY(1,1) NOT NULL,
	[UserName] [varchar](50) NOT NULL,
	[PasswordHash] [nvarchar](255) NOT NULL,
	[RoleId] [int] NULL,
	[CustomerId] [int] NULL,
	[EmployeeId] [int] NULL,
	[IsActive] [bit] NOT NULL,
	[CreatedAt] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[UserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_Users_UserName] UNIQUE NONCLUSTERED 
(
	[UserName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [UX_BankAccounts_CustomerId_AccountTypeId]    Script Date: 02-01-2027 18:37:20 ******/
CREATE UNIQUE NONCLUSTERED INDEX [UX_BankAccounts_CustomerId_AccountTypeId] ON [dbo].[BankAccounts]
(
	[CustomerId] ASC,
	[BankId] ASC,
	[AccountTypeId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [UX_Users_CustomerId]    Script Date: 02-01-2027 18:37:20 ******/
CREATE UNIQUE NONCLUSTERED INDEX [UX_Users_CustomerId] ON [dbo].[Users]
(
	[CustomerId] ASC
)
WHERE ([CustomerId] IS NOT NULL)
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [UX_Users_EmployeeId]    Script Date: 02-01-2027 18:37:20 ******/
CREATE UNIQUE NONCLUSTERED INDEX [UX_Users_EmployeeId] ON [dbo].[Users]
(
	[EmployeeId] ASC
)
WHERE ([EmployeeId] IS NOT NULL)
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[AccountLedger] ADD  CONSTRAINT [DF_AccountLedger_CreatedAt]  DEFAULT (sysutcdatetime()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[AccountOpeningRequests] ADD  CONSTRAINT [DF_AccountOpeningRequests_Status]  DEFAULT ('Pending') FOR [Status]
GO
ALTER TABLE [dbo].[AccountOpeningRequests] ADD  CONSTRAINT [DF_AccountOpeningRequests_CreatedAt]  DEFAULT (sysutcdatetime()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[AccountTypes] ADD  CONSTRAINT [DF_Account_Type]  DEFAULT ('Active') FOR [Status]
GO
ALTER TABLE [dbo].[AccountTypes] ADD  CONSTRAINT [DF_AccountTypes_CreatedAt]  DEFAULT (sysutcdatetime()) FOR [CreateAt]
GO
ALTER TABLE [dbo].[BankAccounts] ADD  CONSTRAINT [DF_BankAccounts_Balance]  DEFAULT ((0.00)) FOR [Balance]
GO
ALTER TABLE [dbo].[BankAccounts] ADD  CONSTRAINT [DF_BankAccounts_Status]  DEFAULT ('Active') FOR [Status]
GO
ALTER TABLE [dbo].[BankAccounts] ADD  CONSTRAINT [DF_BankAccounts_CreatedAt]  DEFAULT (sysutcdatetime()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[Banks] ADD  CONSTRAINT [DF_Bank_Status]  DEFAULT ('Active') FOR [Status]
GO
ALTER TABLE [dbo].[Banks] ADD  CONSTRAINT [DF_Banks_CreatedAt]  DEFAULT (sysutcdatetime()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[Customers] ADD  CONSTRAINT [DF_Customer_Status]  DEFAULT ('Active') FOR [Status]
GO
ALTER TABLE [dbo].[Customers] ADD  CONSTRAINT [DF_Customers_CreatedAt]  DEFAULT (sysutcdatetime()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[Employees] ADD  CONSTRAINT [DF_Employee_Status]  DEFAULT ('Active ') FOR [Status]
GO
ALTER TABLE [dbo].[Employees] ADD  CONSTRAINT [DF_Employees_CreatedAt]  DEFAULT (sysutcdatetime()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[Roles] ADD  CONSTRAINT [DF_Roles_CreatedAt]  DEFAULT (sysutcdatetime()) FOR [CreateAt]
GO
ALTER TABLE [dbo].[Transactions] ADD  CONSTRAINT [DF_Transactions_Reference]  DEFAULT (newid()) FOR [TransactionReference]
GO
ALTER TABLE [dbo].[Transactions] ADD  CONSTRAINT [DF_Transactions_Status]  DEFAULT ('Pending') FOR [Status]
GO
ALTER TABLE [dbo].[Transactions] ADD  CONSTRAINT [DF_Transactions_CreatedAt]  DEFAULT (sysutcdatetime()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[Users] ADD  CONSTRAINT [DF_Users_IsActive]  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[Users] ADD  CONSTRAINT [DF_Users_CreatedAt]  DEFAULT (sysutcdatetime()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[AccountLedger]  WITH CHECK ADD  CONSTRAINT [FK_AccountLedger_BankAccounts] FOREIGN KEY([AccountId])
REFERENCES [dbo].[BankAccounts] ([AccountId])
GO
ALTER TABLE [dbo].[AccountLedger] CHECK CONSTRAINT [FK_AccountLedger_BankAccounts]
GO
ALTER TABLE [dbo].[AccountLedger]  WITH CHECK ADD  CONSTRAINT [FK_AccountLedger_Transactions] FOREIGN KEY([TransactionId])
REFERENCES [dbo].[Transactions] ([TransactionId])
GO
ALTER TABLE [dbo].[AccountLedger] CHECK CONSTRAINT [FK_AccountLedger_Transactions]
GO
ALTER TABLE [dbo].[AccountOpeningRequests]  WITH CHECK ADD  CONSTRAINT [FK_AccountOpeningRequests_AccountTypes] FOREIGN KEY([AccountTypeId])
REFERENCES [dbo].[AccountTypes] ([AccountTypeId])
GO
ALTER TABLE [dbo].[AccountOpeningRequests] CHECK CONSTRAINT [FK_AccountOpeningRequests_AccountTypes]
GO
ALTER TABLE [dbo].[AccountOpeningRequests]  WITH CHECK ADD  CONSTRAINT [FK_AccountOpeningRequests_Banks] FOREIGN KEY([BankId])
REFERENCES [dbo].[Banks] ([BankId])
GO
ALTER TABLE [dbo].[AccountOpeningRequests] CHECK CONSTRAINT [FK_AccountOpeningRequests_Banks]
GO
ALTER TABLE [dbo].[AccountOpeningRequests]  WITH CHECK ADD  CONSTRAINT [FK_AccountOpeningRequests_Customers] FOREIGN KEY([CustomerId])
REFERENCES [dbo].[Customers] ([CustomerId])
GO
ALTER TABLE [dbo].[AccountOpeningRequests] CHECK CONSTRAINT [FK_AccountOpeningRequests_Customers]
GO
ALTER TABLE [dbo].[AccountOpeningRequests]  WITH CHECK ADD  CONSTRAINT [FK_AccountOpeningRequests_Employees] FOREIGN KEY([ReviewedBy])
REFERENCES [dbo].[Employees] ([EmployeeId])
GO
ALTER TABLE [dbo].[AccountOpeningRequests] CHECK CONSTRAINT [FK_AccountOpeningRequests_Employees]
GO
ALTER TABLE [dbo].[BankAccounts]  WITH CHECK ADD  CONSTRAINT [FK_BankAccounts_AccountTypes] FOREIGN KEY([AccountTypeId])
REFERENCES [dbo].[AccountTypes] ([AccountTypeId])
GO
ALTER TABLE [dbo].[BankAccounts] CHECK CONSTRAINT [FK_BankAccounts_AccountTypes]
GO
ALTER TABLE [dbo].[BankAccounts]  WITH CHECK ADD  CONSTRAINT [FK_BankAccounts_Banks] FOREIGN KEY([BankId])
REFERENCES [dbo].[Banks] ([BankId])
GO
ALTER TABLE [dbo].[BankAccounts] CHECK CONSTRAINT [FK_BankAccounts_Banks]
GO
ALTER TABLE [dbo].[BankAccounts]  WITH CHECK ADD  CONSTRAINT [FK_BankAccounts_Customers] FOREIGN KEY([CustomerId])
REFERENCES [dbo].[Customers] ([CustomerId])
GO
ALTER TABLE [dbo].[BankAccounts] CHECK CONSTRAINT [FK_BankAccounts_Customers]
GO
ALTER TABLE [dbo].[Employees]  WITH CHECK ADD  CONSTRAINT [FK_Employee_Banks] FOREIGN KEY([BankId])
REFERENCES [dbo].[Banks] ([BankId])
GO
ALTER TABLE [dbo].[Employees] CHECK CONSTRAINT [FK_Employee_Banks]
GO
ALTER TABLE [dbo].[Transactions]  WITH CHECK ADD  CONSTRAINT [FK_Transactions_Users] FOREIGN KEY([InitiatedByUserId])
REFERENCES [dbo].[Users] ([UserId])
GO
ALTER TABLE [dbo].[Transactions] CHECK CONSTRAINT [FK_Transactions_Users]
GO
ALTER TABLE [dbo].[Transfers]  WITH CHECK ADD  CONSTRAINT [FK_Transfers_FromAccount] FOREIGN KEY([FromAccountId])
REFERENCES [dbo].[BankAccounts] ([AccountId])
GO
ALTER TABLE [dbo].[Transfers] CHECK CONSTRAINT [FK_Transfers_FromAccount]
GO
ALTER TABLE [dbo].[Transfers]  WITH CHECK ADD  CONSTRAINT [FK_Transfers_ToAccount] FOREIGN KEY([ToAccountId])
REFERENCES [dbo].[BankAccounts] ([AccountId])
GO
ALTER TABLE [dbo].[Transfers] CHECK CONSTRAINT [FK_Transfers_ToAccount]
GO
ALTER TABLE [dbo].[Transfers]  WITH CHECK ADD  CONSTRAINT [FK_Transfers_Transactions] FOREIGN KEY([TransactionId])
REFERENCES [dbo].[Transactions] ([TransactionId])
GO
ALTER TABLE [dbo].[Transfers] CHECK CONSTRAINT [FK_Transfers_Transactions]
GO
ALTER TABLE [dbo].[Users]  WITH CHECK ADD  CONSTRAINT [FK_Users_Customers] FOREIGN KEY([CustomerId])
REFERENCES [dbo].[Customers] ([CustomerId])
GO
ALTER TABLE [dbo].[Users] CHECK CONSTRAINT [FK_Users_Customers]
GO
ALTER TABLE [dbo].[Users]  WITH CHECK ADD  CONSTRAINT [FK_Users_Employees] FOREIGN KEY([EmployeeId])
REFERENCES [dbo].[Employees] ([EmployeeId])
GO
ALTER TABLE [dbo].[Users] CHECK CONSTRAINT [FK_Users_Employees]
GO
ALTER TABLE [dbo].[Users]  WITH CHECK ADD  CONSTRAINT [FK_Users_Roles] FOREIGN KEY([RoleId])
REFERENCES [dbo].[Roles] ([RoleId])
GO
ALTER TABLE [dbo].[Users] CHECK CONSTRAINT [FK_Users_Roles]
GO
ALTER TABLE [dbo].[AccountOpeningRequests]  WITH CHECK ADD  CONSTRAINT [CK_AccountOpeningRequests_InitialDeposit] CHECK  (([InitialDeposit]>=(0)))
GO
ALTER TABLE [dbo].[AccountOpeningRequests] CHECK CONSTRAINT [CK_AccountOpeningRequests_InitialDeposit]
GO
ALTER TABLE [dbo].[AccountOpeningRequests]  WITH CHECK ADD  CONSTRAINT [CK_AccountOpeningRequests_Status] CHECK  (([Status]='Rejected' OR [Status]='Approved' OR [Status]='Pending'))
GO
ALTER TABLE [dbo].[AccountOpeningRequests] CHECK CONSTRAINT [CK_AccountOpeningRequests_Status]
GO
ALTER TABLE [dbo].[AccountTypes]  WITH CHECK ADD  CONSTRAINT [CK_AccountTypes_MinimumBalance] CHECK  (([MinimumBalance]>=(0)))
GO
ALTER TABLE [dbo].[AccountTypes] CHECK CONSTRAINT [CK_AccountTypes_MinimumBalance]
GO
ALTER TABLE [dbo].[AccountTypes]  WITH CHECK ADD  CONSTRAINT [CK_AccountTypes_Status] CHECK  (([Status]='Inactive' OR [Status]='Active'))
GO
ALTER TABLE [dbo].[AccountTypes] CHECK CONSTRAINT [CK_AccountTypes_Status]
GO
ALTER TABLE [dbo].[BankAccounts]  WITH CHECK ADD  CONSTRAINT [CK_BankAcccount_Status] CHECK  (([Status]='Inactive' OR [Status]='Active'))
GO
ALTER TABLE [dbo].[BankAccounts] CHECK CONSTRAINT [CK_BankAcccount_Status]
GO
ALTER TABLE [dbo].[BankAccounts]  WITH CHECK ADD  CONSTRAINT [CK_BankAccounts_Balance] CHECK  (([Balance]>=(0)))
GO
ALTER TABLE [dbo].[BankAccounts] CHECK CONSTRAINT [CK_BankAccounts_Balance]
GO
ALTER TABLE [dbo].[Banks]  WITH CHECK ADD  CONSTRAINT [CK_Bank_Status] CHECK  (([Status]='Inactive' OR [Status]='Active'))
GO
ALTER TABLE [dbo].[Banks] CHECK CONSTRAINT [CK_Bank_Status]
GO
ALTER TABLE [dbo].[Customers]  WITH CHECK ADD  CONSTRAINT [CK_Customer_Status] CHECK  (([Status]='Inactive' OR [Status]='Active'))
GO
ALTER TABLE [dbo].[Customers] CHECK CONSTRAINT [CK_Customer_Status]
GO
ALTER TABLE [dbo].[Employees]  WITH CHECK ADD  CONSTRAINT [CK_Employee_Status] CHECK  (([Status]='Inactive' OR [Status]='Active'))
GO
ALTER TABLE [dbo].[Employees] CHECK CONSTRAINT [CK_Employee_Status]
GO
ALTER TABLE [dbo].[Transactions]  WITH CHECK ADD  CONSTRAINT [CK_Transactions_Amount] CHECK  (([Amount]>(0)))
GO
ALTER TABLE [dbo].[Transactions] CHECK CONSTRAINT [CK_Transactions_Amount]
GO
ALTER TABLE [dbo].[Transactions]  WITH CHECK ADD  CONSTRAINT [CK_Transactions_Status] CHECK  (([STATUS]='Inactive' OR [STATUS]='Active'))
GO
ALTER TABLE [dbo].[Transactions] CHECK CONSTRAINT [CK_Transactions_Status]
GO
ALTER TABLE [dbo].[Transactions]  WITH CHECK ADD  CONSTRAINT [CK_Transactions_Type] CHECK  (([TransactionType]='TRANSFER' OR [TransactionType]='WITHDRAWAL' OR [TransactionType]='DEPOSIT'))
GO
ALTER TABLE [dbo].[Transactions] CHECK CONSTRAINT [CK_Transactions_Type]
GO
ALTER TABLE [dbo].[Transfers]  WITH CHECK ADD  CONSTRAINT [CK_Transfers_FromToAccount] CHECK  (([FromAccountId]<>[ToAccountId]))
GO
ALTER TABLE [dbo].[Transfers] CHECK CONSTRAINT [CK_Transfers_FromToAccount]
GO
ALTER TABLE [dbo].[Users]  WITH CHECK ADD  CONSTRAINT [CK_Users_RoleProfile] CHECK  (([RoleId]=(1) AND [CustomerId] IS NULL AND [EmployeeId] IS NULL OR [RoleId]=(2) AND [CustomerId] IS NULL AND [EmployeeId] IS NOT NULL OR [RoleId]=(3) AND [CustomerId] IS NOT NULL AND [EmployeeId] IS NULL))
GO
ALTER TABLE [dbo].[Users] CHECK CONSTRAINT [CK_Users_RoleProfile]
GO
/****** Object:  StoredProcedure [dbo].[sp_GetCustomers]    Script Date: 02-01-2027 18:37:20 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_GetCustomers]
AS
BEGIN 
	
	SET NOCOUNT ON;

	SELECT
		C.CustomerId,
		C.CustomerNumber,
		C.FullName,
		C.Email,
		C.Mobile,
		C.Address,
		C.Status,
		C.CreatedAt,
		U.Username
	FROM Customers C
	INNER JOIN Users U ON U.CustomerId = C.CustomerId
	ORDER BY C.CreatedAt DESC;

END 
GO
/****** Object:  StoredProcedure [dbo].[sp_GetEmployees]    Script Date: 02-01-2027 18:37:20 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_GetEmployees]
AS
BEGIN
	
	SET NOCOUNT ON;

	SELECT 
		e.EmployeeID,
		e.EmployeeNumber,
		e.FullName,
		u.UserName,
		e.Email,
		e.Mobile,
		e.BankId,
		b.BankName,
		e.Status,
		e.CreatedAt
	FROM Employees e
	INNER JOIN Banks b
	ON e.BankId = b.BankId
	INNER JOIN Users u
	ON e.EmployeeId = u.EmployeeId
	ORDER BY e.CreatedAt DESC

END 
GO
/****** Object:  StoredProcedure [dbo].[sp_Login]    Script Date: 02-01-2027 18:37:20 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Login]
    @Username VARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        U.UserId,
        U.Username,
        U.PasswordHash,
        U.RoleId,
        R.RoleName,
        U.CustomerId,
        U.EmployeeId,
        U.IsActive
    FROM Users U
    INNER JOIN Roles R
        ON U.RoleId = R.RoleId
    WHERE U.Username = @Username;
END;
GO
/****** Object:  StoredProcedure [dbo].[sp_RegisterAdmin]    Script Date: 02-01-2027 18:37:20 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[sp_RegisterAdmin](
	@Username VARCHAR(50),
	@PasswordHash NVARCHAR(255)
)
AS
BEGIN 
	
	SET NOCOUNT ON;
	SET XACT_ABORT ON;

	BEGIN TRY
		
		BEGIN TRANSACTION 
			
			-- Check Username already exists
			IF EXISTS 
			(
				SELECT 1 FROM Users WHERE UserName = @Username
			)
			BEGIN
				THROW 50001, 'Username already exists.', 1;
			END;

			-- Get the admin roleID 
			DECLARE @AdminRoleId INT;

			SELECT @AdminRoleId = RoleId
			FROM Roles 
			WHERE RoleName = 'Admin'

			IF @AdminRoleId IS NULL
			BEGIN 
				THROW 50002, 'Admin role does not exists', 1;
			END

			-- CREATE Admin Login 
			INSERT INTO Users
			(
				UserName,
				PasswordHash,
				RoleId,
				CustomerId,
				EmployeeId,
				IsActive
			)
			VALUES
			(
				@Username,
				@PasswordHash,
				@AdminRoleId,
				NULL,
				NULL,
				1
			);

		COMMIT TRANSACTION 

		SELECT 
			CAST (1 AS BIT) As Success,
			'Admin registred successfully' AS Message;

	END TRY 
	BEGIN CATCH 
		
		IF @@TRANCOUNT > 0 
			ROLLBACK TRANSACTION;

		THROW;
	END CATCH

END
GO
/****** Object:  StoredProcedure [dbo].[sp_RegisterEmployee]    Script Date: 02-01-2027 18:37:20 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_RegisterEmployee](
	@FullName NVARCHAR(50),
	@Email VARCHAR(50),
	@Mobile VARCHAR(50),
	@BankId INT,
	@Username VARCHAR(50),
	@PasswordHash NVARCHAR(50)
)
AS
BEGIN 
	
	SET NOCOUNT ON;
	SET XACT_ABORT ON;

	BEGIN TRY
		
		BEGIN TRANSACTION 
			
			-- 1. Validate Selected Bank 
			IF NOT EXISTS (
				SELECT 1 FROM Banks WHERE BankId = @BankId 
									  AND Status = 'Active'
			)
			BEGIN
				THROW 50001,'Selected bank is unavailable',1 ;
			END;

			-- 2. Get Employee role 
			DECLARE @EmployeeRoleId INT;

			SELECT @EmployeeRoleId = RoleId 
			FROM Roles WHERE RoleName = 'Employee';

			IF @EmployeeRoleId IS NULL
			BEGIN
				THROW 500002,'Employee role does not exists',1;
			END;

			-- 3. Generate Employee Number
			DECLARE @NextNumber BIGINT = NEXT VALUE FOR dbo.Seq_EmployeeNumber;

			DECLARE @EmployeeNumber VARCHAR(20) = 'EMP' + RIGHT('000000' + CAST(@NextNumber AS VARCHAR(20)),6);
			
			-- 4. Insert into Employee Profile 
			INSERT INTO Employees
			(
				EmployeeNumber,
				FullName,
				Email,
				Mobile,
				BankId,
				Status
			)
			VALUES
			(
				@EmployeeNumber,
				@FullName,
				@Email,
				@Mobile,
				@BankId,
				'Active'
			);

			-- 5 Get Newly Created Employee ID
			DECLARE @EmployeeId INT = SCOPE_IDENTITY();

			-- 6 Insert Into Employee Login 
			INSERT INTO Users
			(
				UserName,
				PasswordHash,
				RoleId,
				CustomerId,
				EmployeeId,
				IsActive
			)
			VALUES
			(
				@Username,
				@PasswordHash,
				@EmployeeRoleId,
				NULL,
				@EmployeeId,
				1
			);

		-- 7. Both Insert Succeed
		COMMIT TRANSACTION;

		SELECT 
			CAST(1 AS BIT) AS Success,
			'Employee registered successfully' AS Message,
			@EmployeeId AS EmployeeId,
			@EmployeeNumber AS EmployeeNumber;

	END TRY 

	BEGIN CATCH 
		
		-- undo all uncommited changes 
		IF @@ROWCOUNT > 0
		BEGIN
			ROLLBACK TRANSACTION;
		END;
		
		THROW;

	END CATCH 
	
END;
GO
/****** Object:  StoredProcedure [dbo].[sp_SaveUpdateBank]    Script Date: 02-01-2027 18:37:20 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_SaveUpdateBank](
	@BankId INT = 0,
	@BankName NVARCHAR(100),
	@BankCode NVARCHAR(20),
	@Status VARCHAR(20)
)
AS
BEGIN
	
	SET NOCOUNT ON;

	BEGIN TRY 
		
		-- Validate Bank Status 
		IF @Status NOT IN ('Active','Inactive')
			THROW 500001,'Invalid bank status',1

		-- INSERT 
		IF @BankId = 0
		BEGIN 
			
			INSERT INTO Banks
			(
				BankName,
				BankCode,
				Status
			)
			VALUES
			(
				@BankName,
				@BankCode,
				@Status
			)

			SELECT 
				CAST(1 AS BIT) As Success,
				'Bank saved successfully' AS Message;

		END

		-- UPDATE 
		ELSE 

		BEGIN 
			
			IF NOT EXISTS (
				SELECT 1 FROM Banks WHERE BankId = @BankId
			)
				THROW 500002,'Bank not found',1;

			UPDATE Banks
			SET 
				BankName = @BankName,
				BankCode = @BankCode,
				Status = @Status
			WHERE BankId = @BankId;

			SELECT 
				CAST(1 AS BIT) AS Success,
				'Bank updated successfully' As Message;

		END 
		
	END TRY

	BEGIN CATCH 
		THROW;
	END CATCH
	
END
GO
/****** Object:  StoredProcedure [dbo].[sp_SaveUpdateCustomer]    Script Date: 02-01-2027 18:37:20 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_SaveUpdateCustomer](
	@Gaction VARCHAR(10),
	@CustomerId INT = 0,
	@FullName NVARCHAR(50),
	@Email VARCHAR(50),
	@Mobile VARCHAR(50),
	@Address NVARCHAR(255),
	@Status VARCHAR(10),
	@Username VARCHAR(50),
	@PasswordHash NVARCHAR(255)
)
AS
BEGIN
	
	SET NOCOUNT ON;
	SET XACT_ABORT ON;

	BEGIN TRY
		
		BEGIN TRANSACTION 
			
			-- 1. Basic input validation
			IF @Gaction NOT IN ('N','E')
			BEGIN
				THROW 50001,'Invalid action',1;
			END;

			SET @FullName = TRIM(@FullName);
			SET @Email  = TRIM(@Email);
			SET @Mobile = TRIM(@Mobile);
			SET @Username = TRIM(@Username);
			SET @Address = NULLIF(TRIM(@Address),'');

			IF @FullName IS NULL OR @FullName = ''
				THROW 50002,'FullName is required',1;

			IF @Email IS NULL OR @Email = ''
				THROW 50003,'Email is required',1;

			IF @Mobile IS NULL OR @Mobile = ''
				THROW 50004,'Mobile is required',1;

			IF @Username IS NULL OR @UserName = ''
				THROW 50005,'Username is required',1;

			IF @Status IS NULL OR @Status NOT IN ('Active','Inactive')
				THROW 50006 , 'Invalid status',1;

			IF (@Gaction = 'N')
			BEGIN

				IF @CustomerId <> 0
					THROW 50007,'Invalid customer ID for registration',1

				IF @PasswordHash IS NULL OR @PasswordHash = ''
					THROW 50008,'Password is required',1;

				IF EXISTS (
					SELECT 1 FROM Customers WHERE Email = @Email
				)
					THROW 50009,'Email is already exists',1;

				IF EXISTS (
					SELECT 1 FROM Customers WHERE Mobile = @Mobile
				)
					THROW 50010,'Mobile is alredy exists',1;

				IF EXISTS (
					SELECT 1 FROM Users WHERE UserName = @Username
				)
					THROW 50011,'Username is already exists',1;

				DECLARE @RoleId INT;
				
				SELECT @RoleId = RoleId FROM Roles
				WHERE RoleName = 'Customer';

				IF @RoleId IS NULL 
					THROW 50012 ,'Customer role not found',1;

				DECLARE @NextNumber BIGINT = NEXT VALUE FOR dbo.Seq_CustomerNumber;
				
				DECLARE @CustomerNumber VARCHAR(50) = 'CUST' + RIGHT('000000' + CAST(@NextNumber AS VARCHAR(6)), 6);
				
				-- Insert Customer
				INSERT INTO Customers
				(FullName,CustomerNumber, Email, Mobile, Address,Status)
				VALUES
				(@FullName, @CustomerNumber, @Email, @Mobile, @Address, @Status)

				DECLARE @NewCustomerId INT = CONVERT(INT,SCOPE_IDENTITY());
				

				-- Insert Login Credentials
				INSERT INTO Users 
				(
					UserName,
					PasswordHash,
					RoleId,
					CustomerId,
					EmployeeId,
					IsActive
				)
				VALUES
				(
					@Username,
					@PasswordHash,
					@RoleId,
					@NewCustomerId,
					NULL,
					CASE WHEN @Status = 'Active' THEN 1 ELSE 0 END
				);

				COMMIT TRANSACTION

				SELECT 
					CAST (1 AS BIT) As Success,
					'Customer registred successfully' As Message,
					@NewCustomerId As CustomerId,
					@CustomerNumber As CustomerNumber;

				RETURN;

			END
			
			
			IF (@Gaction = 'E')
			BEGIN
				
				IF @CustomerId IS NULL OR @CustomerId <= 0
					THROW 50002,'Invalid Customer ID',1;

				IF NOT EXISTS (
					SELECT 1 FROM Customers WHERE CustomerId = @CustomerId
				) 
					THROW 50014,'Customer does not exists',1;
				
				-- Find User Id Associate With It 
				DECLARE @UserId INT;

				SELECT @UserId = UserId 
				FROM Users WHERE CustomerId = @CustomerId;

				IF @UserId IS NULL
					THROW 50015 ,'User not found for this customer',1;

				-- Check Dublictae Email 
				IF EXISTS (
					SELECT 1 FROM Customers WHERE Email = @Email 
					AND CustomerId <> @CustomerId
				)
					THROW 50016,'Email is already exists',1;

				-- Check Dublicate Mobile 
				IF EXISTS (
					SELECT 1 FROM Customers WHERE Mobile = @Mobile 
					AND CustomerId <> @CustomerId
				)
					THROW 50017,'mobile is already exists',1;

				--  Check dublicate username 
				IF EXISTS (
					SELECT 1 FROM Users WHERE UserName = @Username AND UserId <> @UserId
				)
					THROW 50018,'Username is already exists',1;
				
				-- Update Customer Table
				UPDATE Customers
				SET 
					FullName = @FullName,
					Email = @Email,
					Mobile = @Mobile,
					Address = @Address,
					Status = CASE WHEN @Status = 'Active' THEN 1 ELSE 0 END 
				WHERE CustomerId = @CustomerId;

				-- Update Login Information 
				UPDATE Users 
				SET 
					UserName = @UserId,
					IsActive = CASE WHEN @Status = 'Active' THEN 1 ELSE 0 END 
				WHERE UserId = @UserId;

				COMMIT TRANSACTION;

				SELECT 
					CAST (1 AS BIT) As Success,
					'Customer update successfully' As Message,
					@CustomerId As CustomerId;

				RETURN;

			END;

		COMMIT TRANSACTION;

		SELECT 
			CAST(1 AS BIT) As Success,
			'Customer Saved / Updated Successfully' As Message;

		RETURN;

	END TRY
	BEGIN CATCH
		
		IF XACT_STATE() <> 0
			ROLLBACK TRANSACTION; 
		
		THROW;

	END CATCH

END;
GO
/****** Object:  StoredProcedure [dbo].[sp_UpdateEmployee]    Script Date: 02-01-2027 18:37:20 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_UpdateEmployee](
	@EmployeeId INT,
	@FullName NVARCHAR(50),
	@Email VARCHAR(50),
	@Mobile VARCHAR(50),
	@BankId INT,
	@Username VARCHAR(50),
	@Status VARCHAR(10)
)
AS
BEGIN
	
	SET NOCOUNT ON;
	SET XACT_ABORT ON;

	BEGIN TRY
		
		BEGIN TRANSACTION 
			
			-- 1. Check employee exists
			IF NOT EXISTS
			(
				SELECT 1
				FROM Employees
				WHERE EmployeeId = @EmployeeId
			)
			BEGIN
				THROW 50001, 'Employee not found.', 1;
			END;

			-- 2. Validate bank
			IF NOT EXISTS
			(
				SELECT 1
				FROM Banks
				WHERE BankId = @BankId
				  AND Status = 'Active'
			)
			BEGIN
				THROW 50002, 'Selected bank is unavailable.', 1;
			END;

			-- 3. Validate status
			IF @Status NOT IN ('Active', 'Inactive')
			BEGIN
				THROW 50003, 'Invalid employee status.', 1;
			END;

			-- 4. Update Employee
			UPDATE Employees
			SET 
				FullName = @FullName,
				Email = @Email,
				Mobile = @Mobile,
				BankId = @BankId,
				Status = @Status
			WHERE EmployeeId = @EmployeeId;

			-- 5 Update Login Details 
			UPDATE Users
			SET
				Username = @Username,
				IsActive = CASE
					WHEN @Status = 'Active' THEN 1
					ELSE 0
				END
			WHERE EmployeeId = @EmployeeId;

			IF @@ROWCOUNT = 0
			BEGIN
				THROW 50004, 'Employee login account not found.', 1;
			END;

		COMMIT TRANSACTION;

		SELECT 
			CAST(1 AS BIT) AS Success,
			'Update successfully' As Message;

	END TRY

	BEGIN CATCH
		
		IF @@ROWCOUNT > 0
		BEGIN
			ROLLBACK TRANSACTION;
		END;

	END CATCH 

END;
GO
USE [master]
GO
ALTER DATABASE [BankingSystemDB] SET  READ_WRITE 
GO
