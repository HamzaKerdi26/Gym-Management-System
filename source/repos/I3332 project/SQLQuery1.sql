CREATE TABLE [dbo].[MemberTrainer] (
    [MemberID]  INT NOT NULL,
    [TrainerID] INT NOT NULL,

    CONSTRAINT PK_MemberTrainer 
        PRIMARY KEY ([MemberID], [TrainerID]),

    CONSTRAINT FK_MemberTrainer_Member 
        FOREIGN KEY ([MemberID]) 
        REFERENCES [dbo].[Member] ([MemberID]),

    CONSTRAINT FK_MemberTrainer_Trainer 
        FOREIGN KEY ([TrainerID]) 
        REFERENCES [dbo].[Trainer] ([TrainerID])
);