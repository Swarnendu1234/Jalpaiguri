# Vercel Deployment Checklist

## Pre-Deployment Checklist

### 1. Code Preparation
- [ ] All code committed to Git
- [ ] No console.log errors in development
- [ ] No hardcoded localhost references (except vite.config.js)
- [ ] All environment variables externalized

### 2. Configuration Files Verified
- [ ] Root `vercel.json` configured for frontend
- [ ] `server/vercel.json` configured for API
- [ ] `.vercelignore` excludes unnecessary files
- [ ] `vite.config.js` has no proxy config
- [ ] `package.json` has build script
- [ ] `server/package.json` is complete

### 3. Environment Setup
- [ ] MongoDB Atlas cluster created
- [ ] MongoDB connection string obtained
- [ ] Database whitelist configured (0.0.0.0 or your IP)
- [ ] Email service credentials ready (if using)
- [ ] JWT secret key prepared

### 4. Repository Setup
- [ ] GitHub repository created and public
- [ ] Code pushed to main branch
- [ ] `.git` directory tracked properly

## Deployment Steps

### Backend Deployment
```bash
# Step 1: Go to Vercel Dashboard
# https://vercel.com/dashboard

# Step 2: Click "Add New Project"
# Step 3: Select your GitHub repository
# Step 4: Configure:
#   - Root Directory: server
#   - Build Command: npm install
#   - Output Directory: (leave empty)
#   - Start Command: node api/index.js

# Step 5: Add Environment Variables:
MONGODB_URI=<your_mongodb_uri>
JWT_SECRET=<your_jwt_secret>
JWT_EXPIRE=7d
EMAIL_USER=<your_email>
EMAIL_APP_PASSWORD=<your_app_password>
FRONTEND_URL=<your_frontend_url>
NODE_ENV=production

# Step 6: Click Deploy
# Step 7: Note the deployment URL
```

### Frontend Deployment
```bash
# Step 1: Go to Vercel Dashboard
# Step 2: Click "Add New Project"
# Step 3: Select your GitHub repository (same one)
# Step 4: Configure:
#   - Root Directory: . (root)
#   - Build Command: npm run build
#   - Output Directory: dist

# Step 5: Add Environment Variables:
VITE_API_URL=<your_backend_url>/api

# Step 6: Click Deploy
```

## Post-Deployment Verification

### Test Backend
```bash
# Health Check
curl https://YOUR_BACKEND_URL/health

# Expected Response:
# {"status":"ok","timestamp":"...","database":"MongoDB"}
```

### Test Frontend
1. Visit `https://YOUR_FRONTEND_URL`
2. Check console for errors (F12)
3. Test login functionality
4. Verify API calls work

### Common Issues & Fixes

| Issue | Solution |
|-------|----------|
| Backend 500 errors | Check environment variables in Vercel dashboard |
| Cannot connect to MongoDB | Verify connection string and IP whitelist |
| CORS errors | Check CORS configuration in `server/api/index.js` |
| API calls return 404 | Verify `VITE_API_URL` environment variable |
| Build fails | Check `npm run build` locally first |

## Important URLs to Remember

```
Backend API: https://your-backend-project.vercel.app
Health Check: https://your-backend-project.vercel.app/health
Frontend: https://your-frontend-project.vercel.app
GitHub: https://github.com/YOUR_USERNAME/YOUR_REPO
```

## Maintenance

### Updating Application
1. Make changes locally
2. Test with `npm run dev` (frontend) and `npm start` (backend)
3. Commit and push to GitHub
4. Vercel automatically redeploys

### Updating Environment Variables
1. Go to Vercel Project Settings
2. Edit environment variables
3. Redeploy from "Deployments" tab

### Monitoring
- Check Vercel Dashboard for deployment logs
- Use MongoDB Atlas console to verify database operations
- Monitor API calls using browser DevTools (Network tab)

## Support Resources

- Vercel Docs: https://vercel.com/docs
- MongoDB Atlas Docs: https://docs.mongodb.com/manual/
- React Vite Docs: https://vitejs.dev/guide/
- Express Docs: https://expressjs.com/

---

**Note**: Replace all `<placeholders>` with your actual values before deployment.
