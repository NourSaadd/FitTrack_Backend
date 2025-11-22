# Deployment Checklist

## Pre-Deployment

- [ ] Code is pushed to GitHub repository
- [ ] All environment variables are documented
- [ ] Backend dependencies are in `backend/package.json`
- [ ] Frontend dependencies are in `package.json`
- [ ] No hardcoded API URLs (using environment variables)
- [ ] CORS is configured for production frontend URL

## Backend Deployment (Render)

- [ ] Create Render account
- [ ] Connect GitHub repository to Render
- [ ] Create new Web Service
- [ ] Set build command: `cd backend && npm install`
- [ ] Set start command: `cd backend && npm start`
- [ ] Add environment variables:
  - [ ] `NODE_ENV` = `production`
  - [ ] `MONGODB_URI` = (your MongoDB connection string)
  - [ ] `JWT_SECRET` = (generate strong random string)
  - [ ] `FRONTEND_URL` = (set after frontend deployment)
- [ ] Deploy and wait for success
- [ ] Test health endpoint: `https://your-backend.onrender.com/api/health`
- [ ] Copy backend URL

## Frontend Deployment (Vercel)

- [ ] Create Vercel account
- [ ] Import GitHub repository
- [ ] Configure project:
  - [ ] Framework: Vite
  - [ ] Build Command: `npm run build`
  - [ ] Output Directory: `dist`
- [ ] Add environment variable:
  - [ ] `VITE_API_URL` = `https://your-backend.onrender.com/api`
- [ ] Deploy
- [ ] Copy frontend URL

## Post-Deployment

- [ ] Update backend `FRONTEND_URL` environment variable in Render
- [ ] Test frontend can connect to backend
- [ ] Test user registration
- [ ] Test user login
- [ ] Test creating workouts
- [ ] Test viewing dashboard
- [ ] Verify CORS is working (no CORS errors in browser console)

## Quick Commands

### Generate JWT Secret
```bash
openssl rand -base64 32
```

### Test Backend Health
```bash
curl https://your-backend.onrender.com/api/health
```

### Test Backend from Frontend
Open browser console and check Network tab for API calls.

