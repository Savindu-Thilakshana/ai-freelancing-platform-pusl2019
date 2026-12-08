USE AIFreelancingDB;
GO

CREATE OR ALTER TRIGGER dbo.trg_Assignment_AfterInsert
ON Assignment
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE p SET ProposalStatus = 'Accepted'
    FROM Proposal p
    JOIN inserted i ON i.ProposalID = p.ProposalID;

    UPDATE pr SET ProjectStatus = 'Assigned'
    FROM Project pr
    JOIN Proposal p ON p.ProjectID = pr.ProjectID
    JOIN inserted i ON i.ProposalID = p.ProposalID;

    UPDATE other SET ProposalStatus = 'Rejected'
    FROM Proposal other
    JOIN Proposal accepted ON accepted.ProjectID = other.ProjectID
    JOIN inserted i ON i.ProposalID = accepted.ProposalID
    WHERE other.ProposalID <> i.ProposalID
      AND other.ProposalStatus = 'Submitted';
END
GO

CREATE OR ALTER TRIGGER dbo.trg_Assignment_AfterUpdate
ON Assignment
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF UPDATE(AssignmentStatus)
    BEGIN
        UPDATE pr
        SET ProjectStatus = CASE i.AssignmentStatus
        WHEN 'Completed' THEN 'Completed'
        WHEN 'Cancelled' THEN 'Open'
            ELSE pr.ProjectStatus
                            END
        FROM Project pr
        JOIN Proposal p ON p.ProjectID = pr.ProjectID
        JOIN inserted i ON i.ProposalID = p.ProposalID;
    END
END
GO

CREATE OR ALTER TRIGGER dbo.trg_Payment_PreventOverpayment
ON Payment
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM Assignment a
        WHERE a.AssignmentID IN (SELECT AssignmentID FROM inserted)
          AND (SELECT ISNULL(SUM(pay.Amount), 0)
            FROM Payment pay
            WHERE pay.AssignmentID = a.AssignmentID
                AND pay.PaymentStatus IN ('Pending', 'Paid')) > a.AgreedAmount
    )
    BEGIN
        ROLLBACK TRANSACTION;
        THROW 50001, 'Total payments cannot exceed the agreed amount of the assignment.', 1;
    END
END
GO
