# Quick Deployment Guide

## 🚀 Fast Track Deployment

### Step 1: Push to GitHub

```bash
git add .
git commit -m "Ready for deployment"
git push origin main
```

### Step 2: Deploy Backend to Render (5 minutes)

1. **Go to**: https://dashboard.render.com
2. **Click**: "New +" → "Web Service"
3. **Connect**: Your GitHub repository
4. **Configure**:
   - **Name**: `workout-buddy-backend`
   - **Environment**: `Node`
   - **Build Command**: `cd backend && npm install`
   - **Start Command**: `cd backend && npm start`
5. **Environment Variables** (click "Advanced" → "Add Environment Variable"):
   ```
   NODE_ENV = production
   MONGODB_URI = mongodb+srv://adminUser:Admin1234!@cluster0.dq6cqzr.mongodb.net/?appName=Cluster0
   JWT_SECRET = [Generate: openssl rand -base64 32]
   FRONTEND_URL = [Leave empty for now, update after Vercel]
   ```
6. **Click**: "Create Web Service"
7. **Wait**: ~2-3 minutes for deployment
8. **Copy**: Your backend URL (e.g., `https://workout-buddy-backend.onrender.com`)

### Step 3: Deploy Frontend to Vercel (3 minutes)

1. **Go to**: https://vercel.com/dashboard
2. **Click**: "Add New..." → "Project"
3. **Import**: Your GitHub repository
4. **Configure**:
   - **Framework Preset**: `Vite`
   - **Root Directory**: `./` (leave default)
   - **Build Command**: `npm run build` (auto-detected)
   - **Output Directory**: `dist` (auto-detected)
5. **Environment Variables**:
   - **Key**: `VITE_API_URL`
   - **Value**: `https://your-backend-url.onrender.com/api`
   - **Environment**: Select all (Production, Preview, Development)
6. **Click**: "Deploy"
7. **Wait**: ~1-2 minutes
8. **Copy**: Your frontend URL (e.g., `https://workout-buddy-ui.vercel.app`)

### Step 4: Update Backend CORS (1 minute)

1. **Go back to**: Render dashboard
2. **Edit**: Your web service
3. **Update Environment Variable**:
   - `FRONTEND_URL` = `https://your-app.vercel.app`
4. **Save**: Render will auto-redeploy

### Step 5: Test! 🎉

1. Visit your Vercel URL
2. Try registering a new user
3. Try logging in
4. Create a workout
5. Check the dashboard

## ✅ Verification

### Backend Health Check
Visit: `https://your-backend.onrender.com/api/health`

Should see:
```json
{"success": true, "message": "Server is running"}
```

### Frontend
- Open browser console (F12)
- Check Network tab for API calls
- Should see successful requests to your Render backend

## 🔧 Troubleshooting

### Backend not starting?
- Check Render logs
- Verify `MONGODB_URI` is correct
- Ensure `JWT_SECRET` is set

### Frontend can't connect?
- Verify `VITE_API_URL` in Vercel matches your Render URL
- Check browser console for CORS errors
- Update `FRONTEND_URL` in Render if needed

### CORS errors?
- Make sure `FRONTEND_URL` in Render matches your Vercel URL exactly
- No trailing slashes
- Include `https://`

## 📝 Notes

- **Render free tier**: Services spin down after 15 min inactivity (first request may be slow)
- **Vercel**: Automatic HTTPS, instant deployments
- **Both**: Auto-deploy on git push (after initial setup)

## 🎯 Next Steps

- Set up custom domains (optional)
- Configure monitoring (optional)
- Set up CI/CD (already automatic with GitHub)

---

**Need more details?** See [DEPLOYMENT.md](./DEPLOYMENT.md)

