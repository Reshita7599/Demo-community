#!/bin/bash

# Seismocore Deployment Script

echo "🚀 Starting Seismocore deployment..."

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install Node.js first."
    exit 1
fi

# Check if npm is installed
if ! command -v npm &> /dev/null; then
    echo "❌ npm is not installed. Please install npm first."
    exit 1
fi

# Install backend dependencies
echo "📦 Installing backend dependencies..."
npm install

# Install frontend dependencies
echo "📦 Installing frontend dependencies..."
cd client
npm install
cd ..

# Build frontend for production
echo "🏗️ Building frontend for production..."
cd client
npm run build
cd ..

# Copy environment example files if they don't exist
if [ ! -f .env ]; then
    echo "📝 Creating .env file from example..."
    cp env.example .env
    echo "⚠️  Please update .env with your actual configuration before running the application."
fi

if [ ! -f client/.env ]; then
    echo "📝 Creating client/.env file from example..."
    cp client/env.example client/.env
fi

echo "✅ Deployment setup complete!"
echo ""
echo "Next steps:"
echo "1. Update .env with your MongoDB URI and JWT secret"
echo "2. Update client/.env with your API URL"
echo "3. Run 'npm run dev' to start the development server"
echo "4. Run 'npm start' to start the production server"
echo ""
echo "🌐 Frontend will be available at: http://localhost:3000"
echo "🔧 Backend API will be available at: http://localhost:5000"
