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


CREATE PROCEDURE dbo.sp_SaveUpdateBank(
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
			
			INSERT INTO Bank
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
				SELECT 1 FROM Bank WHERE BankId = @BankId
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



SELECT * FROM Roles

SELECT * FROM INFORMATION_SCHEMA.TABLES






