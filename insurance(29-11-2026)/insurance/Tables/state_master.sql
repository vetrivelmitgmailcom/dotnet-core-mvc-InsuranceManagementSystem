CREATE TABLE [insurance].[state_master] (
    [State_id]   INT          IDENTITY (1, 1) NOT NULL,
    [State]      VARCHAR (30) NOT NULL,
    [Country_Id] INT          NOT NULL,
    PRIMARY KEY CLUSTERED ([State_id] ASC),
    CONSTRAINT [fk_countryF_id] FOREIGN KEY ([Country_Id]) REFERENCES [insurance].[country_master] ([Country_id])
);


GO

CREATE NONCLUSTERED INDEX [IX_state_master_Country_Id]
    ON [insurance].[state_master]([Country_Id] ASC);


GO

