@echo off
echo ========================================
echo   AI CV Formatter - Starting Servers
echo ========================================
echo.

REM Check if node_modules exists
if not exist "node_modules\" (
    echo Installing frontend dependencies...
    call npm install
)

if not exist "server\node_modules\" (
    echo Installing backend dependencies...
    cd server
    call npm install
    cd ..
)

echo.
echo Starting Backend Server (Port 5000)...
echo.
start "Backend Server" cmd /k "cd server && npm start"

timeout /t 3 /nobreak > nul

echo.
echo Starting Frontend Server (Port 3000)...
echo.
start "Frontend Server" cmd /k "npm start"

echo.
echo ========================================
echo   Servers Starting...
echo ========================================
echo.
echo Backend:  http://localhost:5000
echo Frontend: http://localhost:3000
echo.
echo Press any key to exit this window...
echo (Servers will continue running in separate windows)
pause > nul
