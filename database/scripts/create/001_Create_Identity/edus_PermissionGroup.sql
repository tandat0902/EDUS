DROP TABLE IF EXISTS [dbo].[edus_PermissionGroup]
GO

/*
=========================================================================================================
   Module      : Permission Group (edus_PermissionGroup.sql)
   -----------------------------------------------
   Copyright   : Copyright EDUS Co.,Ltd. 2026 All Rights Reserved.
=========================================================================================================
*/

--■■■■■■■■■■■■■■
--1. CREATE TABLE
--■■■■■■■■■■■■■■
CREATE TABLE [dbo].[edus_PermissionGroup]
(
	[permission_group_id] INT IDENTITY(1,1) NOT NULL,
	[group_name] VARCHAR(100) NOT NULL,
	[description] NVARCHAR(255) NULL
) ON [PRIMARY]
GO

--■■■■■■■■■■■■■■
--2. CREATE PRIMARY KEY
--■■■■■■■■■■■■■■
ALTER TABLE [dbo].[edus_PermissionGroup] ADD
	CONSTRAINT [PK_edus_PermissionGroup] PRIMARY KEY CLUSTERED
	(
		[permission_group_id]
	) ON [PRIMARY]
GO

--■■■■■■■■■■■■■■
--3. CREATE UNIQUE CONSTRAINT
--■■■■■■■■■■■■■■
ALTER TABLE [dbo].[edus_PermissionGroup] ADD
	CONSTRAINT [UQ_edus_PermissionGroup_GroupName]
	UNIQUE
	(
		[group_name]
	)
GO

--■■■■■■■■■■■■■■
--4. CREATE INDEX
--■■■■■■■■■■■■■■
CREATE NONCLUSTERED INDEX [IX_edus_PermissionGroup_GroupName] ON [dbo].[edus_PermissionGroup] ([group_name] )
GO