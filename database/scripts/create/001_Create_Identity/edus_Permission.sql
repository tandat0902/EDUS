DROP TABLE IF EXISTS [dbo].[edus_Permission]
GO

/*
=========================================================================================================
   Module      : Permission (edus_Permission.sql)
   -----------------------------------------------
   Copyright   : Copyright EDUS Co.,Ltd. 2026 All Rights Reserved.
=========================================================================================================
*/

--■■■■■■■■■■■■■■
--1. CREATE TABLE
--■■■■■■■■■■■■■■
CREATE TABLE [dbo].[edus_Permission]
(
	[permission_id] INT IDENTITY(1,1) NOT NULL,
	[permission_group_id] INT NOT NULL,
	[permission_name] VARCHAR(100) NOT NULL,
	[description] NVARCHAR(255) NULL,
	[module] VARCHAR(50) NOT NULL,
	[action] VARCHAR(50) NOT NULL
) ON [PRIMARY]
GO

--■■■■■■■■■■■■■■
--2. CREATE PRIMARY KEY
--■■■■■■■■■■■■■■
ALTER TABLE [dbo].[edus_Permission] ADD
	CONSTRAINT [PK_edus_Permission] PRIMARY KEY CLUSTERED
	(
		[permission_id]
	) ON [PRIMARY]
GO

--■■■■■■■■■■■■■■
--3. CREATE UNIQUE CONSTRAINT
--■■■■■■■■■■■■■■
ALTER TABLE [dbo].[edus_Permission] ADD
	CONSTRAINT [UQ_edus_Permission_Name]
	UNIQUE
	(
		[permission_name]
	)
GO

--■■■■■■■■■■■■■■
--4. CREATE FOREIGN KEY
--■■■■■■■■■■■■■■
ALTER TABLE [dbo].[edus_Permission] WITH CHECK ADD
	CONSTRAINT [FK_edus_Permission_PermissionGroup]
	FOREIGN KEY
	(
		[permission_group_id]
	)
	REFERENCES [dbo].[edus_PermissionGroup]
	(
		[permission_group_id]
	)
GO

--■■■■■■■■■■■■■■
--5. CREATE INDEX
--■■■■■■■■■■■■■■
CREATE NONCLUSTERED INDEX [IX_edus_Permission_PermissionGroupId] ON [dbo].[edus_Permission] ([permission_group_id])
GO

CREATE NONCLUSTERED INDEX [IX_edus_Permission_PermissionName] ON [dbo].[edus_Permission] ([permission_name])
GO