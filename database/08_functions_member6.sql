
   File   : 08_functions_member6.sql          Owner: Member 6
   Purpose: Three user-defined functions (scalar).
   Run    : AFTER 07.
   ===================================================================== */
USE AIFreelancingDB;
GO

-- 1. Platform fee = 10 percent of an amount
CREATE OR ALTER FUNCTION dbo.fn_CalculatePlatformFee (@Amount DECIMAL(12,2))
RETURNS DECIMAL(12,2)
AS
BEGIN
    RETURN ROUND(@Amount * 0.10, 2);
END
GO

-- 2. Average rating a freelancer received from clients (0 if no reviews)
CREATE OR ALTER FUNCTION dbo.fn_GetFreelancerRating (@FreelancerID INT)
RETURNS DECIMAL(3,2)
AS
BEGIN
    DECLARE @Avg DECIMAL(3,2);

    SELECT @Avg = AVG(CAST(r.Rating AS DECIMAL(5,2)))
    FROM Review r
    JOIN Assignment a ON a.AssignmentID = r.AssignmentID
    JOIN Proposal   p ON p.ProposalID   = a.ProposalID
    WHERE p.FreelancerID = @FreelancerID
      AND r.ReviewerType = 'Client';

    RETURN ISNULL(@Avg, 0);
END
GO

-- 3. Amount still unpaid on an assignment (agreed amount minus paid payments)
CREATE OR ALTER FUNCTION dbo.fn_GetOutstandingAmount (@AssignmentID INT)
RETURNS DECIMAL(12,2)
AS
BEGIN
    DECLARE @Agreed DECIMAL(12,2), @Paid DECIMAL(12,2);

    SELECT @Agreed = AgreedAmount FROM Assignment WHERE AssignmentID = @AssignmentID;

    SELECT @Paid = ISNULL(SUM(Amount), 0)
    FROM Payment
    WHERE AssignmentID = @AssignmentID AND PaymentStatus = 'Paid';

    RETURN ISNULL(@Agreed, 0) - @Paid;
END
GO
