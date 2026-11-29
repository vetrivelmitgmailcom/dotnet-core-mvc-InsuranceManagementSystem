CREATE TABLE [insurance].[nominee_details] (
    [Nominee_id]      BIGINT       IDENTITY (1, 1) NOT NULL,
    [Nominee_name]    VARCHAR (20) NOT NULL,
    [Policy_id]       BIGINT       NOT NULL,
    [Dob]             DATE         DEFAULT (NULL) NULL,
    [Gender_id]       INT          DEFAULT (NULL) NULL,
    [Mobile_number]   BIGINT       NOT NULL,
    [Aadhar_number]   VARCHAR (20) NOT NULL,
    [PAN_number]      VARCHAR (15) NOT NULL,
    [Relationship_id] INT          DEFAULT (NULL) NULL,
    PRIMARY KEY CLUSTERED ([Nominee_id] ASC),
    CONSTRAINT [fk_gender_id] FOREIGN KEY ([Gender_id]) REFERENCES [insurance].[gender_master] ([Gender_id]),
    CONSTRAINT [fk_policy2_id] FOREIGN KEY ([Policy_id]) REFERENCES [insurance].[policy_details] ([Policy_id]),
    CONSTRAINT [fk_relationship_id] FOREIGN KEY ([Relationship_id]) REFERENCES [insurance].[relationship_master] ([Relationship_id]),
    UNIQUE NONCLUSTERED ([Aadhar_number] ASC),
    UNIQUE NONCLUSTERED ([Mobile_number] ASC),
    UNIQUE NONCLUSTERED ([PAN_number] ASC)
);


GO

CREATE UNIQUE NONCLUSTERED INDEX [UQ__nominee___097AF695B810004D]
    ON [insurance].[nominee_details]([Aadhar_number] ASC);


GO

CREATE NONCLUSTERED INDEX [IX_nominee_details_Relationship_id]
    ON [insurance].[nominee_details]([Relationship_id] ASC);


GO

CREATE NONCLUSTERED INDEX [IX_nominee_details_Gender_id]
    ON [insurance].[nominee_details]([Gender_id] ASC);


GO

CREATE UNIQUE NONCLUSTERED INDEX [UQ__nominee___0CB01CC46680DD9B]
    ON [insurance].[nominee_details]([PAN_number] ASC);


GO

CREATE UNIQUE NONCLUSTERED INDEX [UQ__nominee___9E090FFF6CB3CDBF]
    ON [insurance].[nominee_details]([Mobile_number] ASC);


GO

CREATE NONCLUSTERED INDEX [IX_nominee_details_Policy_id]
    ON [insurance].[nominee_details]([Policy_id] ASC);


GO

