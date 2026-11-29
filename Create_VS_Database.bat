@echo off
title POSHIVA - Visual Studio Database Initializer
color 0A
echo ===================================================================
echo   POSHIVA PLATFORM - Visual Studio Database Generator (.mdf)
echo ===================================================================
echo.
echo [1/3] Checking Microsoft SQL Server LocalDB...
where sqllocaldb >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] sqllocaldb.exe was not found in PATH.
    echo Please make sure SQL Server LocalDB or Visual Studio is installed.
    pause
    exit /b 1
)

echo [2/3] Starting MSSQLLocalDB service instance...
sqllocaldb start MSSQLLocalDB

echo.
echo [3/3] Creating PoshivaDB.mdf and executing Database_Schema.sql...
powershell -ExecutionPolicy Bypass -File "%~dp0setup_vs_database.ps1" -AppPath "%~dp0."

echo.
echo ===================================================================
echo   Database setup completed!
echo   Location: %~dp0App_Data\PoshivaDB.mdf
echo ===================================================================
pause
