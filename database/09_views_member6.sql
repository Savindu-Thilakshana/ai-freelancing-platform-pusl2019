USE AIFreelancingDB;
GO

-- 1. Who works on which project
CREATE OR ALTER VIEW dbo.vw_FreelancerProjectSummary
AS
SELECT  f.FreelancerID,
        f.FirstName + ' ' + f.LastName AS FreelancerName,
        pr.ProjectID,
        pr.Title  AS ProjectTitle,
        c.ClientName,
        a.AgreedAmount,
        a.AssignmentStatus,
        pr.ProjectStatus
FROM Assignment a
JOIN Proposal   p  ON p.ProposalID   = a.ProposalID
JOIN Freelancer f ON f.FreelancerID = p.FreelancerID
JOIN Project    pr ON pr.ProjectID   = p.ProjectID
JOIN Client  c  ON c.ClientID     = pr.ClientID;
GO

-- 2. One row per client with project totals
CREATE OR ALTER VIEW dbo.vw_ClientProjectSummary
AS
SELECT  c.ClientID,
        c.ClientName,
        COUNT(pr.ProjectID)                                        AS TotalProjects,
        ISNULL(SUM(pr.Budget), 0)                                  AS TotalBudget,
        SUM(CASE WHEN pr.ProjectStatus = 'Completed' THEN 1 ELSE 0 END) AS CompletedProjects,
        SUM(CASE WHEN pr.ProjectStatus = 'Open'      THEN 1 ELSE 0 END) AS OpenProjects
FROM Client c
LEFT JOIN Project pr ON pr.ClientID = c.ClientID
GROUP BY c.ClientID, c.ClientName;
GO

-- 3. Payment progress for every assignment
CREATE OR ALTER VIEW dbo.vw_ProjectPaymentSummary
AS
SELECT  a.AssignmentID,
        pr.Title   AS ProjectTitle,
        f.FirstName + ' ' + f.LastName AS FreelancerName,
        a.AgreedAmount,
        (SELECT ISNULL(SUM(pay.Amount), 0)
         FROM Payment pay
         WHERE pay.AssignmentID = a.AssignmentID AND pay.PaymentStatus = 'Paid') AS TotalPaid,
        dbo.fn_GetOutstandingAmount(a.AssignmentID) AS OutstandingAmount,
        dbo.fn_CalculatePlatformFee(a.AgreedAmount) AS PlatformFee
FROM Assignment a
JOIN Proposal p  ON p.ProposalID = a.ProposalID
JOIN Project pr ON pr.ProjectID = p.ProjectID
JOIN Freelancer f ON f.FreelancerID = p.FreelancerID;
GO

-- 4. Revenue per AI service
CREATE OR ALTER VIEW dbo.vw_ServiceRevenueReport
AS
SELECT  s.ServiceID,
        s.ServiceName,
        sc.CategoryName,
        COUNT(DISTINCT pr.ProjectID) AS TotalProjects,
        ISNULL(SUM(pay.Amount), 0) AS TotalPaid
FROM AIService s
JOIN SkillCategory sc ON sc.CategoryID = s.CategoryID
LEFT JOIN Project pr  ON pr.ServiceID = s.ServiceID
LEFT JOIN Proposal p ON p.ProjectID  = pr.ProjectID
LEFT JOIN Assignment a   ON a.ProposalID = p.ProposalID
LEFT JOIN Payment pay ON pay.AssignmentID = a.AssignmentID AND pay.PaymentStatus = 'Paid'
GROUP BY s.ServiceID, s.ServiceName, sc.CategoryName;
GO

USE AIFreelancingDB;
GO

-- 1. Who works on which project
CREATE OR ALTER VIEW dbo.vw_FreelancerProjectSummary
AS
SELECT  f.FreelancerID,
        f.FirstName + ' ' + f.LastName AS FreelancerName,
        pr.ProjectID,
        pr.Title   AS ProjectTitle,
        c.ClientName,
        a.AgreedAmount,
        a.AssignmentStatus,
        pr.ProjectStatus
FROM Assignment a
JOIN Proposal p ON p.ProposalID = a.ProposalID
JOIN Freelancer f ON f.FreelancerID = p.FreelancerID
JOIN Project pr ON pr.ProjectID = p.ProjectID
JOIN Client c ON c.ClientID = pr.ClientID;
GO

-- 2. One row per client with project totals
CREATE OR ALTER VIEW dbo.vw_ClientProjectSummary
AS
SELECT  c.ClientID,
        c.ClientName,
        COUNT(pr.ProjectID)                                        AS TotalProjects,
        ISNULL(SUM(pr.Budget), 0)                                  AS TotalBudget,
        SUM(CASE WHEN pr.ProjectStatus = 'Completed' THEN 1 ELSE 0 END) AS CompletedProjects,
        SUM(CASE WHEN pr.ProjectStatus = 'Open' THEN 1 ELSE 0 END) AS OpenProjects
FROM Client c
LEFT JOIN Project pr ON pr.ClientID = c.ClientID
GROUP BY c.ClientID, c.ClientName;
GO

-- 3. Payment progress for every assignment
CREATE OR ALTER VIEW dbo.vw_ProjectPaymentSummary
AS
SELECT  a.AssignmentID,
        pr.Title    AS ProjectTitle,
        f.FirstName + ' ' + f.LastName AS FreelancerName,
        a.AgreedAmount,
        (SELECT ISNULL(SUM(pay.Amount), 0)
         FROM Payment pay
         WHERE pay.AssignmentID = a.AssignmentID AND pay.PaymentStatus = 'Paid') AS TotalPaid,
        dbo.fn_GetOutstandingAmount(a.AssignmentID) AS OutstandingAmount,
        dbo.fn_CalculatePlatformFee(a.AgreedAmount) AS PlatformFee
FROM Assignment a
JOIN Proposal p ON p.ProposalI = a.ProposalID
JOIN Project pr ON pr.ProjectID = p.ProjectID
JOIN Freelancer f ON f.FreelancerID = p.FreelancerID;
GO

-- 4. Revenue per AI service
CREATE OR ALTER VIEW dbo.vw_ServiceRevenueReport
AS
SELECT  s.ServiceID,
        s.ServiceName,
        sc.CategoryName,
        COUNT(DISTINCT pr.ProjectID) AS TotalProjects,
        ISNULL(SUM(pay.Amount), 0) AS TotalPaid
FROM AIService s
JOIN SkillCategory sc ON sc.CategoryID = s.CategoryID
LEFT JOIN Project pr  ON pr.ServiceID = s.ServiceID
LEFT JOIN Proposal p ON p.ProjectID  = pr.ProjectID
LEFT JOIN Assignment a ON a.ProposalID = p.ProposalID
LEFT JOIN Payment  pay ON pay.AssignmentID = a.AssignmentID AND pay.PaymentStatus = 'Paid'
GROUP BY s.ServiceID, s.ServiceName, sc.CategoryName;
GO
