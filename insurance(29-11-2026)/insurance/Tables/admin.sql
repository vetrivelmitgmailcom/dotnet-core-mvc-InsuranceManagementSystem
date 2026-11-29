CREATE TABLE [insurance].[admin] (
    [adminId]  INT           IDENTITY (1, 1) NOT NULL,
    [email]    VARCHAR (100) NULL,
    [password] VARCHAR (100) DEFAULT ('') NOT NULL,
    PRIMARY KEY CLUSTERED ([adminId] ASC)
);


GO

