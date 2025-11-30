# 🚀 Premium Learning Platform - Deployment Guide

A modern, feature-rich e-learning platform built with **React**, **Vite**, **Node.js**, and **MongoDB**.

## Quick Start - Deploy to Vercel in 5 Minutes

### Prerequisites
- GitHub account
- Vercel account (free)
- MongoDB Atlas account (free)

### Step 1: Push to GitHub
```bash
git init
git add .
git commit -m "Initial commit"
git remote add origin https://github.com/YOUR_USERNAME/your-repo.git
git push -u origin main
```

### Step 2: Get MongoDB Connection String
1. Go to https://www.mongodb.com/cloud/atlas
2. Create cluster and database user
3. Copy connection string

### Step 3: Deploy Backend on Vercel
1. Visit https://vercel.com/dashboard
2. Click "Add New Project" → Select your GitHub repo
3. Set Root Directory to `server`
4. Add Environment Variables:
   - `MONGODB_URI` = your MongoDB connection string
   - `JWT_SECRET` = any secure random string
   - `FRONTEND_URL` = your frontend Vercel URL (add later)
5. Deploy
6. Copy your backend URL

### Step 4: Deploy Frontend on Vercel
1. Click "Add New Project" → Select same GitHub repo
2. Root Directory: `.` (root)
3. Add Environment Variable:
   - `VITE_API_URL` = `https://your-backend-url.vercel.app/api`
4. Deploy

### Step 5: Verify
Visit your frontend URL and test login/signup functionality.

---

## 📁 Project Structure

```
├── src/                    # React frontend
│   ├── components/        # React components
│   ├── pages/            # Page components
│   ├── services/         # API service
│   ├── context/          # React context
│   ├── hooks/            # Custom hooks
│   └── styles/           # CSS files
├── server/               # Node.js backend
│   ├── api/              # Vercel serverless function
│   ├── routes/           # API routes
│   ├── models/           # MongoDB models
│   ├── middleware/       # Express middleware
│   └── services/         # Business logic
├── public/               # Static files
├── package.json          # Frontend dependencies
├── server/package.json   # Backend dependencies
├── vite.config.js        # Vite configuration
├── vercel.json           # Frontend Vercel config
└── server/vercel.json    # Backend Vercel config
```

---

## 🔧 Local Development

### Install Dependencies
```bash
npm install
cd server && npm install
cd ..
```

### Run Frontend (Port 5173)
```bash
npm run dev
```

### Run Backend (Port 3000)
```bash
cd server
npm start
```

### Run Both
Open 2 terminals and run both commands above.

---

## 📦 Deployment Options

### Vercel (Recommended - Free)
```bash
# Just push to GitHub and deploy via Vercel dashboard
git push origin main
```

### Render (Alternative)
```bash
# For backend deployment only
# Use render.yaml configuration
```

### Docker
```bash
# Coming soon
```

---

## 🔐 Environment Variables

### Backend (`server/.env`)
```env
MONGODB_URI=mongodb+srv://user:password@cluster.mongodb.net/db
JWT_SECRET=your_secret_key_here
JWT_EXPIRE=7d
EMAIL_USER=your-email@gmail.com
EMAIL_APP_PASSWORD=app-password
FRONTEND_URL=https://your-frontend.vercel.app
NODE_ENV=production
PORT=3000
```

### Frontend (`.env.local` or Vercel)
```env
VITE_API_URL=https://your-backend.vercel.app/api
```

---

## ✨ Features

- 🎓 Course management
- 👤 User authentication (JWT)
- 📊 Progress tracking
- 💬 AI Chatbot
- 🎨 Dark mode
- 📱 Responsive design
- 💳 Payment integration (Razorpay ready)
- 📧 Email notifications
- 🔐 Secure authentication

---

## 🛠️ Tech Stack

### Frontend
- React 18
- Vite 5
- React Router v7
- CSS3

### Backend
- Node.js
- Express.js
- MongoDB
- JWT Authentication
- Nodemailer

### Deployment
- Vercel (Recommended)
- MongoDB Atlas
- GitHub

---

## 📚 Additional Resources

- [Vercel Documentation](https://vercel.com/docs)
- [MongoDB Atlas Guide](https://docs.mongodb.com/manual/)
- [Express.js Docs](https://expressjs.com/)
- [React Documentation](https://react.dev/)
- [Vite Guide](https://vitejs.dev/guide/)

---

## 📖 Detailed Guides

For more detailed instructions, see:
- **[DEPLOYMENT_GUIDE.md](./DEPLOYMENT_GUIDE.md)** - Step-by-step deployment
- **[DEPLOYMENT_CHECKLIST.md](./DEPLOYMENT_CHECKLIST.md)** - Pre-deployment checklist

---

## 🤝 Support

- Check logs in Vercel dashboard
- Review MongoDB Atlas status
- Check browser console (F12) for errors
- Verify environment variables are set correctly

---

## 📄 License

MIT License - See LICENSE file for details

---

## 🎉 You're All Set!

Your platform is ready to deploy. Follow the Quick Start guide above and you'll be live in minutes!

**Questions?** Check DEPLOYMENT_GUIDE.md or troubleshoot in Vercel dashboard logs.
