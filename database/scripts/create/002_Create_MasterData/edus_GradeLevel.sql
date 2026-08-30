DROP TABLE IF EXISTS [dbo].[edus_GradeLevel]
GO

/*
=========================================================================================================
   Module      : Grade Level (edus_GradeLevel.sql)
   -----------------------------------------------
   Copyright   : Copyright EDUS Co.,Ltd. 2026 All Rights Reserved.
=========================================================================================================
*/

--■■■■■■■■■■■■■■
--1. CREATE TABLE
--■■■■■■■■■■■■■■
CREATE TABLE [dbo].[edus_GradeLevel]
(
	[grade_level_id] INT IDENTITY(1,1) NOT NULL,
	[grade_name] NVARCHAR(50) NOT NULL,
	[display_order] INT NOT NULL DEFAULT (0)
) ON [PRIMARY]
GO

--■■■■■■■■■■■■■■
--2. CREATE PRIMARY KEY
--■■■■■■■■■■■■■■
ALTER TABLE [dbo].[edus_GradeLevel] ADD
	CONSTRAINT [PK_edus_GradeLevel] PRIMARY KEY CLUSTERED
	(
		[grade_level_id]
	) ON [PRIMARY]
GO

--■■■■■■■■■■■■■■
--3. CREATE UNIQUE CONSTRAINT
--■■■■■■■■■■■■■■
ALTER TABLE [dbo].[edus_GradeLevel] ADD
	CONSTRAINT [UQ_edus_GradeLevel_GradeName]
	UNIQUE
	(
		[grade_name]
	)
GO

ALTER TABLE [dbo].[edus_GradeLevel] ADD
	CONSTRAINT [UQ_edus_GradeLevel_DisplayOrder]
	UNIQUE
	(
		[display_order]
	)
GO

--■■■■■■■■■■■■■■
--4. CREATE INDEX
--■■■■■■■■■■■■■■
CREATE NONCLUSTERED INDEX [IX_edus_GradeLevel_DisplayOrder] ON [dbo].[edus_GradeLevel] ([display_order])
GO