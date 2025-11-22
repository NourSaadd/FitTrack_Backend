#!/bin/bash

# Deployment Helper Script
# This script helps you deploy to Render and Vercel

echo "🚀 Workout Buddy Deployment Helper"
echo "=================================="
echo ""

# Check if git is initialized
if [ ! -d ".git" ]; then
    echo "⚠️  Git not initialized. Initializing..."
    git init
    echo "✅ Git initialized"
    echo ""
fi

# Check if remote exists
if ! git remote | grep -q "origin"; then
    echo "⚠️  No GitHub remote found."
    echo "Please add your GitHub remote:"
    echo "  git remote add origin <your-github-repo-url>"
    echo ""
    read -p "Press Enter to continue after adding remote..."
fi

echo "📋 Deployment Checklist:"
echo ""
echo "BACKEND (Render):"
echo "  1. Go to https://dashboard.render.com"
echo "  2. Click 'New +' → 'Web Service'"
echo "  3. Connect your GitHub repository"
echo "  4. Configure:"
echo "     - Build Command: cd backend && npm install"
echo "     - Start Command: cd backend && npm start"
echo "  5. Add Environment Variables:"
echo "     - NODE_ENV = production"
echo "     - MONGODB_URI = mongodb+srv://adminUser:Admin1234!@cluster0.dq6cqzr.mongodb.net/?appName=Cluster0"
echo "     - JWT_SECRET = (generate with: openssl rand -base64 32)"
echo "     - FRONTEND_URL = (set after Vercel deployment)"
echo ""
echo "FRONTEND (Vercel):"
echo "  1. Go to https://vercel.com/dashboard"
echo "  2. Click 'Add New' → 'Project'"
echo "  3. Import your GitHub repository"
echo "  4. Configure:"
echo "     - Framework: Vite"
echo "     - Build Command: npm run build"
echo "     - Output Directory: dist"
echo "  5. Add Environment Variable:"
echo "     - VITE_API_URL = https://your-backend.onrender.com/api"
echo ""
echo "📚 For detailed instructions, see DEPLOYMENT.md"
echo ""

# Generate JWT secret
echo "🔑 Generate JWT Secret:"
if command -v openssl &> /dev/null; then
    JWT_SECRET=$(openssl rand -base64 32)
    echo "   $JWT_SECRET"
    echo ""
    echo "   Copy this and use it as JWT_SECRET in Render"
else
    echo "   Install openssl to generate secret automatically"
    echo "   Or use: node -e \"console.log(require('crypto').randomBytes(32).toString('base64'))\""
fi

echo ""
echo "✅ Ready to deploy!"
echo ""

