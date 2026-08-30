DROP TABLE IF EXISTS [dbo].[edus_RefreshToken]
GO

/*
=========================================================================================================
   Module      : Refresh Token (edus_RefreshToken.sql)
   -----------------------------------------------
   Copyright   : Copyright EDUS Co.,Ltd. 2026 All Rights Reserved.
=========================================================================================================
*/

--■■■■■■■■■■■■■■
--1. CREATE TABLE
--■■■■■■■■■■■■■■
CREATE TABLE [dbo].[edus_RefreshToken]
(
	[refresh_token_id] INT IDENTITY(1,1) NOT NULL,
	[user_id] INT NOT NULL,
	[token] VARCHAR(500) NOT NULL,
	[expires_at] DATETIME2 NOT NULL,
	[revoked_at] DATETIME2 NULL,
	[created_at] DATETIME2 NOT NULL DEFAULT (SYSDATETIME()),
	[created_by] INT NULL,
	[ip_address] VARCHAR(45) NULL,
	[user_agent] NVARCHAR(500) NULL,
	[device_name] NVARCHAR(100) NULL
) ON [PRIMARY]
GO

--■■■■■■■■■■■■■■
--2. CREATE PRIMARY KEY
--■■■■■■■■■■■■■■
ALTER TABLE [dbo].[edus_RefreshToken] ADD
	CONSTRAINT [PK_edus_RefreshToken] PRIMARY KEY CLUSTERED
	(
		[refresh_token_id]
	) ON [PRIMARY]
GO

--■■■■■■■■■■■■■■
--3. CREATE FOREIGN KEY
--■■■■■■■■■■■■■■
ALTER TABLE [dbo].[edus_RefreshToken] WITH CHECK ADD
	CONSTRAINT [FK_edus_RefreshToken_User]
	FOREIGN KEY
	(
		[user_id]
	)
	REFERENCES [dbo].[edus_User]
	(
		[user_id]
	)
GO

ALTER TABLE [dbo].[edus_RefreshToken] WITH CHECK ADD
	CONSTRAINT [FK_edus_RefreshToken_CreatedBy]
	FOREIGN KEY
	(
		[created_by]
	)
	REFERENCES [dbo].[edus_User]
	(
		[user_id]
	)
GO

--■■■■■■■■■■■■■■
--4. CREATE INDEX
--■■■■■■■■■■■■■■
CREATE NONCLUSTERED INDEX [IX_edus_RefreshToken_UserId] ON [dbo].[edus_RefreshToken] ([user_id])
GO

CREATE NONCLUSTERED INDEX [IX_edus_RefreshToken_Token] ON [dbo].[edus_RefreshToken]([token])
GO

CREATE NONCLUSTERED INDEX [IX_edus_RefreshToken_ExpiresAt] ON [dbo].[edus_RefreshToken] ([expires_at])
GO