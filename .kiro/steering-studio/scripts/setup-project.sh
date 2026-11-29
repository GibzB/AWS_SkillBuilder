#!/bin/bash
# Setup script for Kiro Steering Studio in a new project

echo "📦 Setting up Kiro Steering Studio..."

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is required but not installed. Please install Node.js 20.x or later."
    exit 1
fi

# Create steering directory if it doesn't exist
mkdir -p .kiro/steering

# Copy example .env if it doesn't exist
if [ ! -f .env ]; then
    cp .env.example .env
    echo "✅ Created .env file. Please configure your AWS credentials."
fi

# Install dependencies if package.json exists
if [ -f package.json ]; then
    echo "📦 Installing dependencies..."
    npm install 2>&1 | tail -5
fi

echo "✅ Kiro Steering Studio setup complete!"
echo ""
echo "To start the development server, run:"
echo "  cd .kiro/steering-studio && npm run dev"
echo ""
echo "Then open http://localhost:3000 in your browser."
