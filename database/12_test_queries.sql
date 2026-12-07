
USE AIFreelancingDB;
GO


SELECT 'SkillCategory' AS TableName, COUNT(*) AS RecordCount FROM SkillCategory UNION ALL
SELECT 'AISkill', COUNT(*) FROM AISkill UNION ALL
SELECT 'AIService', COUNT(*) FROM AIService UNION ALL
SELECT 'Freelancer', COUNT(*) FROM Freelancer UNION ALL
SELECT 'Client', COUNT(*) FROM Client UNION ALL
SELECT 'FreelancerSkill', COUNT(*) FROM FreelancerSkill UNION ALL
SELECT 'FreelancerService', COUNT(*) FROM FreelancerService UNION ALL
SELECT 'Project', COUNT(*) FROM Project UNION ALL
SELECT 'ProjectRequirement', COUNT(*) FROM ProjectRequirement UNION ALL
SELECT 'Proposal', COUNT(*) FROM Proposal UNION ALL
SELECT 'Assignment', COUNT(*) FROM Assignment UNION ALL
SELECT 'Payment', COUNT(*) FROM Payment UNION ALL
SELECT 'Review', COUNT(*) FROM Review;
GO


SELECT dbo.fn_CalculatePlatformFee(1000) AS FeeOn1000;
SELECT FreelancerID, FirstName, dbo.fn_GetFreelancerRating(FreelancerID) AS AvgRating FROM Freelancer;
SELECT AssignmentID, AgreedAmount, dbo.fn_GetOutstandingAmount(AssignmentID) AS Outstanding FROM Assignment;
GO


SELECT * FROM dbo.vw_FreelancerProjectSummary;
SELECT * FROM dbo.vw_ClientProjectSummary;
SELECT * FROM dbo.vw_ProjectPaymentSummary;
SELECT * FROM dbo.vw_ServiceRevenueReport ORDER BY TotalPaid DESC;
GO


EXEC dbo.sp_GetFreelancersBySkill @SkillID = 5, @MinYears = 2;
EXEC dbo.sp_PaymentRevenueReport @FromDate = '2026-01-01', @ToDate = '2026-12-31';
GO


BEGIN TRAN;
DECLARE @NewID INT;
EXEC dbo.sp_RegisterProject @ClientID = 1, @ServiceID = 5, @Title = N'Test project',
     @Description = N'Demo only', @Budget = 1000, @Deadline = '2027-03-01', @NewProjectID = @NewID OUTPUT;
SELECT @NewID AS NewProjectID;
ROLLBACK;
GO


BEGIN TRY
    EXEC dbo.sp_AddReview @AssignmentID = 4, @ReviewerType = 'Client', @Rating = 5, @Comment = N'Too early';
END TRY
BEGIN CATCH
    SELECT ERROR_MESSAGE() AS ExpectedError;
END CATCH
GO



BEGIN TRAN;
INSERT INTO Assignment (ProposalID, StartDate, AgreedAmount) VALUES (19, '2026-12-05', 5400);
SELECT ProjectID, ProjectStatus FROM Project WHERE ProjectID = 11;
SELECT ProposalID, ProposalStatus FROM Proposal WHERE ProjectID = 11;
ROLLBACK;
GO


BEGIN TRAN;
UPDATE Assignment SET AssignmentStatus = 'Completed' WHERE AssignmentID = 4;
SELECT ProjectID, ProjectStatus FROM Project WHERE ProjectID = 4;
ROLLBACK;
GO


BEGIN TRY
    INSERT INTO Payment (AssignmentID, Amount, PaymentMethod, PaymentStatus)
    VALUES (1, 100, 'PayPal', 'Paid');
END TRY
BEGIN CATCH
    SELECT ERROR_MESSAGE() AS ExpectedError;
END CATCH
GO
