
USE master;
GO
IF NOT EXISTS (SELECT 1 FROM sys.server_principals WHERE name = 'freelance_user')
    CREATE LOGIN freelance_user WITH PASSWORD = 'Freelance@123', CHECK_POLICY = OFF;
GO
USE AIFreelancingDB;
GO
IF NOT EXISTS (SELECT 1 FROM sys.database_principals WHERE name = 'freelance_user')
    CREATE USER freelance_user FOR LOGIN freelance_user;
GO
ALTER ROLE db_owner ADD MEMBER freelance_user;
GO
