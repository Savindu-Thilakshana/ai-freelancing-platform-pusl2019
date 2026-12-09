
USE AIFreelancingDB;
GO

INSERT INTO SkillCategory (CategoryName, Description) VALUES
(N'Machine Learning',N'Models that learn patterns from data'),
(N'Deep Learning',N'Neural network based learning'),
(N'Natural Language Processing', N'Understanding and generating human language'),
(N'Computer Vision',N'Understanding images and video'),
(N'Generative AI',N'Models that generate text, images and other content'),
(N'Data Analytics',N'Analysing data for business decisions'),
(N'MLOps',N'Deploying and monitoring ML models'),
(N'Reinforcement Learning',N'Agents that learn by trial and reward'),
(N'AI Ethics and Governance',N'Responsible and fair use of AI'),
(N'Speech and Audio AI',N'Speech recognition and audio processing');
GO

INSERT INTO AISkill (SkillName, CategoryID, Description) VALUES
(N'Scikit-learn Modelling',1, N'Classical ML models using scikit-learn'),
(N'Feature Engineering', 1, N'Creating useful input features'),
(N'TensorFlow',2, N'Building neural networks with TensorFlow'),
(N'PyTorch',2, N'Building neural networks with PyTorch'),
(N'Text Classification',3, N'Sorting text into categories'),
(N'Chatbot Development',3, N'Conversational assistants'),
(N'Object Detection',4, N'Finding objects in images'),
(N'Image Segmentation',4, N'Labelling each pixel of an image'),
(N'LLM Prompt Engineering',5, N'Designing prompts for large language models'),
(N'Fine-tuning LLMs',5, N'Adapting language models to a domain'),
(N'Power BI Dashboards',6, N'Interactive business dashboards'),
(N'Time Series Forecasting',6, N'Predicting values over time');
GO

INSERT INTO AIService (ServiceName, CategoryID, Description, BaseRate) VALUES
(N'Predictive Model Development',1, N'Build a prediction model for business data', 500.00),
(N'Customer Churn Analysis',1, N'Find customers likely to leave', 400.00),
(N'Deep Learning Model Training', 2, N'Train and tune a neural network', 800.00),
(N'Sentiment Analysis System', 3, N'Detect positive or negative opinions in text', 450.00),
(N'AI Chatbot Development',3, N'Design and build a chatbot', 700.00),
(N'Object Detection Solution',4, N'Detect objects in images or video', 900.00),
(N'Medical Image Segmentation',4, N'Segment regions in medical scans', 1000.00),
(N'Generative AI Content Tool', 5, N'Tool that generates marketing or learning content', 850.00),
(N'LLM Fine-tuning', 5, N'Fine-tune a language model on client data', 1200.00),
(N'Business Intelligence Dashboard',6, N'Dashboard for KPIs and trends', 350.00),
(N'Sales Forecasting',6, N'Forecast future sales from history', 450.00);
GO

INSERT INTO Freelancer (FirstName, LastName, Email, Phone, Country, Bio, HourlyRate, ExperienceYears, AccountStatus, RegisteredDate) VALUES
(N'Nimali', N'Perera',N'nimali.perera@example.com',N'+94771110001', N'Sri Lanka', N'ML engineer focused on prediction models', 35.00, 5, 'Active', '2026-01-10'),
(N'Kasun',N'Fernando',N'kasun.fernando@example.com',N'+94771110002', N'Sri Lanka', N'NLP developer building chatbots',28.00, 3, 'Active', '2026-01-18'),
(N'Aisha', N'Khan',N'aisha.khan@example.com', N'+92300110003', N'Pakistan',N'Deep learning and computer vision expert',45.00, 7, 'Active', '2026-02-02'),
(N'Rohan',N'Silva', N'rohan.silva@example.com',N'+94771110004', N'Sri Lanka', N'Data analyst and forecasting specialist',30.00, 4, 'Active', '2026-02-14'),
(N'Priya',N'Nair',N'priya.nair@example.com',N'+91900110005', N'India', N'NLP and LLM fine-tuning engineer',40.00, 6, 'Active', '2026-03-01'),
(N'Daniel',N'Smith',N'daniel.smith@example.com',N'+44700110006', N'UK', N'Senior generative AI researcher',60.00, 9, 'Active', '2026-03-12'),
(N'Maria',N'Garcia',N'maria.garcia@example.com', N'+34600110007', N'Spain',N'Chatbot and prompt engineering consultant',50.00, 8, 'Active', '2026-04-05'),
(N'Tharindu',N'Jayasuriya', N'tharindu.j@example.com', N'+94771110008', N'Sri Lanka',N'Junior analyst building dashboards',22.00, 2, 'Active', '2026-04-20'),
(N'Omar',N'Hassan', N'omar.hassan@example.com', N'+20100110009', N'Egypt',N'Computer vision engineer', 38.00, 5, 'Active', '2026-05-08'),
(N'Emily',N'Chen',N'emily.chen@example.com',N'+65800110010', N'Singapore',N'Deep learning engineer', 55.00, 7, 'Suspended', '2026-05-22');
GO

INSERT INTO FreelancerSkill (FreelancerID, SkillID, ProficiencyLevel, YearsExperience) VALUES
(1, 1,'Advanced', 4), (1, 2,  'Advanced', 4), (1, 12,'Intermediate', 2),
(2, 5,'Intermediate', 2), (2, 6,'Intermediate', 2),
(3, 3,'Expert',  6), (3, 4,  'Expert',5), (3, 7,  'Advanced', 4),
(4, 11,'Advanced',3), (4, 12, 'Advanced',3), (4, 2,'Intermediate', 2),
(5, 5,'Advanced',   5), (5, 10, 'Advanced',3), (5, 9,  'Intermediate', 2),
(6, 4,'Expert',  8), (6, 8,  'Advanced',  5), (6, 10, 'Expert',5),
(7, 9,'Advanced', 4), (7, 6,  'Advanced', 5),
(8, 1,'Beginner',  1), (8, 11, 'Intermediate', 1),
(9, 7,'Advanced', 4), (9, 8,  'Intermediate', 3),
(10, 3, 'Advanced', 5), (10, 4, 'Advanced', 5);
GO

INSERT INTO FreelancerService (FreelancerID, ServiceID, ServiceRate, DeliveryDays) VALUES
(1, 1,  550.00, 14), (1, 2,  420.00, 10),
(2, 4,  400.00, 12), (2, 5,  650.00, 20),
(3, 3,  900.00, 25), (3, 6,  950.00, 28),
(4, 10, 380.00, 8), (4, 11, 470.00, 10),
(5, 5,  720.00, 21), (5, 9, 1250.00, 30),
(6, 9, 1300.00,30), (6, 8,  880.00, 22),
(7, 8,  860.00,20), (7, 5,  690.00, 18),
(8, 10, 300.00,7),
(9, 6,  920.00, 26), (9, 7, 1050.00, 30),
(10, 3, 820.00, 24);
GO

SELECT 'SkillCategory' AS TableName, COUNT(*) AS RecordCount FROM SkillCategory UNION ALL
SELECT 'AISkill', COUNT(*) FROM AISkill UNION ALL
SELECT 'AIService', COUNT(*) FROM AIService UNION ALL
SELECT 'Freelancer', COUNT(*) FROM Freelancer UNION ALL
SELECT 'FreelancerSkill', COUNT(*) FROM FreelancerSkill UNION ALL
SELECT 'FreelancerService', COUNT(*) FROM FreelancerService;
GO



