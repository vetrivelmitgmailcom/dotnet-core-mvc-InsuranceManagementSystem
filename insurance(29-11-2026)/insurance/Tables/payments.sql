CREATE TABLE [insurance].[payments] (
    [Payment_id]      BIGINT          IDENTITY (1, 1) NOT NULL,
    [Premium_Id]      BIGINT          NOT NULL,
    [Payment_type_id] INT             DEFAULT (NULL) NULL,
    [Amount]          DECIMAL (10, 2) DEFAULT (NULL) NULL,
    [Payment_Date]    DATE            DEFAULT (NULL) NULL,
    PRIMARY KEY CLUSTERED ([Payment_id] ASC),
    CONSTRAINT [fk_payment_type_id] FOREIGN KEY ([Payment_type_id]) REFERENCES [insurance].[payment_type_master] ([Payment_type_id]),
    CONSTRAINT [fk_primium_id] FOREIGN KEY ([Premium_Id]) REFERENCES [insurance].[policy_value] ([Premium_id])
);


GO

CREATE NONCLUSTERED INDEX [IX_payments_Payment_type_id]
    ON [insurance].[payments]([Payment_type_id] ASC);


GO

CREATE NONCLUSTERED INDEX [IX_payments_Premium_Id]
    ON [insurance].[payments]([Premium_Id] ASC);


GO

