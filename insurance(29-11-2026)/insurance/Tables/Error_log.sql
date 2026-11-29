CREATE TABLE [insurance].[Error_log] (
    [Error_code] INT            IDENTITY (100001, 1) NOT NULL,
    [Reason]     NVARCHAR (250) NULL,
    [Date_]      DATETIME       NULL
);


GO

