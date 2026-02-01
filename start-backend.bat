@echo off
echo Starting JobReady.ai Backend Server...
echo.

REM Check if node_modules exists
if not exist "node_modules\" (
    echo Installing dependencies...
    call npm install
    echo.
)

REM Check if .env file exists
if not exist ".env" (
    echo WARNING: .env file not found!
    echo Creating .env from .env.example...
    if exist ".env.example" (
        copy .env.example .env
    ) else (
        echo Creating default .env file...
        (
            echo PORT=5000
            echo NODE_ENV=development
            echo OPENAI_API_KEY=your_openai_api_key_here
            echo RAZORPAY_KEY_ID=your_razorpay_key_id
            echo RAZORPAY_KEY_SECRET=your_razorpay_key_secret
            echo JWT_SECRET=your_jwt_secret_here
        ) > .env
    )
    echo.
)

REM Create uploads directory if it doesn't exist
if not exist "server\uploads\" (
    echo Creating uploads directory...
    mkdir server\uploads
    echo. > server\uploads\.gitkeep
    echo.
)

echo Starting server on http://localhost:5000
echo Press Ctrl+C to stop the server
echo.

cd server
node server.js
