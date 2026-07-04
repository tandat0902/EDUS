DROP TABLE IF EXISTS [dbo].[edus_User]
GO

/*
=========================================================================================================
   Module      : User (edus_User.sql)
   -----------------------------------------------
   Copyright   : Copyright EDUS Co.,Ltd. 2026 All Rights Reserved.
=========================================================================================================
*/

--■■■■■■■■■■■■■■
--1. CREATE TABLE
--■■■■■■■■■■■■■■
CREATE TABLE [dbo].[edus_User]
(
	[user_id] INT IDENTITY(1,1) NOT NULL,
	[username] NVARCHAR(50) NOT NULL,
	[password_hash] NVARCHAR(256) NOT NULL,
	[full_name] NVARCHAR(100) NOT NULL DEFAULT (N''),
	[email] VARCHAR(256) NOT NULL,
	[phone] VARCHAR(20) NULL,
	[avatar_url] VARCHAR(500) NULL,
	[gender] TINYINT NOT NULL DEFAULT(0),
	[date_of_birth] DATE NULL,
	[is_active] BIT NOT NULL DEFAULT(1),
	[email_verified] BIT NOT NULL DEFAULT(0),
	[phone_verified] BIT NOT NULL DEFAULT(0),
	[failed_login_count] INT NOT NULL DEFAULT(0),
	[locked_until] DATETIME2 NULL,
	[password_changed_at] DATETIME2 NULL,
	[security_stamp] UNIQUEIDENTIFIER NOT NULL DEFAULT NEWID(),
	[concurrency_stamp] UNIQUEIDENTIFIER NOT NULL DEFAULT NEWID(),
	[last_login] DATETIME2 NULL,
	[created_at] DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
	[created_by] INT NULL,
	[updated_at] DATETIME2 NULL,
	[updated_by] INT NULL,
	[deleted_at] DATETIME2 NULL,
	[deleted_by] INT NULL,
	[is_deleted] BIT NOT NULL DEFAULT 0
) ON [PRIMARY]
GO

--■■■■■■■■■■■■■■
--2. CREATE PRIMARY KEY
--■■■■■■■■■■■■■■
ALTER TABLE [dbo].[edus_User] ADD
	CONSTRAINT [PK_edus_User] PRIMARY KEY  CLUSTERED
	(
		[user_id]
	) ON [PRIMARY]
GO

--■■■■■■■■■■■■■■
--3. CREATE UNIQUE CONSTRAINT
--■■■■■■■■■■■■■■
ALTER TABLE [dbo].[edus_User] ADD
	CONSTRAINT [UQ_edus_User_Username]
	UNIQUE
	(
		[username]
	);
GO

ALTER TABLE [dbo].[edus_User] ADD
	CONSTRAINT [UQ_edus_User_Email] 
	UNIQUE
	(
		[email]
	);
GO

--■■■■■■■■■■■■■■
--4. CREATE FOREIGN KEY
--■■■■■■■■■■■■■■
ALTER TABLE [dbo].[edus_User] WITH CHECK ADD
	CONSTRAINT [FK_edus_User_CreatedBy] FOREIGN KEY
	(
		[created_by]
	)
	REFERENCES [dbo].[edus_User] ([user_id])
GO

ALTER TABLE [dbo].[edus_User] WITH CHECK ADD
	CONSTRAINT [FK_edus_User_UpdatedBy] FOREIGN KEY
	(
		[updated_by]
	)
	REFERENCES [dbo].[edus_User] ([user_id]);
GO

ALTER TABLE [dbo].[edus_User] WITH CHECK ADD
	CONSTRAINT [FK_edus_User_DeletedBy] FOREIGN KEY
	(
		[deleted_by]
	)
	REFERENCES [dbo].[edus_User] ([user_id]);
GO

--■■■■■■■■■■■■■■
--5. CREATE INDEX
--■■■■■■■■■■■■■■
CREATE NONCLUSTERED INDEX [IX_edus_User_Username] ON [dbo].[edus_User]([username]);
GO

CREATE NONCLUSTERED INDEX [IX_edus_User_Email] ON [dbo].[edus_User]([email]);
GO

CREATE NONCLUSTERED INDEX [IX_edus_User_Phone] ON [dbo].[edus_User]([phone]);
GO

CREATE NONCLUSTERED INDEX [IX_edus_User_IsActive] ON [dbo].[edus_User]([is_active]);
GO

CREATE NONCLUSTERED INDEX [IX_edus_User_IsDeleted] ON [dbo].[edus_User]([is_deleted]);
GO