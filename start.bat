@echo off
echo Checking for Node.js...
where node >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo Node.js is not installed or not in PATH.
    echo.
    echo Please install Node.js from: https://nodejs.org/
    echo After installation, restart this script.
    echo.
    pause
    exit /b 1
)

echo Node.js found!
echo.
echo Installing dependencies...
call npm install

if %errorlevel% neq 0 (
    echo.
    echo Error installing dependencies.
    pause
    exit /b 1
)

echo.
echo Starting development server...
echo The presentation will open in your browser automatically.
echo Press Ctrl+C to stop the server.
echo.
call npm run dev

pause


