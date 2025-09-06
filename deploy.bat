@echo off
echo 🚀 Starting Seismocore deployment...

REM Check if Node.js is installed
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Node.js is not installed. Please install Node.js first.
    pause
    exit /b 1
)

REM Check if npm is installed
npm --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ npm is not installed. Please install npm first.
    pause
    exit /b 1
)

echo 📦 Installing backend dependencies...
npm install
if %errorlevel% neq 0 (
    echo ❌ Failed to install backend dependencies
    pause
    exit /b 1
)

echo 📦 Installing frontend dependencies...
cd client
npm install
if %errorlevel% neq 0 (
    echo ❌ Failed to install frontend dependencies
    pause
    exit /b 1
)
cd ..

echo 🏗️ Building frontend for production...
cd client
npm run build
if %errorlevel% neq 0 (
    echo ❌ Failed to build frontend
    pause
    exit /b 1
)
cd ..

REM Copy environment example files if they don't exist
if not exist .env (
    echo 📝 Creating .env file from example...
    copy env.example .env
    echo ⚠️  Please update .env with your actual configuration before running the application.
)

if not exist client\.env (
    echo 📝 Creating client\.env file from example...
    copy client\env.example client\.env
)

echo ✅ Deployment setup complete!
echo.
echo Next steps:
echo 1. Update .env with your MongoDB URI and JWT secret
echo 2. Update client\.env with your API URL
echo 3. Run 'npm run dev' to start the development server
echo 4. Run 'npm start' to start the production server
echo.
echo 🌐 Frontend will be available at: http://localhost:3000
echo 🔧 Backend API will be available at: http://localhost:5000
pause
