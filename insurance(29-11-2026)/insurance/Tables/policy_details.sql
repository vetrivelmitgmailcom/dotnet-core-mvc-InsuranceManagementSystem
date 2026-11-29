CREATE TABLE [insurance].[policy_details] (
    [Policy_id]      BIGINT IDENTITY (1, 1) NOT NULL,
    [Customer_id]    BIGINT NOT NULL,
    [Insurance_id]   INT    NOT NULL,
    [Date_of_issue]  DATE   DEFAULT (NULL) NULL,
    [Date_of_expire] DATE   DEFAULT (NULL) NULL,
    [Status_id]      INT    NOT NULL,
    PRIMARY KEY CLUSTERED ([Policy_id] ASC),
    CONSTRAINT [fk_customer_id] FOREIGN KEY ([Customer_id]) REFERENCES [insurance].[customers] ([Customer_id]),
    CONSTRAINT [fk_insurance_id] FOREIGN KEY ([Insurance_id]) REFERENCES [insurance].[insurance_type_master] ([Insurance_id]),
    CONSTRAINT [fk_status_id] FOREIGN KEY ([Status_id]) REFERENCES [insurance].[status_master] ([Status_id])
);


GO

CREATE NONCLUSTERED INDEX [IX_policy_details_Insurance_id]
    ON [insurance].[policy_details]([Insurance_id] ASC);


GO

CREATE NONCLUSTERED INDEX [IX_policy_details_Customer_id]
    ON [insurance].[policy_details]([Customer_id] ASC);


GO

CREATE NONCLUSTERED INDEX [IX_policy_details_Status_id]
    ON [insurance].[policy_details]([Status_id] ASC);


GO

