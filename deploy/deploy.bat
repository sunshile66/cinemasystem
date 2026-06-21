@echo off
REM ============================================================================
REM CineVault - Build and Deploy Script (Windows)
REM ============================================================================
REM Usage: deploy.bat [mode]
REM   mode: build   - Build both backend and frontend
REM         start   - Start services (after build)
REM         all     - Build and start (default)
REM ============================================================================

setlocal enabledelayedexpansion

set PROJECT_ROOT=%~dp0..
set MODE=%1
if "%MODE%"=="" set MODE=all

set BACKEND_DIR=%PROJECT_ROOT%\server
set CLIENT_DIR=%PROJECT_ROOT%\client
set LOG_DIR=%PROJECT_ROOT%\logs
set PID_DIR=%PROJECT_ROOT%\run

if not exist "%LOG_DIR%" mkdir "%LOG_DIR%"
if not exist "%PID_DIR%" mkdir "%PID_DIR%"

echo =========================================
echo   CineVault - Windows Deploy Script
echo   Mode: %MODE%
echo =========================================

REM ========================================================================
REM 1. Build backend
REM ========================================================================
if "%MODE%"=="build" goto :BUILD
if "%MODE%"=="all" goto :BUILD
if "%MODE%"=="start" goto :KILL_OLD
goto :USAGE

:BUILD
echo.
echo [BUILD] Building backend (Maven)...
cd /d "%BACKEND_DIR%"
call mvn -f pom.xml package -DskipTests
if %ERRORLEVEL% NEQ 0 (
    echo [FAIL] Backend build failed!
    exit /b 1
)
echo [OK] Backend built successfully

echo.
echo [BUILD] Building frontend (pnpm)...
cd /d "%CLIENT_DIR%"
call pnpm install
if %ERRORLEVEL% NEQ 0 (
    echo [FAIL] pnpm install failed!
    exit /b 1
)
call pnpm run build
if %ERRORLEVEL% NEQ 0 (
    echo [FAIL] Frontend build failed!
    exit /b 1
)
echo [OK] Frontend built successfully

if "%MODE%"=="build" goto :DONE

REM ========================================================================
REM 2. Kill old Java process
REM ========================================================================
:KILL_OLD
echo.
echo [KILL] Stopping old Java processes...
for /f "tokens=2" %%p in ('tasklist /fi "IMAGENAME eq javaw.exe" /fo list ^| findstr "PID:"') do (
    set JAVA_PID=%%p
    taskkill /PID !JAVA_PID! /F >nul 2>&1
    echo   Killed old javaw.exe (PID: !JAVA_PID!)
)
for /f "tokens=2" %%p in ('tasklist /fi "IMAGENAME eq java.exe" /fo list ^| findstr "PID:"') do (
    set JAVA_PID=%%p
    taskkill /PID !JAVA_PID! /F >nul 2>&1
    echo   Killed old java.exe (PID: !JAVA_PID!)
)

REM ========================================================================
REM 3. Start new JAR
REM ========================================================================
echo.
echo [START] Starting SpringBoot backend...

REM Find the JAR file
set JAR_FILE=
for /f "delims=" %%f in ('dir /b /o-d "%BACKEND_DIR%\movie-server-service\target\movie-server-service-*.jar" 2^>nul') do (
    set JAR_FILE=%BACKEND_DIR%\movie-server-service\target\%%f
    goto :JAR_FOUND
)
:JAR_FOUND

if "%JAR_FILE%"=="" (
    echo [FAIL] Backend JAR not found! Build first.
    exit /b 1
)

echo   JAR: %JAR_FILE%
echo   Log: %LOG_DIR%\backend.log

start /b "" javaw -jar ^
    -Dspring.profiles.active=prod ^
    "%JAR_FILE%" ^
    >> "%LOG_DIR%\backend.log" 2>&1

echo [OK] Backend started (check %LOG_DIR%\backend.log)

REM ========================================================================
REM 4. Start frontend dev server or copy to Nginx
REM ========================================================================
echo.
echo [START] Frontend...

REM Check if Nginx is installed
where nginx >nul 2>&1
if %ERRORLEVEL% EQU 0 (
    echo   Nginx detected. Copy dist/ files to nginx html path...
    REM Adjust the path below to match your Nginx installation
    set NGINX_HTML=C:\nginx\html
    if exist "%NGINX_HTML%" (
        xcopy /E /Y "%CLIENT_DIR%\dist\*" "%NGINX_HTML%\" >nul
        echo [OK] Frontend files copied to %NGINX_HTML%
        nginx -s reload 2>nul || start nginx
    ) else (
        echo [WARN] Nginx html path not found: %NGINX_HTML%
        echo        Starting Vite preview server instead...
        start "CineVault Frontend" cmd /c "cd /d %CLIENT_DIR% && pnpm run preview"
    )
) else (
    echo   Nginx not found. Starting Vite preview server...
    start "CineVault Frontend" cmd /c "cd /d %CLIENT_DIR% && pnpm run preview"
)

goto :DONE

:USAGE
echo Usage: deploy.bat [mode]
echo   build  - Build backend and frontend only
echo   start  - Start services (backend + frontend)
echo   all    - Build and start (default)
goto :DONE

:DONE
echo.
echo =========================================
echo   CineVault - Deploy complete!
echo =========================================
echo   Backend:  http://localhost:8080
echo   Frontend: http://localhost (Nginx) or http://localhost:4173 (Vite preview)
echo   Logs:     %LOG_DIR%\backend.log
echo.

endlocal
