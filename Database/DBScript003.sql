use BankingSystemDB


SELECT * FROM Banks;


-- Create Update Save 

CREATE SEQUENCE dbo.Seq_CustomerNumber
	AS BIGINT
	START WITH 1
	INCREMENT BY 1;

CREATE OR ALTER PROCEDURE dbo.sp_SaveUpdateCustomer(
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


































































