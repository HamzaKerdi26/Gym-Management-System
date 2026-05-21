CREATE TABLE [dbo].[Trainer] (
    [TrainerID] INT IDENTITY (1, 1) NOT NULL,
    [Name] VARCHAR (100) NOT NULL,
    [Gender] VARCHAR (10) NULL,
    [PhoneNB] VARCHAR (20) NULL,
    [Age] INT NULL,
    [Subscription] VARCHAR (50) NULL,
    [TrainingTime] TIME (7) NULL,

    PRIMARY KEY CLUSTERED ([TrainerID] ASC),
    CHECK ([Age] > 18)
);