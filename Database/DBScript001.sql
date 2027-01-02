use BankingSystemDB;

SELECT name from sys.procedures;


CREATE PROCEDURE dbo.sp_RegisterAdmin(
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



CREATE OR ALTER PROCEDURE dbo.sp_Login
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

CREATE OR ALTER PROCEDURE dbo.sp_SaveUpdateBank(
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

-- Admin 
-- 123


SELECT * FROM Users
SELECT * FROM Employees;



SELECT * FROM Roles

SELECT * FROM INFORMATION_SCHEMA.TABLES

use BankingSystemDB;

SELECT * FROM sys.procedures;

EXEC sp_SaveUpdateBank @BankId = 0,
					   @BankName = 'Bank 1',
					   @BankCode = 'BANK001',
					   @Status = 'Active';



EXEC  sp_rename 'Employees.empoyeeNumber','EmployeeNumber','COLUMN';




-- Get Employees 

CREATE OR ALTER PROCEDURE dbo.sp_GetEmployees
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

EXEC dbo.sp_GetEmployees


use Bank

use BankingSystemDB

SELECT name from sys.procedures;



CREATE OR ALTER PROCEDURE dbo.sp_RegisterEmployee(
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

SELECT name from sys.procedures;

use BankingSystemDB;

-- CREATE SEQ
CREATE SEQUENCE Seq_EmployeeNumber
	AS BIGINT 
	START WITH 1
	INCREMENT BY 1;


SELECT * FROM Employees;



CREATE OR ALTER PROCEDURE dbo.sp_UpdateEmployee(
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


-- Customers Section 

SELECT * FROM Customers;


-- Procedure For Get Customers 

CREATE OR ALTER PROCEDURE dbo.sp_GetCustomers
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


EXEC sp_GetCustomers;



