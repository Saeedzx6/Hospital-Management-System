-- =========================================================================
-- PROJECT: HOSPITAL MANAGEMENT SYSTEM (HMS) DATABASE IMPLEMENTATION
-- COURSE: DATABASE MANAGEMENT SYSTEMS 
-- ACADEMIC YEAR: 2025-2026 
-- Team Members: Hussein Hodroj, Mohammed Said Ramadan, Seedra Al yamani 
-- =========================================================================

--- DESCRIPTION ---
This project implements a comprehensive relational database system for a 
Hospital Management System (HMS). It covers the complete structural schema 
including core healthcare entities, staff specialized subclasses, financial 
billing ledgers, medical inventory tracking, and full referential integrity.

The deployment has been fully automated using a Windows Batch script linked 
directly with an isolated Docker container engine running Oracle Database 23ai Free.


--- PACKAGE CONTENTS ---
1. README.txt       - This deployment configuration guide.
2. hms_script.sql   - The complete standalone SQL script containing all 
                      CREATE TABLE DDL declarations, relational constraints, 
                      and a minimum of 6 production mock rows for every table.
3. run_project.bat  - The 1-click automated execution script.


--- DEPLOYMENT PREREQUISITES ---
Before executing the automated build, the host machine must have:
1. Docker Desktop installed and active in the background.
2. The specialized Oracle 23ai database container created once on the local engine.


--- SETUP INSTRUCTIONS (FOR THE REVIEWER) ---

STEP 1: INITIALIZE THE ORACLE CONTAINER (Run once)
Open your local Windows Command Prompt (cmd) or PowerShell and execute the 
following command to download and stand up the backend engine:

docker run -d --name oracle23c -p 1521:1521 -e ORACLE_PASSWORD=MeuProject2026# container-registry.oracle.com/database/free:23.4.0.0

*Note: Please wait roughly 1-2 minutes after execution for the Oracle kernel 
to fully build its background system tables and launch its TNS listener.*


STEP 2: CREATE THE LOCAL SYSTEM DEVELOPER WORKSPACE
The automated deployment pipeline communicates through an isolated developer user 
account. Run the following command in your terminal to route inside the active 
container and create the authorized profile variables:

docker exec -it oracle23c sqlplus "/ as sysdba"

Once the terminal drops you into the active "SQL>" prompt, copy, paste, and 
execute the following block lines one by one:

CREATE USER C##HUSSEIN IDENTIFIED BY MeuProject2026;
GRANT CONNECT, RESOURCE, DBA TO C##HUSSEIN;
EXIT;


STEP 3: RUN THE AUTOMATED PIPELINE
1. Ensure both 'run_project.bat' and 'hms_script.sql' are living in the exact 
   same directory folder on your device.
2. Double-click 'run_project.bat'.

The script will automatically detect the running database service, copy the structural 
code past the virtualization environment layer, securely compile all 19 schemas, 
and output a terminal confirmation reading: "Commit complete. SUCCESS: The HMS 
Database Schema has been completely compiled!"

