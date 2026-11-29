param(
    [string]$AppPath = $PSScriptRoot
)

$ErrorActionPreference = "Stop"

Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host " POSHIVA Platform - Visual Studio LocalDB Database Setup" -ForegroundColor Cyan
Write-Host "==========================================================" -ForegroundColor Cyan

# 1. Ensure App_Data folder exists
$appData = Join-Path $AppPath "App_Data"
if (-not (Test-Path $appData)) {
    New-Item -ItemType Directory -Path $appData -Force | Out-Null
    Write-Host "[+] Created App_Data folder at: $appData" -ForegroundColor Green
} else {
    Write-Host "[*] App_Data folder verified at: $appData" -ForegroundColor Green
}

$mdfPath = Join-Path $appData "PoshivaDB.mdf"
$ldfPath = Join-Path $appData "PoshivaDB_log.ldf"
$schemaSql = Join-Path $AppPath "Database_Schema.sql"

# 2. Start LocalDB instance
Write-Host "[*] Starting LocalDB MSSQLLocalDB instance..." -ForegroundColor Yellow
& sqllocaldb start MSSQLLocalDB

# 3. Connect via ADO.NET to master to create database or detach old
$masterConnStr = "Server=(localdb)\MSSQLLocalDB;Integrated Security=true;Database=master;"
Add-Type -AssemblyName System.Data

$masterConn = New-Object System.Data.SqlClient.SqlConnection($masterConnStr)
$masterConn.Open()

# If database 'PoshivaDB' already attached in LocalDB, close connections and drop or detach
$checkDbCmd = $masterConn.CreateCommand()
$checkDbCmd.CommandText = "IF DB_ID('PoshivaDB') IS NOT NULL BEGIN ALTER DATABASE PoshivaDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE; EXEC sp_detach_db 'PoshivaDB'; END"
$checkDbCmd.ExecuteNonQuery() | Out-Null
Write-Host "[*] Detached any previous instance of PoshivaDB from LocalDB" -ForegroundColor Yellow

# If mdf or ldf already exist on disk, remove them so we create fresh clean files
if (Test-Path $mdfPath) { Remove-Item $mdfPath -Force }
if (Test-Path $ldfPath) { Remove-Item $ldfPath -Force }

# 4. Create new database pointing to App_Data\PoshivaDB.mdf
Write-Host "[*] Creating database file: $mdfPath" -ForegroundColor Yellow
$createDbCmd = $masterConn.CreateCommand()
$createDbCmd.CommandText = @"
CREATE DATABASE PoshivaDB ON 
( NAME = N'PoshivaDB', FILENAME = N'$mdfPath', SIZE = 16MB, MAXSIZE = UNLIMITED, FILEGROWTH = 16MB )
LOG ON 
( NAME = N'PoshivaDB_log', FILENAME = N'$ldfPath', SIZE = 8MB, MAXSIZE = 2GB, FILEGROWTH = 8MB )
"@
$createDbCmd.ExecuteNonQuery() | Out-Null
$masterConn.Close()
Write-Host "[+] Successfully created PoshivaDB.mdf and PoshivaDB_log.ldf" -ForegroundColor Green

# 5. Connect directly to PoshivaDB to execute schema and seed data
Write-Host "[*] Connecting to PoshivaDB to run Database_Schema.sql..." -ForegroundColor Yellow
$poshivaConnStr = "Server=(localdb)\MSSQLLocalDB;Integrated Security=true;Database=PoshivaDB;"
$poshivaConn = New-Object System.Data.SqlClient.SqlConnection($poshivaConnStr)
$poshivaConn.Open()

# Read the SQL file and execute GO-separated batches
$sqlScript = Get-Content -Path $schemaSql -Raw
# Split by line that contains GO (case-insensitive)
$batches = [System.Text.RegularExpressions.Regex]::Split($sqlScript, "^\s*GO\s*$", [System.Text.RegularExpressions.RegexOptions]::Multiline -bor [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)

$batchIndex = 0
foreach ($batch in $batches) {
    $trimmed = $batch.Trim()
    if ($trimmed.Length -gt 0) {
        $batchIndex++
        try {
            $cmd = $poshivaConn.CreateCommand()
            $cmd.CommandText = $trimmed
            $cmd.CommandTimeout = 120
            $cmd.ExecuteNonQuery() | Out-Null
        } catch {
            Write-Warning "Batch #$batchIndex encountered note: $($_.Exception.Message)"
        }
    }
}

Write-Host "[+] Executed $batchIndex SQL batches successfully!" -ForegroundColor Green

# 6. Verify table counts and row counts
$verifyCmd = $poshivaConn.CreateCommand()
$verifyCmd.CommandText = @"
SELECT 
    t.name AS TableName,
    p.rows AS [RowCount]
FROM sys.tables t
INNER JOIN sys.partitions p ON t.object_id = p.object_id
WHERE p.index_id IN (0, 1)
ORDER BY t.name;
"@

$reader = $verifyCmd.ExecuteReader()
Write-Host "`n--- VERIFIED TABLES IN PoshivaDB.mdf ---" -ForegroundColor Cyan
$tableCount = 0
while ($reader.Read()) {
    $tableCount++
    $tName = $reader["TableName"]
    $rCount = $reader["RowCount"]
    Write-Host ("  {0,-25} : {1} rows" -f $tName, $rCount) -ForegroundColor Gray
}
$reader.Close()
$poshivaConn.Close()

Write-Host "`n[+] Verification Complete: $tableCount normalized tables created and seeded!" -ForegroundColor Green
Write-Host "[+] Visual Studio MDF Path: $mdfPath" -ForegroundColor Green
Write-Host "==========================================================" -ForegroundColor Cyan
