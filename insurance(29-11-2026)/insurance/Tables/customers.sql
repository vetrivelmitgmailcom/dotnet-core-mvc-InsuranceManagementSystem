CREATE TABLE [insurance].[customers] (
    [Customer_id] BIGINT       IDENTITY (1, 1) NOT NULL,
    [First_name]  VARCHAR (20) NOT NULL,
    [Last_name]   VARCHAR (20) NOT NULL,
    [Status_id]   INT          DEFAULT ((0)) NOT NULL,
    PRIMARY KEY CLUSTERED ([Customer_id] ASC),
    CONSTRAINT [fk_status2_id] FOREIGN KEY ([Status_id]) REFERENCES [insurance].[status_master] ([Status_id])
);


GO

CREATE NONCLUSTERED INDEX [IX_customers_Status_id]
    ON [insurance].[customers]([Status_id] ASC);


GO

