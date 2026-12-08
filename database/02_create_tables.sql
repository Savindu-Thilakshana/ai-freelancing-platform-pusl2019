

USE AIFreelancingDB;
GO


CREATE TABLE SkillCategory (
    CategoryID    INT IDENTITY(1,1) NOT NULL,
    CategoryName  NVARCHAR(100)     NOT NULL,
    Description   NVARCHAR(500)     NULL,
    CONSTRAINT PK_SkillCategory PRIMARY KEY (CategoryID),
    CONSTRAINT UQ_SkillCategory_Name UNIQUE (CategoryName)
);
GO


CREATE TABLE AISkill (
    SkillID     INT IDENTITY(1,1) NOT NULL,
    SkillName   NVARCHAR(100)     NOT NULL,
    CategoryID  INT               NOT NULL,
    Description NVARCHAR(500)     NULL,
    CONSTRAINT PK_AISkill PRIMARY KEY (SkillID),
    CONSTRAINT UQ_AISkill_Name UNIQUE (SkillName),
    CONSTRAINT FK_AISkill_Category FOREIGN KEY (CategoryID)
        REFERENCES SkillCategory (CategoryID)
);
GO


CREATE TABLE AIService (
    ServiceID   INT IDENTITY(1,1) NOT NULL,
    ServiceName NVARCHAR(150)     NOT NULL,
    CategoryID  INT               NOT NULL,
    Description NVARCHAR(500)     NULL,
    BaseRate    DECIMAL(10,2)     NOT NULL,
    CONSTRAINT PK_AIService PRIMARY KEY (ServiceID),
    CONSTRAINT UQ_AIService_Name UNIQUE (ServiceName),
    CONSTRAINT FK_AIService_Category FOREIGN KEY (CategoryID)
        REFERENCES SkillCategory (CategoryID),
    CONSTRAINT CK_AIService_BaseRate CHECK (BaseRate >= 0)
);
GO


CREATE TABLE Freelancer (
    FreelancerID    INT IDENTITY(1,1) NOT NULL,
    FirstName       NVARCHAR(50)      NOT NULL,
    LastName        NVARCHAR(50)      NOT NULL,
    Email           NVARCHAR(150)     NOT NULL,
    Phone           NVARCHAR(20)      NULL,
    Country         NVARCHAR(60)      NOT NULL,
    Bio             NVARCHAR(1000)    NULL,
    HourlyRate      DECIMAL(8,2)      NOT NULL,
    ExperienceYears INT               NOT NULL CONSTRAINT DF_Freelancer_Exp DEFAULT 0,
    AccountStatus   NVARCHAR(20)      NOT NULL CONSTRAINT DF_Freelancer_Status DEFAULT 'Active',
    RegisteredDate  DATE              NOT NULL CONSTRAINT DF_Freelancer_Reg DEFAULT (CAST(GETDATE() AS DATE)),
    CONSTRAINT PK_Freelancer PRIMARY KEY (FreelancerID),
    CONSTRAINT UQ_Freelancer_Email UNIQUE (Email),
    CONSTRAINT CK_Freelancer_Rate CHECK (HourlyRate > 0),
    CONSTRAINT CK_Freelancer_Exp CHECK (ExperienceYears BETWEEN 0 AND 50),
    CONSTRAINT CK_Freelancer_Status CHECK (AccountStatus IN ('Active','Suspended','Closed')),
    CONSTRAINT CK_Freelancer_Email CHECK (Email LIKE '%_@_%._%')
);
GO


CREATE TABLE Client (
    ClientID      INT IDENTITY(1,1) NOT NULL,
    ClientName    NVARCHAR(120)     NOT NULL,
    ContactPerson NVARCHAR(100)     NOT NULL,
    ClientType    NVARCHAR(20)      NOT NULL,
    Email         NVARCHAR(150)     NOT NULL,
    Phone         NVARCHAR(20)      NULL,
    Country       NVARCHAR(60)      NOT NULL,
    AccountStatus NVARCHAR(20)      NOT NULL CONSTRAINT DF_Client_Status DEFAULT 'Active',
    RegisteredDate DATE             NOT NULL CONSTRAINT DF_Client_Reg DEFAULT (CAST(GETDATE() AS DATE)),
    CONSTRAINT PK_Client PRIMARY KEY (ClientID),
    CONSTRAINT UQ_Client_Email UNIQUE (Email),
    CONSTRAINT CK_Client_Type CHECK (ClientType IN ('Individual','Organization')),
    CONSTRAINT CK_Client_Status CHECK (AccountStatus IN ('Active','Suspended','Closed')),
    CONSTRAINT CK_Client_Email CHECK (Email LIKE '%_@_%._%')
);
GO


CREATE TABLE FreelancerSkill (
    FreelancerID     INT          NOT NULL,
    SkillID          INT          NOT NULL,
    ProficiencyLevel NVARCHAR(20) NOT NULL,
    YearsExperience  INT          NOT NULL CONSTRAINT DF_FSkill_Years DEFAULT 0,
    CONSTRAINT PK_FreelancerSkill PRIMARY KEY (FreelancerID, SkillID),
    CONSTRAINT FK_FSkill_Freelancer FOREIGN KEY (FreelancerID)
        REFERENCES Freelancer (FreelancerID) ON DELETE CASCADE,
    CONSTRAINT FK_FSkill_Skill FOREIGN KEY (SkillID)
        REFERENCES AISkill (SkillID),
    CONSTRAINT CK_FSkill_Level CHECK (ProficiencyLevel IN ('Beginner','Intermediate','Advanced','Expert')),
    CONSTRAINT CK_FSkill_Years CHECK (YearsExperience BETWEEN 0 AND 50)
);
GO


CREATE TABLE FreelancerService (
    FreelancerID INT           NOT NULL,
    ServiceID    INT           NOT NULL,
    ServiceRate  DECIMAL(10,2) NOT NULL,
    DeliveryDays INT           NOT NULL,
    CONSTRAINT PK_FreelancerService PRIMARY KEY (FreelancerID, ServiceID),
    CONSTRAINT FK_FService_Freelancer FOREIGN KEY (FreelancerID)
        REFERENCES Freelancer (FreelancerID) ON DELETE CASCADE,
    CONSTRAINT FK_FService_Service FOREIGN KEY (ServiceID)
        REFERENCES AIService (ServiceID),
    CONSTRAINT CK_FService_Rate CHECK (ServiceRate > 0),
    CONSTRAINT CK_FService_Days CHECK (DeliveryDays > 0)
);
GO


CREATE TABLE Project (
    ProjectID     INT IDENTITY(1,1) NOT NULL,
    ClientID      INT               NOT NULL,
    ServiceID     INT               NULL,
    Title         NVARCHAR(150)     NOT NULL,
    Description   NVARCHAR(2000)    NULL,
    Budget        DECIMAL(12,2)     NOT NULL,
    Deadline      DATE              NOT NULL,
    PostedDate    DATE              NOT NULL CONSTRAINT DF_Project_Posted DEFAULT (CAST(GETDATE() AS DATE)),
    ProjectStatus NVARCHAR(20)      NOT NULL CONSTRAINT DF_Project_Status DEFAULT 'Open',
    CONSTRAINT PK_Project PRIMARY KEY (ProjectID),
    CONSTRAINT FK_Project_Client FOREIGN KEY (ClientID)
        REFERENCES Client (ClientID),
    CONSTRAINT FK_Project_Service FOREIGN KEY (ServiceID)
        REFERENCES AIService (ServiceID),
    CONSTRAINT CK_Project_Budget CHECK (Budget > 0),
    CONSTRAINT CK_Project_Deadline CHECK (Deadline >= PostedDate),
    CONSTRAINT CK_Project_Status CHECK (ProjectStatus IN ('Open','Assigned','In Progress','Completed','Cancelled'))
);
GO


CREATE TABLE ProjectRequirement (
    RequirementID      INT IDENTITY(1,1) NOT NULL,
    ProjectID          INT               NOT NULL,
    SkillID            INT               NOT NULL,
    MinExperienceYears INT               NOT NULL CONSTRAINT DF_Req_Exp DEFAULT 0,
    IsMandatory        BIT               NOT NULL CONSTRAINT DF_Req_Mand DEFAULT 1,
    Notes              NVARCHAR(300)     NULL,
    CONSTRAINT PK_ProjectRequirement PRIMARY KEY (RequirementID),
    CONSTRAINT UQ_Req_ProjectSkill UNIQUE (ProjectID, SkillID),
    CONSTRAINT FK_Req_Project FOREIGN KEY (ProjectID)
        REFERENCES Project (ProjectID) ON DELETE CASCADE,
    CONSTRAINT FK_Req_Skill FOREIGN KEY (SkillID)
        REFERENCES AISkill (SkillID),
    CONSTRAINT CK_Req_Exp CHECK (MinExperienceYears BETWEEN 0 AND 50)
);
GO


CREATE TABLE Proposal (
    ProposalID     INT IDENTITY(1,1) NOT NULL,
    ProjectID      INT               NOT NULL,
    FreelancerID   INT               NOT NULL,
    ProposedAmount DECIMAL(12,2)     NOT NULL,
    EstimatedDays  INT               NOT NULL,
    CoverLetter    NVARCHAR(2000)    NULL,
    SubmittedDate  DATETIME          NOT NULL CONSTRAINT DF_Proposal_Date DEFAULT GETDATE(),
    ProposalStatus NVARCHAR(20)      NOT NULL CONSTRAINT DF_Proposal_Status DEFAULT 'Submitted',
    CONSTRAINT PK_Proposal PRIMARY KEY (ProposalID),
    CONSTRAINT UQ_Proposal_ProjectFreelancer UNIQUE (ProjectID, FreelancerID),
    CONSTRAINT FK_Proposal_Project FOREIGN KEY (ProjectID)
        REFERENCES Project (ProjectID),
    CONSTRAINT FK_Proposal_Freelancer FOREIGN KEY (FreelancerID)
        REFERENCES Freelancer (FreelancerID),
    CONSTRAINT CK_Proposal_Amount CHECK (ProposedAmount > 0),
    CONSTRAINT CK_Proposal_Days CHECK (EstimatedDays > 0),
    CONSTRAINT CK_Proposal_Status CHECK (ProposalStatus IN ('Submitted','Accepted','Rejected','Withdrawn'))
);
GO


CREATE TABLE Assignment (
    AssignmentID     INT IDENTITY(1,1) NOT NULL,
    ProposalID       INT               NOT NULL,
    StartDate        DATE              NOT NULL,
    EndDate          DATE              NULL,
    AgreedAmount     DECIMAL(12,2)     NOT NULL,
    AssignmentStatus NVARCHAR(20)      NOT NULL CONSTRAINT DF_Assign_Status DEFAULT 'Active',
    CONSTRAINT PK_Assignment PRIMARY KEY (AssignmentID),
    CONSTRAINT UQ_Assignment_Proposal UNIQUE (ProposalID),
    CONSTRAINT FK_Assignment_Proposal FOREIGN KEY (ProposalID)
        REFERENCES Proposal (ProposalID),
    CONSTRAINT CK_Assignment_Amount CHECK (AgreedAmount > 0),
    CONSTRAINT CK_Assignment_Dates CHECK (EndDate IS NULL OR EndDate >= StartDate),
    CONSTRAINT CK_Assignment_Status CHECK (AssignmentStatus IN ('Active','Completed','Cancelled'))
);
GO


CREATE TABLE Payment (
    PaymentID      INT IDENTITY(1,1) NOT NULL,
    AssignmentID   INT               NOT NULL,
    Amount         DECIMAL(12,2)     NOT NULL,
    PaymentDate    DATE              NOT NULL CONSTRAINT DF_Payment_Date DEFAULT (CAST(GETDATE() AS DATE)),
    PaymentMethod  NVARCHAR(30)      NOT NULL,
    PaymentStatus  NVARCHAR(20)      NOT NULL CONSTRAINT DF_Payment_Status DEFAULT 'Pending',
    TransactionRef NVARCHAR(60)      NULL,
    CONSTRAINT PK_Payment PRIMARY KEY (PaymentID),
    CONSTRAINT FK_Payment_Assignment FOREIGN KEY (AssignmentID)
        REFERENCES Assignment (AssignmentID),
    CONSTRAINT CK_Payment_Amount CHECK (Amount > 0),
    CONSTRAINT CK_Payment_Method CHECK (PaymentMethod IN ('Bank Transfer','Credit Card','Debit Card','PayPal')),
    CONSTRAINT CK_Payment_Status CHECK (PaymentStatus IN ('Pending','Paid','Failed','Refunded'))
);
GO



CREATE UNIQUE INDEX UX_Payment_TransactionRef
    ON Payment (TransactionRef)
    WHERE TransactionRef IS NOT NULL;
GO


CREATE TABLE Review (
    ReviewID     INT IDENTITY(1,1) NOT NULL,
    AssignmentID INT               NOT NULL,
    ReviewerType NVARCHAR(20)      NOT NULL,
    Rating       INT               NOT NULL,
    Comment      NVARCHAR(1000)    NULL,
    ReviewDate   DATE              NOT NULL CONSTRAINT DF_Review_Date DEFAULT (CAST(GETDATE() AS DATE)),
    CONSTRAINT PK_Review PRIMARY KEY (ReviewID),
    CONSTRAINT UQ_Review_AssignmentReviewer UNIQUE (AssignmentID, ReviewerType),
    CONSTRAINT FK_Review_Assignment FOREIGN KEY (AssignmentID)
        REFERENCES Assignment (AssignmentID),
    CONSTRAINT CK_Review_Type CHECK (ReviewerType IN ('Client','Freelancer')),
    CONSTRAINT CK_Review_Rating CHECK (Rating BETWEEN 1 AND 5)
);
GO


SELECT TABLE_NAME FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE' ORDER BY TABLE_NAME;
GO
