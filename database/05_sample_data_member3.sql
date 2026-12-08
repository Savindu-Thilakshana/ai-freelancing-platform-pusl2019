
USE AIFreelancingDB;


GO

INSERT INTO Client (ClientName, ContactPerson, ClientType, Email, Phone, Country, AccountStatus, RegisteredDate) VALUES


(N'TechNova Solutions',    N'Ayesh Gunawardena',  'Organization', N'contact@technova.example.com',   N'+94112220001', N'Sri Lanka', 'Active', '2026-01-05'),
(N'MediCare Analytics',    N'Sarah Lewis',        'Organization', N'hello@medicare-an.example.com',  N'+44207220002', N'UK',        'Active', '2026-01-20'),
(N'RetailPulse Ltd',       N'Kamal Rajapaksa',    'Organization', N'info@retailpulse.example.com',   N'+94112220003', N'Sri Lanka', 'Active', '2026-02-11'),
(N'Lanka Logistics',       N'Dinesh Wijesinghe',  'Organization', N'ops@lankalogistics.example.com', N'+94112220004', N'Sri Lanka', 'Active', '2026-02-25'),
(N'Brightside Education',  N'Hannah Brooks',      'Organization', N'team@brightside.example.com',    N'+61290220005', N'Australia', 'Active', '2026-03-09'),
(N'John Peterson',         N'John Peterson',      'Individual',   N'john.peterson@example.com',      N'+14155220006', N'USA',       'Active', '2026-03-30'),
(N'GreenLeaf Agritech',    N'Ravi Menon',         'Organization', N'projects@greenleaf.example.com', N'+91800220007', N'India',     'Active', '2026-04-14'),
(N'FinSecure Bank',        N'Anna Mueller',       'Organization', N'digital@finsecure.example.com',  N'+49301220008', N'Germany',   'Active', '2026-05-02'),
(N'Sofia Rossi',           N'Sofia Rossi',        'Individual',   N'sofia.rossi@example.com',        N'+39060220009', N'Italy',     'Active', '2026-05-19'),
(N'UrbanMove Transport',   N'Chamara Dissanayake','Organization', N'it@urbanmove.example.com',       N'+94112220010', N'Sri Lanka', 'Active', '2026-06-03');

GO

INSERT INTO Project (ClientID, ServiceID, Title, Description, Budget, Deadline, PostedDate, ProjectStatus) 
VALUES
(1,  5,    N'Customer Support Chatbot',        N'Chatbot to answer common support questions',        3000.00, '2026-09-30', '2026-08-01', 'Completed'),
(2,  7,    N'Lung X-ray Segmentation Model',   N'Segment lung regions in chest X-ray images',        5000.00, '2026-10-31', '2026-08-10', 'Completed'),
(3,  11,   N'Quarterly Sales Forecasting',     N'Forecast next quarter sales for 40 stores',         2000.00, '2026-10-15', '2026-09-01', 'Completed'),
(4,  6,    N'Parcel Damage Detection',         N'Detect damaged parcels from conveyor camera images',4500.00, '2026-12-20', '2026-09-05', 'In Progress'),
(5,  9,    N'Fine-tune LLM for Tutoring',      N'Adapt a language model to answer student questions',6000.00, '2027-01-15', '2026-09-15', 'In Progress'),
(6,  4,    N'Product Review Sentiment Tool',   N'Classify customer reviews as positive or negative', 1500.00, '2026-11-30', '2026-10-01', 'Completed'),
(7,  1,    N'Crop Yield Prediction Model',     N'Predict crop yield from weather and soil data',     3500.00, '2027-01-31', '2026-10-05', 'Assigned'),
(8,  2,    N'Credit Card Churn Analysis',      N'Find customers likely to close their card',         2500.00, '2026-12-31', '2026-10-12', 'Completed'),
(9,  8,    N'Marketing Copy Generator',        N'Generate social media captions for a small shop',   1800.00, '2027-01-10', '2026-11-01', 'Assigned'),
(10, 10,   N'Fleet Performance Dashboard',     N'Dashboard showing bus delays and fuel use',         1200.00, '2026-12-15', '2026-11-05', 'Assigned'),
(1,  3,    N'Deep Learning Defect Classifier', N'Classify manufacturing defects from photos',        5500.00, '2027-02-28', '2026-11-10', 'Open'),
(3,  NULL, N'Customer Segmentation Study',     N'Group customers by buying behaviour',               1600.00, '2027-01-20', '2026-11-15', 'Open');

GO

INSERT INTO ProjectRequirement (ProjectID, SkillID, MinExperienceYears, IsMandatory, Notes)

 VALUES

(1, 6, 2, 1, N'Chatbot experience required'), (1, 5, 1, 0, N'Text classification helpful'),
(2, 8, 3, 1, N'Medical image experience preferred'), (2, 4, 3, 1, N'PyTorch required'),
(3, 12, 2, 1, N'Time series experience'), (3, 11, 1, 0, N'Dashboard skills a bonus'),
(4, 7, 3, 1, N'Real-time detection'), (4, 3, 2, 0, NULL),
(5, 10, 3, 1, N'Fine-tuning experience'), (5, 9, 2, 1, NULL),
(6, 5, 1, 1, NULL),
(7, 1, 2, 1, NULL), (7, 2, 1, 0, N'Feature engineering helpful'),
(8, 2, 2, 1, NULL), (8, 1, 1, 0, NULL),
(9, 9, 2, 1, NULL),
(10, 11, 1, 1, N'Power BI preferred'),
(11, 3, 3, 1, NULL), (11, 4, 3, 0, NULL),
(12, 2, 1, 1, NULL), (12, 1, 1, 0, NULL);

GO

SELECT 'Client' AS TableName, COUNT(*) AS RecordCount FROM Client UNION ALL


SELECT 'Project', COUNT(*) FROM Project UNION ALL

SELECT 'ProjectRequirement', COUNT(*) FROM ProjectRequirement;

GO
