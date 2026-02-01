# 🚀 JobReady.ai

> **AI-Powered Resumes for India 🇮🇳**  
> Get past ATS systems and land your dream job in 2 minutes!

[![Status](https://img.shields.io/badge/status-production%20ready-success)]()
[![Made for India](https://img.shields.io/badge/made%20for-India%20🇮🇳-orange)]()
[![License](https://img.shields.io/badge/license-proprietary-blue)]()
[![AI Powered](https://img.shields.io/badge/AI-powered-blueviolet)]()

---

## 🚀 Quick Start

### Prerequisites

- **Node.js** 18+ and npm
- **Git** (optional)

### Installation

**1️⃣ Install Dependencies**

```bash
# Install frontend dependencies
npm install

# Install backend dependencies
cd server
npm install
cd ..
```

**2️⃣ Set Up Environment Variables**

Create `server/.env` file:

```env
# Required
JWT_SECRET=your_super_secret_jwt_key_min_32_chars_long

# Optional (for payments)
RAZORPAY_KEY_ID=your_razorpay_key_id
RAZORPAY_KEY_SECRET=your_razorpay_secret_key

# Optional (for AI features)
OPENAI_API_KEY=your_openai_api_key
```

**3️⃣ Start the Application**

**Option A: Using the startup script (Windows)**
```bash
# Double-click start.bat OR run from command line:
start.bat
```

**Option B: Manual start**
```bash
# Terminal 1 - Backend
cd server
npm start

# Terminal 2 - Frontend (new terminal)
npm start
```

**4️⃣ Access the Application**

- 🌐 **Frontend:** http://localhost:3000
- 🔧 **Backend API:** http://localhost:5000

---

## ✨ Features

### Core Features

| Feature | Description | Status |
|---------|-------------|--------|
| 📊 **ATS Score Analysis** | Get instant ATS compatibility score (0-100) | ✅ Live |
| 🔍 **Issue Detection** | Identify and fix 10+ common resume issues | ✅ Live |
| 🤖 **AI-Powered Suggestions** | Get personalized improvement recommendations | ✅ Live |
| 🎯 **Job Description Matcher** | Tailor resume to specific job postings | ✅ Live |
| 📄 **Professional Templates** | 5 ATS-optimized resume templates | ✅ Live |
| 💳 **Payment Integration** | Razorpay payment gateway (Indian market) | ✅ Live |
| 🇮🇳 **Indian Market Optimization** | CGPA, phone format, local standards | ✅ Live |
| 💼 **LinkedIn Profile Optimizer** | Analyze and optimize LinkedIn profiles | ✅ NEW! |

### What Makes Us Different

- ✅ **Built for India** - Understands CGPA, B.Tech, Indian phone numbers
- ✅ **ATS-Focused** - Specifically designed to pass ATS screening
- ✅ **AI-Powered** - Uses OpenAI for intelligent suggestions
- ✅ **Affordable** - Starting at just ₹99
- ✅ **Fast** - 2-minute analysis and optimization
- ✅ **Comprehensive** - Resume + LinkedIn optimization

---

## 📁 Project Structure

```
ATS/
├── 📂 server/                 # Backend (Node.js/Express)
│   ├── config/               # Configuration files
│   ├── middleware/           # Express middleware
│   ├── routes/               # API routes
│   │   ├── resume.js        # Resume upload & analysis
│   │   ├── linkedin.js      # LinkedIn optimization (NEW!)
│   │   ├── payment.js       # Razorpay integration
│   │   └── jobMatcher.js    # Job matching
│   ├── services/             # Business logic
│   │   ├── resumeParser.js  # PDF/DOCX parsing
│   │   ├── atsScoreCalculator.js
│   │   ├── linkedinOptimizer.js  # LinkedIn analysis (NEW!)
│   │   └── aiPrompts.js     # AI prompt templates
│   ├── templates/            # Resume templates
│   ├── uploads/              # Temporary file storage
│   └── server.js             # Entry point
├── 📂 src/                    # Frontend (React)
│   ├── components/           # React components
│   │   ├── LandingPage.jsx
│   │   ├── FileUpload.jsx
│   │   ├── AnalysisDashboard.jsx
│   │   ├── LinkedInOptimizer.jsx  # LinkedIn UI (NEW!)
│   │   ├── ResumeScoreCard.jsx    # Professional score display (NEW!)
│   │   ├── IssuesList.jsx         # Enhanced issues UI (NEW!)
│   │   └── Footer.jsx             # Professional footer (NEW!)
│   ├── utils/                # Utility functions
│   ├── App.js                # Main app component
│   └── index.js              # Entry point
├── 📂 docs/                   # Documentation
│   ├── USER_GUIDE.md
│   ├── DEPLOYMENT.md
│   ├── TROUBLESHOOTING.md
│   └── UI_IMPROVEMENTS.md    # UI/UX enhancements (NEW!)
├── 📂 demo/                   # Demo materials (NEW!)
│   ├── sample_resume.txt     # ATS-optimized example
│   └── README.md             # Template guide
├── 📂 marketing/              # Marketing materials
├── start.bat                 # Startup script (Windows)
└── package.json              # Frontend dependencies
```

---

## 🛠️ Tech Stack

### Frontend
- ⚛️ **React 18** - Modern UI framework
- 🎨 **Lucide Icons** - Beautiful icon library
- 📡 **Axios** - HTTP client
- 📤 **React Dropzone** - File upload

### Backend
- 🟢 **Node.js & Express** - Server framework
- 📤 **Multer** - File upload handling
- 📄 **PDFKit** - PDF generation
- 📖 **pdf-parse & mammoth** - Document parsing
- 🤖 **OpenAI API** - AI-powered features
- 💳 **Razorpay** - Payment processing
- 🔐 **JWT & bcrypt** - Authentication

---

## 📖 Documentation

| Document | Description |
|----------|-------------|
| [📘 User Guide](docs/USER_GUIDE.md) | Complete user documentation |
| [❓ FAQ](docs/FAQ.md) | Frequently asked questions |
| [🚀 Deployment Guide](docs/DEPLOYMENT.md) | Production deployment |
| [🔧 Troubleshooting](docs/TROUBLESHOOTING.md) | Common issues and fixes |
| [🎨 UI Improvements](docs/UI_IMPROVEMENTS.md) | UI/UX enhancements |
| [📝 Demo Template](demo/README.md) | ATS-optimized resume guide |

---

## 🔧 Common Issues & Solutions

### ❌ "Proxy error: Could not proxy request"

**Cause:** Backend server is not running

**Solution:**
```bash
cd server
npm start
```
> ⚠️ Make sure backend is running on port 5000 before starting frontend.

### ❌ "Failed to upload file"

**Causes:**
- File type not supported (use PDF or DOCX only)
- File too large (max 5MB)
- File corrupted or password-protected

**Solution:** See [Troubleshooting Guide](docs/TROUBLESHOOTING.md)

### ❌ "Module not found"

**Solution:**
```bash
# Reinstall dependencies
npm install
cd server
npm install
```

---

## 💰 Pricing Plans

| Plan | Price | Features |
|------|-------|----------|
| **Free** | ₹0 | • 1 resume analysis<br>• ATS score (0-100)<br>• Top 3 issues highlighted<br>• Watermarked download |
| **Basic** | ₹99 | • Full issue analysis<br>• All fixes applied<br>• 1 ATS template<br>• Unlimited downloads<br>• Valid for 1 resume |
| **Pro** | ₹199 | • Everything in Basic<br>• 3 job-tailored versions<br>• 5 ATS templates<br>• Keyword matcher<br>• Email support |
| **Premium** | ₹299 | • Everything in Pro<br>• LinkedIn optimizer<br>• Cover letter generator<br>• Unlimited versions<br>• Priority support |

---

## 🚀 Deployment

See [Deployment Guide](docs/DEPLOYMENT.md) for detailed instructions.

### Recommended Platforms

| Component | Platform | Why |
|-----------|----------|-----|
| Frontend | Vercel / Netlify | Free tier, auto-deploy from Git |
| Backend | Railway / Heroku | Easy Node.js deployment |
| Database | MongoDB Atlas | Free tier, managed service |
| File Storage | AWS S3 / Cloudinary | Scalable, affordable |

---

## 📝 Environment Variables

### Backend (`server/.env`)

| Variable | Required | Description | Example |
|----------|----------|-------------|---------|
| `JWT_SECRET` | ✅ Yes | JWT signing secret (min 32 chars) | `your_super_secret_key_here` |
| `RAZORPAY_KEY_ID` | ⚠️ Optional | Razorpay API key ID | `rzp_test_xxxxx` |
| `RAZORPAY_KEY_SECRET` | ⚠️ Optional | Razorpay API secret | `xxxxx` |
| `RAZORPAY_WEBHOOK_SECRET` | ⚠️ Optional | Razorpay webhook secret | `xxxxx` |
| `OPENAI_API_KEY` | ⚠️ Optional | OpenAI API key for AI features | `sk-xxxxx` |
| `NODE_ENV` | ⚠️ Optional | Environment | `development` or `production` |
| `PORT` | ⚠️ Optional | Server port | `5000` (default) |

### Frontend (`.env`)

| Variable | Required | Description | Example |
|----------|----------|-------------|---------|
| `REACT_APP_API_URL` | ⚠️ Optional | Backend API URL (for production) | `https://api.example.com` |
| `REACT_APP_GA_MEASUREMENT_ID` | ⚠️ Optional | Google Analytics ID | `G-XXXXXXXXXX` |

---

## 📊 Project Status

### ✅ All 8 Phases Complete!

| Phase | Status | Description |
|-------|--------|-------------|
| **Phase 1** | ✅ Complete | Planning & Architecture |
| **Phase 2** | ✅ Complete | Frontend Development |
| **Phase 3** | ✅ Complete | Backend Development |
| **Phase 4** | ✅ Complete | AI Features |
| **Phase 5** | ✅ Complete | Templates & Formatting |
| **Phase 6** | ✅ Complete | Testing & Optimization |
| **Phase 7** | ✅ Complete | Launch Preparation |
| **Phase 8** | ✅ Complete | LinkedIn Profile Optimization (NEW!) |

---

## 🎯 Roadmap

### Coming Soon
- [ ] 📝 Cover letter generator
- [ ] 🌐 Multi-language support (Hindi, Tamil, etc.)
- [ ] 📱 Mobile app (React Native)
- [ ] 🎤 Interview preparation tips
- [ ] 💰 Salary negotiation guide
- [ ] 📧 Email signature generator

### Under Consideration
- [ ] Chrome extension for quick analysis
- [ ] Bulk resume processing for recruiters
- [ ] API access for partners
- [ ] College/university partnerships

---

## 🤝 Contributing

This is a private project. For issues or suggestions, contact the development team.

---

## 📄 License

**Proprietary** - All rights reserved

---

## 📧 Support

- 📧 **Email:** support@aicvformatter.com
- 📚 **Documentation:** See `docs/` folder
- 💬 **Issues:** Contact development team

---

## 🏆 Success Metrics

### Month 1 Goals
- 100 resume uploads
- 10 paid conversions
- 5% conversion rate
- ₹1,000 revenue

### Month 3 Goals
- 1,000 resume uploads
- 100 paid conversions
- 10% conversion rate
- ₹15,000 revenue

### Month 6 Goals
- 5,000 resume uploads
- 500 paid conversions
- 10% conversion rate
- ₹75,000 revenue

---

<div align="center">

**Made with ❤️ for Indian job seekers by JobReady.ai**

🇮🇳 **Helping you land your dream job!** 🇮🇳

*Last updated: January 31, 2026*

</div>
