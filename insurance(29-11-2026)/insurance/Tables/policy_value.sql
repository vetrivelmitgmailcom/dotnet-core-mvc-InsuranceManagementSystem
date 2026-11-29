CREATE TABLE [insurance].[policy_value] (
    [Premium_id]             BIGINT          IDENTITY (1, 1) NOT NULL,
    [policy_id]              BIGINT          NOT NULL,
    [Amount_of_period]       INT             DEFAULT (NULL) NULL,
    [Insured_Declared_value] DECIMAL (10, 2) DEFAULT (NULL) NULL,
    [premium_to_be_paid]     DECIMAL (10, 2) DEFAULT (NULL) NULL,
    [mode_of_premium_id]     INT             DEFAULT (NULL) NULL,
    PRIMARY KEY CLUSTERED ([Premium_id] ASC),
    CONSTRAINT [fk_mode_of_premium_id] FOREIGN KEY ([mode_of_premium_id]) REFERENCES [insurance].[mode_of_premium_master] ([mode_of_premium_id]),
    CONSTRAINT [fk_policy3_id] FOREIGN KEY ([policy_id]) REFERENCES [insurance].[policy_details] ([Policy_id]),
    UNIQUE NONCLUSTERED ([policy_id] ASC)
);


GO

CREATE UNIQUE NONCLUSTERED INDEX [UQ__policy_v__47DA3F02C1715153]
    ON [insurance].[policy_value]([policy_id] ASC);


GO

CREATE NONCLUSTERED INDEX [IX_policy_value_mode_of_premium_id]
    ON [insurance].[policy_value]([mode_of_premium_id] ASC);


GO

