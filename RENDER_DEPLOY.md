# 🚀 Deploy Backend to Render - Step by Step

## Why Render?

Render is a great alternative to Railway:
- ✅ **FREE tier** - 750 hours/month
- ✅ **No credit card required**
- ✅ **Auto-deploy from GitHub**
- ✅ **Full file system access**
- ✅ **No timeout limits**
- ✅ **Perfect for file uploads**

---

## 🎯 Deploy to Render (5 Minutes)

### **Step 1: Create Render Account**

1. Go to: **https://render.com**
2. Click: **"Get Started"**
3. Choose: **"Sign up with GitHub"**
4. Authorize Render

---

### **Step 2: Create New Web Service**

1. Click: **"New +"** (top right)
2. Select: **"Web Service"**
3. Choose one:
   - **If code is on GitHub:** Connect repository
   - **If NOT on GitHub:** Choose "Public Git repository" and we'll use manual deploy

---

### **Step 3: Configure Service**

Fill in these settings:

**Basic Settings:**
- **Name:** `jobready-backend`
- **Region:** Choose closest to you (e.g., Singapore, Oregon)
- **Branch:** `main` (or your default branch)
- **Root Directory:** `server` ⚠️ **CRITICAL!**

**Build & Deploy:**
- **Runtime:** `Node`
- **Build Command:** `npm install`
- **Start Command:** `node server.js`

**Instance Type:**
- Choose: **"Free"** ✅

Click: **"Create Web Service"**

---

### **Step 4: Add Environment Variables**

1. In your new service, click: **"Environment"** tab (left sidebar)
2. Click: **"Add Environment Variable"**
3. Add these one by one:

```
NODE_ENV=production
PORT=10000
JWT_SECRET=jobready_secret_key_2026
```

**Optional (if you have API keys):**
```
OPENAI_API_KEY=your_openai_key_here
RAZORPAY_KEY_ID=your_razorpay_key_here
RAZORPAY_KEY_SECRET=your_razorpay_secret_here
```

**IMPORTANT:** Render uses port `10000` by default, not `5000`!

4. Click: **"Save Changes"**

Render will automatically redeploy with new variables.

---

### **Step 5: Wait for Deployment**

Watch the **"Logs"** tab. You'll see:
```
==> Installing dependencies
==> npm install
==> Starting service
==> 🚀 Server running on port 10000
```

Wait 2-3 minutes for deployment to complete.

---

### **Step 6: Get Your Backend URL**

Your backend URL will be:
```
https://jobready-backend.onrender.com
```

**COPY THIS URL!** ✅

---

### **Step 7: Test Backend**

Open browser:
```
https://jobready-backend.onrender.com/api/health
```

Should see:
```json
{"status":"ok","message":"Server is running"}
```

✅ **Backend is live!**

---

## 🌐 Connect Netlify Frontend to Render Backend

### **Step 1: Update Netlify Environment Variable**

1. Go to: **https://app.netlify.com**
2. Click: **"jobready-ai"** site
3. Click: **Site settings → Environment variables**
4. Find or add: `REACT_APP_API_URL`
5. Set value to: `https://jobready-backend.onrender.com`
6. Click: **"Save"**

### **Step 2: Redeploy Netlify**

1. Go to: **"Deploys"** tab
2. Click: **"Trigger deploy"** → **"Deploy site"**
3. Wait 2-3 minutes

---

## 🧪 Test Your Full-Stack App

### Test 1: Visit Frontend
```
https://jobready-ai.netlify.app
```

### Test 2: Upload Resume
1. Click "Get Started"
2. Upload a PDF/DOCX resume
3. Should work perfectly! ✅

---

## 📊 Final Architecture

```
Frontend (Netlify)
https://jobready-ai.netlify.app
         ↓
    Makes API calls
         ↓
Backend (Render)
https://jobready-backend.onrender.com
         ↓
    Processes files
         ↓
    Returns results
```

---

## 🚨 Important Notes

### **Cold Starts**
- Free tier services "sleep" after 15 minutes of inactivity
- First request after sleep takes 30-60 seconds to wake up
- Subsequent requests are fast

### **Upgrade to Paid (Optional)**
- **$7/month** - No cold starts, always on
- Better for production use

---

## 🔄 Auto-Deploy from GitHub

Once connected to GitHub:
```bash
git add .
git commit -m "Update backend"
git push origin main
```

Render automatically deploys! 🎉

---

## 🚨 If You Don't Have GitHub

### Manual Deployment:

**Option 1: Upload to GitHub First (Recommended)**
1. Create GitHub repository
2. Upload your code
3. Connect Render to GitHub

**Option 2: Use Public Git URL**
1. If your code is public on GitHub
2. Use the repository URL directly in Render

---

## ✅ Deployment Checklist

- [ ] Render account created
- [ ] Web service created
- [ ] Root directory set to `server`
- [ ] Environment variables added
- [ ] PORT set to `10000`
- [ ] Deployment completed
- [ ] Backend URL copied
- [ ] Health check passes
- [ ] Netlify env var updated
- [ ] Netlify redeployed
- [ ] File upload tested - works! ✅

---

## 💰 Cost Comparison

| Service | Free Tier | Paid |
|---------|-----------|------|
| **Render** | 750 hours/month | $7/month |
| **Railway** | 500 hours/month | $5/month |
| **Netlify** | Frontend only | $19/month |

**Recommendation:** Start with Render free tier! ✅

---

## 🔧 Troubleshooting

### Issue: "Build failed"
**Solution:**
- Check Root Directory is set to `server`
- Check Build Command is `npm install`
- View logs for specific errors

### Issue: "Service unavailable"
**Solution:**
- Check environment variables are set
- Check PORT is set to `10000`
- View logs for errors

### Issue: "Cold start too slow"
**Solution:**
- Upgrade to paid plan ($7/month)
- Or use Railway instead

---

**Ready to deploy? Start with Step 1!** 🚀

*Estimated Time: 5-10 minutes*  
*Cost: FREE*
