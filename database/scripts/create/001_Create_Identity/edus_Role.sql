DROP TABLE IF EXISTS [dbo].[edus_Role]
GO

/*
=========================================================================================================
   Module      : Role (edus_Role.sql)
   -----------------------------------------------
   Copyright   : Copyright EDUS Co.,Ltd. 2026 All Rights Reserved.
=========================================================================================================
*/

--■■■■■■■■■■■■■■
--1. CREATE TABLE
--■■■■■■■■■■■■■■
CREATE TABLE [dbo].[edus_Role]
(
	[role_id] INT IDENTITY(1,1) NOT NULL,
	[role_name] NVARCHAR(50) NOT NULL,
	[description] NVARCHAR(255) NULL,
	[is_system] BIT NOT NULL DEFAULT(0),
	[created_at] DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
	[created_by] INT NULL,
	[updated_at] DATETIME2 NULL,
	[updated_by] INT NULL,
	[deleted_at] DATETIME2 NULL,
	[deleted_by] INT NULL,
	[is_deleted] BIT NOT NULL DEFAULT(0)
) ON [PRIMARY]
GO

--■■■■■■■■■■■■■■
--2. CREATE PRIMARY KEY
--■■■■■■■■■■■■■■
ALTER TABLE [dbo].[edus_Role] ADD
	CONSTRAINT [PK_edus_Role] PRIMARY KEY CLUSTERED
	(
		[role_id]
	) ON [PRIMARY]
GO

--■■■■■■■■■■■■■■
--3. CREATE FOREIGN KEY
--■■■■■■■■■■■■■■
ALTER TABLE [dbo].[edus_Role] WITH CHECK ADD
	CONSTRAINT [FK_edus_Role_CreatedBy] FOREIGN KEY
	(
		[created_by]
	)
	REFERENCES [dbo].[edus_User]([user_id]);
GO

ALTER TABLE [dbo].[edus_Role] WITH CHECK ADD
	CONSTRAINT [FK_edus_Role_UpdatedBy] FOREIGN KEY
	(
		[updated_by]
	)
	REFERENCES [dbo].[edus_User]([user_id]);
GO

ALTER TABLE [dbo].[edus_Role] WITH CHECK ADD
	CONSTRAINT [FK_edus_Role_DeletedBy] FOREIGN KEY
	(
		[deleted_by]
	)
	REFERENCES [dbo].[edus_User]([user_id]);
GO

--■■■■■■■■■■■■■■
--4. CREATE INDEX
--■■■■■■■■■■■■■■
CREATE INDEX [IX_edus_Role_RoleName] ON [dbo].[edus_Role]([role_name]);
GO

CREATE INDEX [IX_edus_Role_IsDeleted] ON [dbo].[edus_Role]([is_deleted]);
GO