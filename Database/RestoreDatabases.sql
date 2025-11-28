-- Restore DanpheAdmin Database
USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'DanpheAdmin')
BEGIN
    ALTER DATABASE DanpheAdmin SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE DanpheAdmin;
END
GO

-- Restore DEV_DanpheEMR_INT Database
IF EXISTS (SELECT name FROM sys.databases WHERE name = 'DEV_DanpheEMR_INT')
BEGIN
    ALTER DATABASE DEV_DanpheEMR_INT SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE DEV_DanpheEMR_INT;
END
GO

-- Restore from backup file
RESTORE DATABASE DEV_DanpheEMR_INT
FROM DISK = 'c:\Users\HS_RW\Desktop\سورس كود\hospital-management-emr-master\Database\2. EMR-Db\DanpheInternationalDB\Dev_DanpheEMR_INT1.bak'
WITH MOVE 'Dev_DanpheEMR_INT' TO 'C:\Program Files\Microsoft SQL Server\MSSQL16.MORABSQLE\MSSQL\DATA\DEV_DanpheEMR_INT.mdf',
     MOVE 'Dev_DanpheEMR_INT_log' TO 'C:\Program Files\Microsoft SQL Server\MSSQL16.MORABSQLE\MSSQL\DATA\DEV_DanpheEMR_INT_log.ldf',
     REPLACE;
GO

PRINT 'Database restored successfully!';
