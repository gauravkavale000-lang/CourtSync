@echo off
setlocal
title CourtSync - Database Setup

echo.
echo ==========================================
echo        CourtSync Pro - Database Setup
echo ==========================================
echo.
echo This script prepares the courtsync database on this laptop.
echo MySQL 8.x must be installed and its "mysql" command must be in PATH.
echo.

set /p DB_USER=MySQL username [root]:
if "%DB_USER%"=="" set DB_USER=root

set /p DB_HOST=MySQL host [localhost]:
if "%DB_HOST%"=="" set DB_HOST=localhost

set /p DB_PORT=MySQL port [3306]:
if "%DB_PORT%"=="" set DB_PORT=3306

echo.
echo Enter the MySQL password when MySQL asks for it.
echo.

mysql -h %DB_HOST% -P %DB_PORT% -u %DB_USER% -p < database\courtsync.sql
if errorlevel 1 (
  echo.
  echo Database setup failed.
  echo Check MySQL is running and the username/password are correct.
  pause
  exit /b 1
)

echo.
echo Database setup completed.
echo Hibernate will create/update the remaining CourtSync tables when the application starts.
pause
endlocal
