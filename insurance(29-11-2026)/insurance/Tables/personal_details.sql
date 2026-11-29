CREATE TABLE [insurance].[personal_details] (
    [Personal_id]       BIGINT       IDENTITY (1, 1) NOT NULL,
    [customer_id]       BIGINT       NOT NULL,
    [Dob]               DATE         NOT NULL,
    [Gender_id]         INT          DEFAULT (NULL) NULL,
    [Marital_status_id] INT          DEFAULT (NULL) NULL,
    [Mobile_number]     BIGINT       NOT NULL,
    [Email]             VARCHAR (40) NOT NULL,
    [Aadhar_number]     VARCHAR (20) NOT NULL,
    [PAN_number]        VARCHAR (15) NOT NULL,
    [Street]            VARCHAR (30) DEFAULT (NULL) NULL,
    [City_id]           INT          NOT NULL,
    [State_id]          INT          NOT NULL,
    [Country_id]        INT          NOT NULL,
    [Postal_code]       BIGINT       DEFAULT (NULL) NULL,
    PRIMARY KEY CLUSTERED ([Personal_id] ASC),
    CONSTRAINT [fk_city2_id] FOREIGN KEY ([City_id]) REFERENCES [insurance].[city_master] ([City_id]),
    CONSTRAINT [fk_country2_id] FOREIGN KEY ([Country_id]) REFERENCES [insurance].[country_master] ([Country_id]),
    CONSTRAINT [fk_customer2_id] FOREIGN KEY ([customer_id]) REFERENCES [insurance].[customers] ([Customer_id]),
    CONSTRAINT [fk_gender2_id] FOREIGN KEY ([Gender_id]) REFERENCES [insurance].[gender_master] ([Gender_id]),
    CONSTRAINT [fk_marital_status2_id] FOREIGN KEY ([Marital_status_id]) REFERENCES [insurance].[marital_status_master] ([Marital_status_id]),
    CONSTRAINT [fk_state2_id] FOREIGN KEY ([State_id]) REFERENCES [insurance].[state_master] ([State_id]),
    UNIQUE NONCLUSTERED ([Aadhar_number] ASC),
    UNIQUE NONCLUSTERED ([Email] ASC),
    UNIQUE NONCLUSTERED ([Mobile_number] ASC),
    UNIQUE NONCLUSTERED ([PAN_number] ASC)
);


GO

CREATE UNIQUE NONCLUSTERED INDEX [UQ__personal__0CB01CC4E84EC167]
    ON [insurance].[personal_details]([PAN_number] ASC);


GO

CREATE NONCLUSTERED INDEX [IX_personal_details_Marital_status_id]
    ON [insurance].[personal_details]([Marital_status_id] ASC);


GO

CREATE UNIQUE NONCLUSTERED INDEX [UQ__personal__9E090FFF73DA8EAF]
    ON [insurance].[personal_details]([Mobile_number] ASC);


GO

CREATE NONCLUSTERED INDEX [IX_personal_details_Country_id]
    ON [insurance].[personal_details]([Country_id] ASC);


GO

CREATE NONCLUSTERED INDEX [IX_personal_details_customer_id]
    ON [insurance].[personal_details]([customer_id] ASC);


GO

CREATE NONCLUSTERED INDEX [IX_personal_details_Gender_id]
    ON [insurance].[personal_details]([Gender_id] ASC);


GO

CREATE UNIQUE NONCLUSTERED INDEX [UQ__personal__A9D1053460EF173E]
    ON [insurance].[personal_details]([Email] ASC);


GO

CREATE NONCLUSTERED INDEX [IX_personal_details_City_id]
    ON [insurance].[personal_details]([City_id] ASC);


GO

CREATE UNIQUE NONCLUSTERED INDEX [UQ__personal__097AF695983FC34F]
    ON [insurance].[personal_details]([Aadhar_number] ASC);


GO

CREATE NONCLUSTERED INDEX [IX_personal_details_State_id]
    ON [insurance].[personal_details]([State_id] ASC);


GO

