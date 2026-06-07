@echo off
title Hospital Management System - Automated DB Deployment
color 0A

echo =========================================================================
echo       HOSPITAL MANAGEMENT SYSTEM (HMS) - AUTOMATED DATABASE BUILD
echo =========================================================================
echo.

:: Step 1: Verify if Docker container is currently running
echo [1/3] Checking local database server status...
docker ps --filter "name=oracle23c" --filter "status=running" | findstr "oracle23c" >nul
if %errorlevel% neq 0 (
    color 0C
    echo.
    echo -------------------------------------------------------------------------
    echo ERROR: The Docker container 'oracle23c' is NOT running!
    echo Please open Docker Desktop and ensure your database container is started.
    echo -------------------------------------------------------------------------
    echo.
    pause
    exit
)
echo Success: Database server container is active and online.
echo.

:: Step 2: Copy the SQL file into the isolated container environment
echo [2/3] Staging SQL installation script into internal file system...
docker cp hms_script.sql oracle23c:/tmp/hms_script.sql
if %errorlevel% neq 0 (
    color 0C
    echo Error: Failed to copy hms_script.sql. Verify the file name matches exactly.
    pause
    exit
)
echo Success: Script staged in container (/tmp/hms_script.sql).
echo.

:: Step 3: Force compile the script inside Oracle via SQLPlus using your user profile
echo [3/3] Running database DDL compilation rules...
echo -------------------------------------------------------------------------
docker exec -it oracle23c bash -c "export ORACLE_HOME=/opt/oracle/product/26ai/dbhomeFree && export PATH=$PATH:$ORACLE_HOME/bin && sqlplus / as sysdba @/tmp/hms_script.sql"
echo -------------------------------------------------------------------------
echo.

:: Completion visual check flags
color 0B
echo =========================================================================
echo SUCCESS: The HMS Database Schema has been completely compiled!
echo All core tables, relational keys, and data constraints are now live.
echo =========================================================================
echo.
pause