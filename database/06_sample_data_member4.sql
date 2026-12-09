USE AIFreelancingDB;
GO

INSERT INTO Proposal (ProjectID, FreelancerID, ProposedAmount, EstimatedDays, CoverLetter, SubmittedDate, ProposalStatus) VALUES
(1,  2,  2800.00, 20, N'I have built three support chatbots.',            '2026-08-02T10:15:00', 'Accepted'),
(1,  7,  3100.00, 18, N'Experienced in chatbot design.',                  '2026-08-03T09:00:00', 'Rejected'),
(2,  3,  4800.00, 40, N'Medical imaging is my main area.',                '2026-08-11T14:20:00', 'Accepted'),
(2,  10, 5200.00, 45, N'I can deliver a high accuracy model.',            '2026-08-12T16:45:00', 'Rejected'),
(3,  4,  1900.00, 14, N'I forecast sales for retail clients.',            '2026-09-02T11:00:00', 'Accepted'),
(3,  1,  2100.00, 12, N'Strong time series background.',                  '2026-09-02T15:30:00', 'Rejected'),
(4,  9,  4300.00, 35, N'Detection models are my specialty.',              '2026-09-06T10:10:00', 'Accepted'),
(4,  3,  4600.00, 30, N'I can use a pre-trained detector.',               '2026-09-07T13:40:00', 'Rejected'),
(5,  6,  5800.00, 60, N'I have fine-tuned several LLMs.',                 '2026-09-16T09:25:00', 'Accepted'),
(5,  5,  5900.00, 55, N'Education domain experience.',                    '2026-09-17T12:05:00', 'Rejected'),
(6,  5,  1400.00, 10, N'Sentiment analysis is quick for me.',             '2026-10-02T10:50:00', 'Accepted'),
(6,  2,  1500.00, 12, N'I can deliver a clean text classifier.',          '2026-10-03T08:30:00', 'Rejected'),
(7,  1,  3300.00, 40, N'I will use gradient boosting with weather data.', '2026-10-06T15:15:00', 'Accepted'),
(8,  4,  2400.00, 25, N'I will analyse churn drivers and report them.',   '2026-10-13T11:35:00', 'Accepted'),
(9,  6,  1700.00, 15, N'I can build a prompt based generator.',           '2026-11-02T10:00:00', 'Accepted'),
(9,  7,  1800.00, 14, N'Prompt engineering consultant.',                  '2026-11-03T14:10:00', 'Rejected'),
(10, 8,  1100.00,  7, N'I build Power BI dashboards.',                    '2026-11-06T09:45:00', 'Accepted'),
(10, 4,  1150.00,  8, N'I can deliver in one week.',                      '2026-11-06T16:20:00', 'Withdrawn'),
(11, 3,  5400.00, 50, N'I train defect classifiers regularly.',           '2026-11-11T10:30:00', 'Submitted'),
(11, 9,  5300.00, 48, N'I have manufacturing image experience.',          '2026-11-12T13:50:00', 'Submitted'),
(12, 1,  1500.00, 15, N'I will use clustering methods.',                  '2026-11-16T09:15:00', 'Submitted'),
(12, 4,  1550.00, 14, N'I will segment and visualise the groups.',        '2026-11-17T11:40:00', 'Submitted');
GO

INSERT INTO Assignment (ProposalID, StartDate, EndDate, AgreedAmount, AssignmentStatus) VALUES
(1,  '2026-08-05', '2026-09-25', 2800.00, 'Completed'),
(3,  '2026-08-15', '2026-10-28', 4800.00, 'Completed'),
(5,  '2026-09-05', '2026-10-12', 1900.00, 'Completed'),
(7,  '2026-09-10', NULL,         4300.00, 'Active'),
(9,  '2026-09-20', NULL,         5800.00, 'Active'),
(11, '2026-10-05', '2026-11-20', 1400.00, 'Completed'),
(13, '2026-10-10', NULL,         3300.00, 'Active'),
(14, '2026-10-15', '2026-11-25', 2400.00, 'Completed'),
(15, '2026-11-10', NULL,         1700.00, 'Active'),
(17, '2026-11-12', NULL,         1100.00, 'Active');
GO

SELECT 'Proposal' AS TableName, COUNT(*) AS RecordCount FROM Proposal UNION ALL
SELECT 'Assignment', COUNT(*) FROM Assignment;
GO
