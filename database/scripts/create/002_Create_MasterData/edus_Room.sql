DROP TABLE IF EXISTS [dbo].[edus_Room]
GO

/*
=========================================================================================================
   Module      : Room (edus_Room.sql)
   -----------------------------------------------
   Copyright   : Copyright EDUS Co.,Ltd. 2026 All Rights Reserved.
=========================================================================================================
*/

--■■■■■■■■■■■■■■
--1. CREATE TABLE
--■■■■■■■■■■■■■■
CREATE TABLE [dbo].[edus_Room]
(
	[room_id] INT IDENTITY(1,1) NOT NULL,
	[room_code] VARCHAR(20) NOT NULL,
	[room_name] NVARCHAR(100) NOT NULL,
	[building] NVARCHAR(100) NOT NULL,
	[floor] INT NOT NULL,
	[capacity] INT NOT NULL,
	[room_type] VARCHAR(50) NOT NULL,
	[status] VARCHAR(20) NOT NULL DEFAULT ('Active'),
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
ALTER TABLE [dbo].[edus_Room] ADD
	CONSTRAINT [PK_edus_Room] PRIMARY KEY CLUSTERED
	(
		[room_id]
	)
GO

--■■■■■■■■■■■■■■
--3. CREATE UNIQUE CONSTRAINT
--■■■■■■■■■■■■■■
ALTER TABLE [dbo].[edus_Room] ADD
	CONSTRAINT [UQ_edus_Room_RoomCode]
	UNIQUE
	(
		[room_code]
	)
GO

--■■■■■■■■■■■■■■
--4. CREATE FOREIGN KEY
--■■■■■■■■■■■■■■
ALTER TABLE [dbo].[edus_Room] WITH CHECK ADD
	CONSTRAINT [FK_edus_Room_CreatedBy] FOREIGN KEY
	(
		[created_by]
	)
	REFERENCES [dbo].[edus_User]
	(
		[user_id]
	)
GO

ALTER TABLE [dbo].[edus_Room] WITH CHECK ADD
	CONSTRAINT [FK_edus_Room_UpdatedBy] FOREIGN KEY
	(
		[updated_by]
	)
	REFERENCES [dbo].[edus_User]
	(
		[user_id]
	)
GO

ALTER TABLE [dbo].[edus_Room] WITH CHECK ADD
	CONSTRAINT [FK_edus_Room_DeletedBy] FOREIGN KEY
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
CREATE NONCLUSTERED INDEX [IX_edus_Room_RoomCode] ON [dbo].[edus_Room]([room_code])
GO

CREATE NONCLUSTERED INDEX [IX_edus_Room_Building] ON [dbo].[edus_Room]([building])
GO

CREATE NONCLUSTERED INDEX [IX_edus_Room_RoomType] ON [dbo].[edus_Room]([room_type])
GO

CREATE NONCLUSTERED INDEX [IX_edus_Room_Status] ON [dbo].[edus_Room]([status])
GO