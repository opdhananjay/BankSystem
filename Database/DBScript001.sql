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


-- Admin 
-- 123


SELECT * FROM Users



SELECT * FROM Roles

SELECT * FROM INFORMATION_SCHEMA.TABLES






