-- Stored Procedures In The Web Application
USE AIFreelancingDB;
GO

-- 1. Post New Project (Active Client)
CREATE OR ALTER PROCEDURE dbo.sp_RegisterProject
@ClientID     INT,
@ServiceID    INT = NULL,
@Title        NVARCHAR(150),
@Description  NVARCHAR(2000) = NULL,
@Budget       DECIMAL(12,2),
@Deadline     DATE,
@NewProjectID INT OUTPUT
AS
BEGIN
SET NOCOUNT ON;

IF NOT EXISTS (SELECT 1 FROM Client WHERE ClientID = @ClientID AND AccountStatus = 'Active')
BEGIN
THROW 50010, 'Client not found or not active.', 1;
END

INSERT INTO Project (ClientID, ServiceID, Title, Description, Budget, Deadline)
VALUES (@ClientID, @ServiceID, @Title, @Description, @Budget, @Deadline);

SET @NewProjectID = SCOPE_IDENTITY();
END
GO

-- 2. Find Active Freelancers With Skill (With Min Years)
CREATE OR ALTER PROCEDURE dbo.sp_GetFreelancersBySkill
@SkillID  INT,
@MinYears INT = 0
AS
BEGIN
SET NOCOUNT ON;

SELECT  f.FreelancerID,
f.FirstName + ' ' + f.LastName AS FreelancerName,
f.Country,
f.HourlyRate,
fs.ProficiencyLevel,
fs.YearsExperience,
dbo.fn_GetFreelancerRating(f.FreelancerID) AS AvgClientRating
FROM Freelancer f
JOIN FreelancerSkill fs ON fs.FreelancerID = f.FreelancerID
WHERE fs.SkillID = @SkillID
AND fs.YearsExperience >= @MinYears
AND f.AccountStatus = 'Active'
ORDER BY fs.YearsExperience DESC, f.HourlyRate;
END
GO

-- 3. Accept Proposal (Creates Assignment)
CREATE OR ALTER PROCEDURE dbo.sp_AcceptProposal
@ProposalID INT
AS
BEGIN
SET NOCOUNT ON;
DECLARE @Amount DECIMAL(12,2), @ProjectID INT, @PStatus NVARCHAR(20), @ProjStatus NVARCHAR(20);

SELECT @Amount = ProposedAmount, @ProjectID = ProjectID, @PStatus = ProposalStatus
FROM Proposal WHERE ProposalID = @ProposalID;

IF @PStatus IS NULL
BEGIN
THROW 50020, 'Proposal not found.', 1;
END
IF @PStatus <> 'Submitted'
BEGIN
THROW 50021, 'Only submitted proposals can be accepted.', 1;
END

SELECT @ProjStatus = ProjectStatus FROM Project WHERE ProjectID = @ProjectID;
IF @ProjStatus <> 'Open'
BEGIN
THROW 50022, 'The project is not open.', 1;
END

INSERT INTO Assignment (ProposalID, StartDate, AgreedAmount)
VALUES (@ProposalID, CAST(GETDATE() AS DATE), @Amount);

SELECT SCOPE_IDENTITY() AS NewAssignmentID;
END
GO

-- 4. Record Payment
CREATE OR ALTER PROCEDURE dbo.sp_RecordPayment
@AssignmentID   INT,
@Amount         DECIMAL(12,2),
@PaymentMethod  NVARCHAR(30),
@TransactionRef NVARCHAR(60) = NULL
AS
BEGIN
SET NOCOUNT ON;

IF NOT EXISTS (SELECT 1 FROM Assignment WHERE AssignmentID = @AssignmentID)
BEGIN
THROW 50040, 'Assignment not found.', 1;
END

INSERT INTO Payment (AssignmentID, Amount, PaymentMethod, PaymentStatus, TransactionRef)
VALUES (@AssignmentID, @Amount, @PaymentMethod, 'Paid', @TransactionRef);

SELECT SCOPE_IDENTITY() AS NewPaymentID,
dbo.fn_GetOutstandingAmount(@AssignmentID) AS OutstandingAmount;
END
GO

-- 5. Add Review
CREATE OR ALTER PROCEDURE dbo.sp_AddReview
@AssignmentID INT,
@ReviewerType NVARCHAR(20),
@Rating       INT,
@Comment      NVARCHAR(1000) = NULL
AS
BEGIN
SET NOCOUNT ON;

IF NOT EXISTS (SELECT 1 FROM Assignment WHERE AssignmentID = @AssignmentID AND AssignmentStatus = 'Completed')
BEGIN
THROW 50030, 'Reviews are allowed only for completed assignments.', 1;
END

INSERT INTO Review (AssignmentID, ReviewerType, Rating, Comment)
VALUES (@AssignmentID, @ReviewerType, @Rating, @Comment);

SELECT SCOPE_IDENTITY() AS NewReviewID;
END
GO

-- 6. Monthly Revenue Report (Between 2 Dates)
CREATE OR ALTER PROCEDURE dbo.sp_PaymentRevenueReport
@FromDate DATE,
@ToDate   DATE
AS
BEGIN
SET NOCOUNT ON;

SELECT  YEAR(PaymentDate)  AS PayYear,
MONTH(PaymentDate) AS PayMonth,
COUNT(*)           AS PaymentCount,
SUM(Amount)        AS TotalPaid,
SUM(dbo.fn_CalculatePlatformFee(Amount)) AS PlatformFee
FROM Payment
WHERE PaymentStatus = 'Paid'
AND PaymentDate BETWEEN @FromDate AND @ToDate
GROUP BY YEAR(PaymentDate), MONTH(PaymentDate)
ORDER BY PayYear, PayMonth;
END
GO