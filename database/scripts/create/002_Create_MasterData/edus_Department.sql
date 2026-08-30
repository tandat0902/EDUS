DROP TABLE IF EXISTS [dbo].[edus_Department]
GO

/*
=========================================================================================================
   Module      : Department (edus_Department.sql)
   -----------------------------------------------
   Copyright   : Copyright EDUS Co.,Ltd. 2026 All Rights Reserved.
=========================================================================================================
*/

--■■■■■■■■■■■■■■
--1. CREATE TABLE
--■■■■■■■■■■■■■■
CREATE TABLE [dbo].[edus_Department]
(
	[department_id] INT IDENTITY(1,1) NOT NULL,
	[department_name] NVARCHAR(100) NOT NULL,
	[description] NVARCHAR(255) NULL,
	[created_at] DATETIME2 NOT NULL DEFAULT (SYSDATETIME()),
	[created_by] INT NULL,
	[updated_at] DATETIME2 NULL,
	[updated_by] INT NULL,
	[deleted_at] DATETIME2 NULL,
	[deleted_by] INT NULL,
	[is_deleted] BIT NOT NULL DEFAULT (0)

) ON [PRIMARY]
GO

--■■■■■■■■■■■■■■
--2. CREATE PRIMARY KEY
--■■■■■■■■■■■■■■
ALTER TABLE [dbo].[edus_Department] ADD
	CONSTRAINT [PK_edus_Department] PRIMARY KEY CLUSTERED
	(
		[department_id]
	) ON [PRIMARY]
GO

--■■■■■■■■■■■■■■
--3. CREATE UNIQUE CONSTRAINT
--■■■■■■■■■■■■■■
ALTER TABLE [dbo].[edus_Department] ADD
	CONSTRAINT [UQ_edus_Department_DepartmentName]
	UNIQUE
	(
		[department_name]
	)
GO

--■■■■■■■■■■■■■■
--4. CREATE FOREIGN KEY
--■■■■■■■■■■■■■■
ALTER TABLE [dbo].[edus_Department] WITH CHECK ADD
	CONSTRAINT [FK_edus_Department_CreatedBy] FOREIGN KEY
	(
		[created_by]
	)
	REFERENCES [dbo].[edus_User]
	(
		[user_id]
	)
GO

ALTER TABLE [dbo].[edus_Department] WITH CHECK ADD
	CONSTRAINT [FK_edus_Department_UpdatedBy] FOREIGN KEY
	(
		[updated_by]
	)
	REFERENCES [dbo].[edus_User]
	(
		[user_id]
	)
GO

ALTER TABLE [dbo].[edus_Department] WITH CHECK ADD
	CONSTRAINT [FK_edus_Department_DeletedBy] FOREIGN KEY
	(
		[deleted_by]
	)
	REFERENCES [dbo].[edus_User]
	(
		[user_id]
	)
GO

--■■■■■■■■■■■■■■
--5. CREATE INDEX
--■■■■■■■■■■■■■■
CREATE NONCLUSTERED INDEX [IX_edus_Department_DepartmentName] ON [dbo].[edus_Department] ([department_name])
GO

CREATE NONCLUSTERED INDEX [IX_edus_Department_IsDeleted] ON [dbo].[edus_Department] ([is_deleted])
GO