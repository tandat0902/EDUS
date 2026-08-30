DROP TABLE IF EXISTS [dbo].[edus_RolePermission]
GO

/*
=========================================================================================================
   Module      : Role Permission (edus_RolePermission.sql)
   -----------------------------------------------
   Copyright   : Copyright EDUS Co.,Ltd. 2026 All Rights Reserved.
=========================================================================================================
*/

--■■■■■■■■■■■■■■
--1. CREATE TABLE
--■■■■■■■■■■■■■■
CREATE TABLE [dbo].[edus_RolePermission]
(
	[role_permission_id] INT IDENTITY(1,1) NOT NULL,
	[role_id] INT NOT NULL,
	[permission_id] INT NOT NULL
) ON [PRIMARY]
GO

--■■■■■■■■■■■■■■
--2. CREATE PRIMARY KEY
--■■■■■■■■■■■■■■
ALTER TABLE [dbo].[edus_RolePermission] ADD
	CONSTRAINT [PK_edus_RolePermission] PRIMARY KEY CLUSTERED
	(
		[role_permission_id]
	) ON [PRIMARY]
GO

--■■■■■■■■■■■■■■
--3. CREATE UNIQUE CONSTRAINT
--■■■■■■■■■■■■■■
ALTER TABLE [dbo].[edus_RolePermission] ADD
	CONSTRAINT [UQ_edus_RolePermission_Role_Permission] UNIQUE
	(
		[role_id],
		[permission_id]
	)
GO

--■■■■■■■■■■■■■■
--4. CREATE FOREIGN KEY
--■■■■■■■■■■■■■■
ALTER TABLE [dbo].[edus_RolePermission] WITH CHECK ADD
	CONSTRAINT [FK_edus_RolePermission_Role] FOREIGN KEY
	(
		[role_id]
	)
	REFERENCES [dbo].[edus_Role]
	(
		[role_id]
	)
GO

ALTER TABLE [dbo].[edus_RolePermission] WITH CHECK ADD
	CONSTRAINT [FK_edus_RolePermission_Permission] FOREIGN KEY
	(
		[permission_id]
	)
	REFERENCES [dbo].[edus_Permission]
	(
		[permission_id]
	)
GO

--■■■■■■■■■■■■■■
--5. CREATE INDEX
--■■■■■■■■■■■■■■
CREATE NONCLUSTERED INDEX [IX_edus_RolePermission_RoleId] ON [dbo].[edus_RolePermission] ([role_id])
GO

CREATE NONCLUSTERED INDEX [IX_edus_RolePermission_PermissionId] ON [dbo].[edus_RolePermission] ([permission_id])
GO