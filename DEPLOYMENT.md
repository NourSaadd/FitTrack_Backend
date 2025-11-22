# Deployment Guide

This guide will help you deploy the Workout Buddy application to Render (backend) and Vercel (frontend).

## Prerequisites

- GitHub account
- Render account (free tier available)
- Vercel account (free tier available)
- MongoDB Atlas account (already configured)

## Part 1: Deploy Backend to Render

### Step 1: Push Code to GitHub

1. Initialize git repository (if not already done):
   ```bash
   git init
   git add .
   git commit -m "Initial commit"
   ```

2. Create a new repository on GitHub and push:
   ```bash
   git remote add origin <your-github-repo-url>
   git branch -M main
   git push -u origin main
   ```

### Step 2: Deploy to Render

1. Go to [Render Dashboard](https://dashboard.render.com/)
2. Click **"New +"** → **"Web Service"**
3. Connect your GitHub repository
4. Configure the service:
   - **Name**: `workout-buddy-backend`
   - **Environment**: `Node`
   - **Build Command**: `cd backend && npm install`
   - **Start Command**: `cd backend && npm start`
   - **Root Directory**: Leave empty (or set to root)

5. Add Environment Variables:
   - `NODE_ENV` = `production`
   - `PORT` = `10000` (Render sets this automatically, but good to have)
   - `MONGODB_URI` = `mongodb+srv://adminUser:Admin1234!@cluster0.dq6cqzr.mongodb.net/?appName=Cluster0`
   - `JWT_SECRET` = (Generate a strong random string, e.g., use `openssl rand -base64 32`)
   - `FRONTEND_URL` = (Will set after deploying frontend, e.g., `https://your-app.vercel.app`)

6. Click **"Create Web Service"**
7. Wait for deployment to complete
8. Copy your backend URL (e.g., `https://workout-buddy-backend.onrender.com`)

### Step 3: Update Backend CORS (After Frontend Deployment)

Once you have your Vercel frontend URL, update the `FRONTEND_URL` environment variable in Render to allow CORS.

## Part 2: Deploy Frontend to Vercel

### Step 1: Prepare Environment Variables

1. Create a `.env.production` file (optional, or set in Vercel):
   ```
   VITE_API_URL=https://your-backend-url.onrender.com/api
   ```

### Step 2: Deploy to Vercel

#### Option A: Using Vercel CLI

1. Install Vercel CLI:
   ```bash
   npm i -g vercel
   ```

2. Login:
   ```bash
   vercel login
   ```

3. Deploy:
   ```bash
   vercel
   ```

4. Follow the prompts:
   - Set up and deploy? **Yes**
   - Which scope? (Select your account)
   - Link to existing project? **No**
   - Project name? `workout-buddy-ui`
   - Directory? `./`
   - Override settings? **No**

5. Set environment variable:
   ```bash
   vercel env add VITE_API_URL
   # Enter: https://your-backend-url.onrender.com/api
   ```

6. Redeploy with production environment:
   ```bash
   vercel --prod
   ```

#### Option B: Using Vercel Dashboard

1. Go to [Vercel Dashboard](https://vercel.com/dashboard)
2. Click **"Add New..."** → **"Project"**
3. Import your GitHub repository
4. Configure project:
   - **Framework Preset**: Vite
   - **Root Directory**: `./`
   - **Build Command**: `npm run build`
   - **Output Directory**: `dist`
   - **Install Command**: `npm install`

5. Add Environment Variable:
   - **Key**: `VITE_API_URL`
   - **Value**: `https://your-backend-url.onrender.com/api`
   - **Environment**: Production, Preview, Development

6. Click **"Deploy"**

### Step 3: Update Backend CORS

1. Go back to Render dashboard
2. Update environment variable:
   - `FRONTEND_URL` = `https://your-app.vercel.app`
3. Render will automatically redeploy

## Part 3: Verify Deployment

### Backend Health Check

Visit: `https://your-backend-url.onrender.com/api/health`

Should return:
```json
{
  "success": true,
  "message": "Server is running"
}
```

### Frontend

Visit your Vercel URL and test:
- User registration
- User login
- Creating workouts
- Viewing dashboard

## Troubleshooting

### Backend Issues

1. **Build fails**: Check that `backend/package.json` exists and has correct dependencies
2. **Database connection fails**: Verify `MONGODB_URI` is set correctly
3. **CORS errors**: Ensure `FRONTEND_URL` matches your Vercel URL exactly

### Frontend Issues

1. **API calls fail**: Check `VITE_API_URL` environment variable
2. **Build fails**: Ensure all dependencies are in `package.json`
3. **404 errors**: Check `vercel.json` rewrite rules

## Environment Variables Summary

### Backend (Render)
- `NODE_ENV` = `production`
- `PORT` = `10000`
- `MONGODB_URI` = Your MongoDB connection string
- `JWT_SECRET` = Strong random string
- `FRONTEND_URL` = Your Vercel frontend URL

### Frontend (Vercel)
- `VITE_API_URL` = `https://your-backend-url.onrender.com/api`

## Notes

- Render free tier services spin down after 15 minutes of inactivity (first request may be slow)
- Vercel provides automatic HTTPS
- Both services support automatic deployments from GitHub
- Update environment variables as needed in respective dashboards

