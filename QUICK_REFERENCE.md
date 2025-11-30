# 🚀 Quick Reference - Vercel Deployment

## One-Page Deployment Guide

### Prerequisites
- ✅ GitHub account
- ✅ Vercel account (free)
- ✅ MongoDB Atlas (free)

---

## Step 1: Prepare MongoDB (5 min)

```
1. Visit: https://www.mongodb.com/cloud/atlas
2. Create cluster (M0 - Free)
3. Create user with password
4. Whitelist all IPs (0.0.0.0)
5. Copy connection string
```

**Result**: `mongodb+srv://user:pass@cluster.mongodb.net/learningplatform`

---

## Step 2: Push to GitHub (5 min)

```bash
# In your project directory
git init
git add .
git commit -m "Premium Learning Platform"
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git
git push -u origin main
```

**Result**: Code on GitHub

---

## Step 3: Deploy Backend (5 min)

### Vercel Dashboard
1. Go to https://vercel.com/dashboard
2. Click "Add New Project"
3. Select your GitHub repo
4. Choose "Other" as framework

### Configure
| Setting | Value |
|---------|-------|
| Root Directory | `server` |
| Build Command | `npm install` |
| Start Command | `node api/index.js` |

### Environment Variables
```
MONGODB_URI = <your_connection_string>
JWT_SECRET = any_secret_string_here_12345
JWT_EXPIRE = 7d
EMAIL_USER = your-email@gmail.com
EMAIL_APP_PASSWORD = app-password
FRONTEND_URL = (add after frontend deployment)
NODE_ENV = production
```

### Deploy
Click "Deploy" and wait 2-3 minutes

**Result**: Backend URL like `https://your-project.vercel.app`

---

## Step 4: Deploy Frontend (5 min)

### Vercel Dashboard
1. Click "Add New Project"
2. Select **same** GitHub repo
3. Choose "Vite" as framework

### Configure
| Setting | Value |
|---------|-------|
| Root Directory | `.` (root) |
| Build Command | `npm run build` |
| Output Directory | `dist` |

### Environment Variables
```
VITE_API_URL = https://your-backend.vercel.app/api
```

Replace `your-backend` with your actual backend URL from Step 3.

### Deploy
Click "Deploy" and wait 2-3 minutes

**Result**: Frontend URL like `https://your-frontend.vercel.app`

---

## Step 5: Verify (2 min)

### Test Backend Health
```
https://your-backend-url.vercel.app/health
```
Should return: `{"status":"ok",...}`

### Test Frontend
1. Visit your frontend URL
2. Open DevTools (F12)
3. Check Console for errors
4. Try Login/Signup

---

## Common URLs

| Item | Example |
|------|---------|
| Backend API | https://your-backend.vercel.app/api |
| Health Check | https://your-backend.vercel.app/health |
| Frontend | https://your-frontend.vercel.app |
| GitHub Repo | https://github.com/username/repo |

---

## 🔗 Important Links

- **Vercel Docs**: https://vercel.com/docs
- **MongoDB Docs**: https://docs.mongodb.com
- **Detailed Guide**: See `DEPLOYMENT_GUIDE.md`
- **Checklist**: See `DEPLOYMENT_CHECKLIST.md`

---

## ⚠️ If Something Goes Wrong

### Backend returns 500 errors
→ Check environment variables in Vercel settings

### Cannot connect to MongoDB
→ Verify connection string and IP whitelist in MongoDB Atlas

### Frontend shows "API not found"
→ Check `VITE_API_URL` environment variable matches backend URL

### Build fails
→ Run `npm run build` locally to test

---

## 📞 Debug Commands

```bash
# Test frontend build locally
npm run build

# Test backend locally
cd server && npm start

# View Vercel logs
# Go to: https://vercel.com/dashboard → Select project → Deployments
```

---

## ✅ Success Indicators

- [ ] Backend health check returns JSON
- [ ] Frontend loads without CORS errors
- [ ] Login page displays properly
- [ ] Can submit login request
- [ ] Console shows no errors

---

## 🎯 You're Done! 🎉

Your application is now live on Vercel with:
- ✅ Frontend on Vercel
- ✅ Backend API on Vercel
- ✅ Database on MongoDB Atlas
- ✅ Free tier (no credit card needed)

---

**Deployment Time**: ~20 minutes
**Costs**: $0
**Next Steps**: Customize domain, monitor usage, enjoy! 🚀
