# Setup Danphe EMR Database
Write-Host "Setting up Danphe EMR Database..." -ForegroundColor Green

# Get SQL Server credentials
$username = Read-Host "Enter SQL Server username (e.g., sa)"
$password = Read-Host "Enter SQL Server password" -AsSecureString
$passwordPlain = [Runtime.InteropServices.Marshal]::PtrToStringAuto([Runtime.InteropServices.Marshal]::SecureStringToBSTR($password))

$serverInstance = "DESKTOP-37NAE76\MORABSQLE"

# Test connection
Write-Host "`nTesting SQL Server connection..." -ForegroundColor Yellow
$testQuery = "SELECT @@VERSION"
$testCmd = "sqlcmd -S `"$serverInstance`" -U `"$username`" -P `"$passwordPlain`" -Q `"$testQuery`""
try {
    Invoke-Expression $testCmd
    Write-Host "Connection successful!" -ForegroundColor Green
} catch {
    Write-Host "Connection failed. Please check your credentials." -ForegroundColor Red
    exit
}

# Create DanpheAdmin Database
Write-Host "`nCreating DanpheAdmin Database..." -ForegroundColor Yellow
$adminDbScript = "c:\Users\HS_RW\Desktop\سورس كود\hospital-management-emr-master\Database\1. Admin-Db\1. DanpheAdmin_CompleteDB.sql"
sqlcmd -S "$serverInstance" -U "$username" -P "$passwordPlain" -i "$adminDbScript"

# Restore DEV_DanpheEMR_INT Database
Write-Host "`nRestoring DEV_DanpheEMR_INT Database..." -ForegroundColor Yellow
$backupFile = "c:\Users\HS_RW\Desktop\سورس كود\hospital-management-emr-master\Database\2. EMR-Db\DanpheInternationalDB\Dev_DanpheEMR_INT1.bak"

$restoreQuery = @"
USE master;
GO
IF EXISTS (SELECT name FROM sys.databases WHERE name = 'DEV_DanpheEMR_INT')
BEGIN
    ALTER DATABASE DEV_DanpheEMR_INT SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE DEV_DanpheEMR_INT;
END
GO
RESTORE DATABASE DEV_DanpheEMR_INT
FROM DISK = '$backupFile'
WITH REPLACE, RECOVERY;
GO
"@

$restoreQuery | sqlcmd -S "$serverInstance" -U "$username" -P "$passwordPlain"

Write-Host "`nDatabase setup completed!" -ForegroundColor Green
Write-Host "You can now run the application." -ForegroundColor Green
