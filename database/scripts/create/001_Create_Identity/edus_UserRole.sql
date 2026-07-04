DROP TABLE IF EXISTS [dbo].[edus_UserRole]
GO

/*
=========================================================================================================
   Module      : UserRole (edus_UserRole.sql)
   -----------------------------------------------
   Copyright   : Copyright EDUS Co.,Ltd. 2026 All Rights Reserved.
=========================================================================================================
*/

--■■■■■■■■■■■■■■
--1. CREATE TABLE
--■■■■■■■■■■■■■■
CREATE TABLE [dbo].[edus_UserRole]
(
	[user_role_id] INT IDENTITY(1,1) NOT NULL,
	[user_id] INT NOT NULL,
	[role_id] INT NOT NULL,
	[assigned_at] DATETIME2 NOT NULL DEFAULT (SYSDATETIME()),
	[assigned_by] INT NULL
) ON [PRIMARY]
GO

--■■■■■■■■■■■■■■
--2. CREATE PRIMARY KEY
--■■■■■■■■■■■■■■
ALTER TABLE [dbo].[edus_UserRole] ADD
	CONSTRAINT [PK_edus_UserRole] PRIMARY KEY  CLUSTERED
	(
		[user_role_id]
	) ON [PRIMARY]
GO

--■■■■■■■■■■■■■■
--3. CREATE UNIQUE CONSTRAINT
--■■■■■■■■■■■■■■
ALTER TABLE [dbo].[edus_UserRole] ADD
	CONSTRAINT [UQ_edus_UserRole_User_Role] UNIQUE
	(
		[user_id],
		[role_id]
	)
GO

--■■■■■■■■■■■■■■
--4. CREATE FOREIGN KEY
--■■■■■■■■■■■■■■
ALTER TABLE [dbo].[edus_UserRole] WITH CHECK ADD
	CONSTRAINT [FK_edus_UserRole_User] FOREIGN KEY
	(
		[user_id]
	)
	REFERENCES [dbo].[edus_User]
	(
		[user_id]
	)
GO

ALTER TABLE [dbo].[edus_UserRole] WITH CHECK ADD
	CONSTRAINT [FK_edus_UserRole_Role] FOREIGN KEY
	(
		[role_id]
	)
	REFERENCES [dbo].[edus_Role]
	(
		[role_id]
	)
GO

ALTER TABLE [dbo].[edus_UserRole] WITH CHECK ADD
	CONSTRAINT [FK_edus_UserRole_AssignedBy] FOREIGN KEY
	(
		[assigned_by]
	)
	REFERENCES [dbo].[edus_User]
	(
		[user_id]
	)
GO

--■■■■■■■■■■■■■■
--5. CREATE INDEX
--■■■■■■■■■■■■■■
CREATE NONCLUSTERED INDEX [IX_edus_UserRole_UserId] ON [dbo].[edus_UserRole] ([user_id])
GO

CREATE NONCLUSTERED INDEX [IX_edus_UserRole_RoleId] ON [dbo].[edus_UserRole] ([role_id]);
GO

CREATE NONCLUSTERED INDEX [IX_edus_UserRole_AssignedBy] ON [dbo].[edus_UserRole] ([assigned_by]);
GO