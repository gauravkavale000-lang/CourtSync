@echo off
setlocal
title CourtSync Pro

echo.
echo ==========================================
echo             CourtSync Pro
echo ==========================================
echo.

where java >nul 2>nul
if errorlevel 1 (
  echo Java was not found. Install Java 21 and add it to PATH.
  pause
  exit /b 1
)

where mvn >nul 2>nul
if errorlevel 1 (
  echo Maven was not found. Install Apache Maven and add it to PATH.
  pause
  exit /b 1
)

set /p DB_USER=MySQL username [root]:
if "%DB_USER%"=="" set DB_USER=root

set /p DB_PASSWORD=MySQL password:
set /p DB_HOST=MySQL host [localhost]:
if "%DB_HOST%"=="" set DB_HOST=localhost

set /p DB_PORT=MySQL port [3306]:
if "%DB_PORT%"=="" set DB_PORT=3306

set "COURTSYNC_DB_USERNAME=%DB_USER%"
set "COURTSYNC_DB_PASSWORD=%DB_PASSWORD%"
set "COURTSYNC_DB_URL=jdbc:mysql://%DB_HOST%:%DB_PORT%/courtsync?createDatabaseIfNotExist=true&useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=Asia/Kolkata"

echo.
echo Starting CourtSync...
echo Open: http://localhost:8080/
echo.

call mvn spring-boot:run

endlocal
