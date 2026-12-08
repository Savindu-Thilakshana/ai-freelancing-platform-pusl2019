-- Payments and Reviews
USE AIFreelancingDB;
GO

-- Sample Data For Payment
INSERT INTO Payment (AssignmentID ,Amount ,PaymentDate ,PaymentMethod ,PaymentStatus ,TransactionRef) VALUES
(1,1400.00,'2026-08-05','Bank Transfer','Paid','TXN-1001'),
(1,1400.00,'2026-09-26','Bank Transfer','Paid','TXN-1002'),
(2,2400.00,'2026-08-16','Credit Card','Paid','TXN-1003'),
(2,2400.00,'2026-10-29','Credit Card','Paid','TXN-1004'),
(3,1900.00,'2026-10-13','PayPal','Paid','TXN-1005'),
(4,2150.00,'2026-09-11','Bank Transfer','Paid','TXN-1006'),
(4,2150.00,'2026-12-01','Bank Transfer','Pending',NULL),
(5,2900.00,'2026-09-21','Credit Card','Paid','TXN-1007'),
(6,700.00,'2026-10-06','Debit Card','Paid','TXN-1008'),
(6,700.00,'2026-11-21', 'Debit Card','Paid','TXN-1009'),
(7,1650.00,'2026-10-11','Bank Transfer','Paid','TXN-1010'),
(8,1200.00,'2026-10-16','PayPal','Paid','TXN-1011'),
(8,1200.00,'2026-11-26','PayPal','Paid','TXN-1012'),
(9,850.00,'2026-11-11','Credit Card','Pending',NULL),
(10,550.00,'2026-11-13','Credit Card','Failed','TXN-1013'),
(10,550.00,'2026-11-14','Bank Transfer','Paid','TXN-1014');
GO

-- Sample Data For Review
INSERT INTO Review (AssignmentID, ReviewerType, Rating, Comment, ReviewDate) VALUES
(1, 'Client',5, N'The chatbot handles most questions very well.','2026-09-28'),
(1, 'Freelancer',4,N'Clear requirements but feedback was a little slow.','2026-09-29'),
(2, 'Client',5, N'Excellent accuracy and clear documentation.','2026-10-30'),
(2, 'Freelancer',5,N'Great client, prompt payments.','2026-10-31'),
(3, 'Client',4, N'Good forecasts, delivered on time.','2026-10-14'),
(3, 'Freelancer',5,N'Smooth project with good data.','2026-10-15'),
(6, 'Client',4, N'Useful tool, a few small bugs fixed quickly.','2026-11-22'),
(6, 'Freelancer',3, N'The scope changed during the project.','2026-11-23'),
(8, 'Client',5,N'Insightful analysis and a clear report.','2026-11-27'),
(8, 'Freelancer',4, N'Professional client.','2026-11-28');
GO

SELECT 'Payment' AS TableName, COUNT(*) AS RecordCount FROM Payment UNION ALL
SELECT 'Review', COUNT(*) FROM Review;
GO
