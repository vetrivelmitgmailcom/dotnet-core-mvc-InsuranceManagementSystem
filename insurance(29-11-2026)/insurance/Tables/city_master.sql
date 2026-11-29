CREATE TABLE [insurance].[city_master] (
    [City_id]  INT          IDENTITY (1, 1) NOT NULL,
    [City]     VARCHAR (30) NOT NULL,
    [State_Id] INT          NOT NULL,
    PRIMARY KEY CLUSTERED ([City_id] ASC),
    CONSTRAINT [fk_stateF_id] FOREIGN KEY ([State_Id]) REFERENCES [insurance].[state_master] ([State_id])
);


GO

CREATE NONCLUSTERED INDEX [IX_city_master_State_Id]
    ON [insurance].[city_master]([State_Id] ASC);


GO

