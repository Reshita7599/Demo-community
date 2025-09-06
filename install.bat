@echo off
echo 🚀 Installing Seismocore for Node.js 10.9.3...

REM Check if Node.js is installed
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Node.js is not installed. Please install Node.js first.
    pause
    exit /b 1
)

echo ✅ Node.js found. Installing dependencies...

REM Clean up any existing installations
if exist node_modules rmdir /s /q node_modules
if exist client\node_modules rmdir /s /q client\node_modules

echo 📦 Installing backend dependencies...
npm install --legacy-peer-deps
if %errorlevel% neq 0 (
    echo ❌ Failed to install backend dependencies
    pause
    exit /b 1
)

echo 📦 Installing frontend dependencies...
cd client
npm install --legacy-peer-deps
if %errorlevel% neq 0 (
    echo ❌ Failed to install frontend dependencies
    pause
    exit /b 1
)
cd ..

REM Create environment files if they don't exist
if not exist .env (
    echo 📝 Creating .env file...
    copy env.example .env
    echo ⚠️  Please update .env with your MongoDB URI and JWT secret
)

if not exist client\.env (
    echo 📝 Creating client\.env file...
    copy client\env.example client\.env
)

echo ✅ Installation complete!
echo.
echo Next steps:
echo 1. Update .env with your MongoDB URI and JWT secret
echo 2. Update client\.env with your API URL
echo 3. Run 'npm run dev' to start the backend
echo 4. Run 'npm run client' to start the frontend
echo.
echo 🌐 Frontend will be available at: http://localhost:3000
echo 🔧 Backend API will be available at: http://localhost:5000
pause
