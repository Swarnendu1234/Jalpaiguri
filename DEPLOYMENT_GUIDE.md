# Vercel Deployment Guide

This guide will help you deploy your learning platform to Vercel with both frontend and backend.

## Architecture Overview

- **Frontend**: React + Vite (deployed to Vercel)
- **Backend**: Node.js + Express (deployed as serverless functions on Vercel)
- **Database**: MongoDB Atlas (cloud)

## Prerequisites

1. **GitHub Account** - To connect your repository
2. **Vercel Account** - Free at https://vercel.com
3. **MongoDB Atlas Account** - Free at https://www.mongodb.com/cloud/atlas
4. **Git installed** - For version control

## Step 1: Prepare Your Code

Your project is already configured! Here's what's been set up:

✅ **Root `vercel.json`** - Frontend configuration
✅ **`server/vercel.json`** - Backend API configuration
✅ **`.vercelignore`** - Files to exclude from deployment
✅ **`package.json`** - Frontend dependencies
✅ **`server/package.json`** - Backend dependencies

## Step 2: Set Up MongoDB Atlas

1. Go to https://www.mongodb.com/cloud/atlas
2. Create a free account and project
3. Create a cluster (M0 tier is free)
4. Create a database user:
   - Click "Database Access"
   - Add a new user with username and password
   - Copy the connection string
5. Add your IP to the network access whitelist (or use 0.0.0.0 for all IPs)

## Step 3: Push Code to GitHub

1. Initialize git (if not already done):
   ```bash
   git init
   git add .
   git commit -m "Initial commit"
   ```

2. Create a new repository on GitHub (don't add .gitignore)

3. Push your code:
   ```bash
   git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git
   git branch -M main
   git push -u origin main
   ```

## Step 4: Deploy Backend on Vercel

1. Go to https://vercel.com/dashboard
2. Click "Add New..." → "Project"
3. Import your GitHub repository
4. **Important Settings:**
   - Framework Preset: **Other**
   - Root Directory: **server**
   - Build Command: `npm install`
   - Start Command: `node api/index.js`

5. Click "Environment Variables" and add:
   ```
   MONGODB_URI=mongodb+srv://YOUR_USER:YOUR_PASSWORD@YOUR_CLUSTER/learningplatform?appName=Cluster0
   JWT_SECRET=your_super_secret_jwt_key_change_this_in_production_12345
   JWT_EXPIRE=7d
   EMAIL_USER=your-email@gmail.com
   EMAIL_APP_PASSWORD=your-app-password
   FRONTEND_URL=https://YOUR_FRONTEND_DOMAIN.vercel.app
   NODE_ENV=production
   ```

6. Click "Deploy"
7. Copy your backend deployment URL (e.g., `https://your-project.vercel.app`)

## Step 5: Deploy Frontend on Vercel

1. Go to https://vercel.com/dashboard
2. Click "Add New..." → "Project"
3. Import your GitHub repository again (same repo)
4. **Important Settings:**
   - Framework Preset: **Vite**
   - Root Directory: **/** (root)
   - Build Command: `npm run build`
   - Output Directory: `dist`

5. Click "Environment Variables" and add:
   ```
   VITE_API_URL=https://YOUR_BACKEND_DOMAIN.vercel.app/api
   ```
   (Use the backend URL you got in Step 4)

6. Click "Deploy"

## Step 6: Verify Your Deployment

1. **Test Backend API:**
   ```
   https://YOUR_BACKEND_DOMAIN.vercel.app/health
   ```
   Should return: `{ "status": "ok", ... }`

2. **Test Frontend:**
   Navigate to your frontend URL and test features:
   - Home page loads
   - Login/Signup works
   - API calls succeed

## Updating Your Deployment

After making changes:

```bash
git add .
git commit -m "Your changes"
git push origin main
```

Vercel will automatically redeploy your application.

## Troubleshooting

### Backend not connecting to database
- Check MongoDB Atlas connection string
- Verify IP whitelist includes 0.0.0.0 in MongoDB Atlas
- Check environment variables are set correctly

### Frontend can't reach backend API
- Verify `VITE_API_URL` environment variable in frontend
- Check CORS is enabled in backend (already configured)
- Ensure backend is deployed successfully

### Build failures
- Check logs in Vercel dashboard
- Ensure all dependencies are in package.json
- Verify correct Node.js version (18+ recommended)

## Environment Variables Reference

### Backend Environment Variables (server/.env)
- `MONGODB_URI` - MongoDB connection string
- `JWT_SECRET` - Secret for JWT tokens
- `JWT_EXPIRE` - Token expiration time (e.g., "7d")
- `EMAIL_USER` - Email for sending notifications
- `EMAIL_APP_PASSWORD` - App-specific password
- `FRONTEND_URL` - Your frontend URL
- `NODE_ENV` - Set to "production"

### Frontend Environment Variables (.env.local)
- `VITE_API_URL` - Backend API base URL (e.g., https://backend.vercel.app/api)

## Cost Considerations

- **Vercel**: Free tier includes unlimited deployments
- **MongoDB Atlas**: Free tier (M0) with 512 MB storage
- **Total**: Completely free for small projects

## Next Steps

1. Add custom domain (optional)
2. Set up CI/CD for automatic testing
3. Configure email notifications
4. Add monitoring and error tracking

## Support

For issues, check:
- Vercel Dashboard Logs
- MongoDB Atlas Dashboard
- Browser Developer Console (F12)
- Application console logs
