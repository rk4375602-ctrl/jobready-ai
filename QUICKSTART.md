# Quick Start Guide - AI CV Formatter

## ⚡ Getting Started in 3 Steps

### Step 1: Install Dependencies (First Time Only)

Open terminal in the project folder and run:

```bash
# Install frontend dependencies
npm install

# Install backend dependencies
cd server
npm install
cd ..
```

---

### Step 2: Start Both Servers

**IMPORTANT:** You need BOTH servers running!

#### Option A: Easy Way (Windows) ✅ RECOMMENDED

Just double-click: **`start.bat`**

This will automatically start both servers in separate windows.

#### Option B: Manual Way

**Terminal 1 - Backend (MUST START FIRST):**
```bash
cd server
npm start
```

Wait for: `🚀 Server running on port 5000`

**Terminal 2 - Frontend (NEW TERMINAL):**
```bash
npm start
```

Wait for browser to open at `http://localhost:3000`

---

### Step 3: Use the Application

1. Open browser: http://localhost:3000
2. Upload your resume (PDF or DOCX)
3. Get instant ATS score!

---

## ❌ Common Errors & Quick Fixes

### Error: "Failed to upload file. Please try again."

**Cause:** Backend server is NOT running

**Fix:**
```bash
# Open NEW terminal
cd server
npm start
```

**How to check:** Look for `🚀 Server running on port 5000` in terminal

---

### Error: "Proxy error: Could not proxy request"

**Cause:** Same as above - backend not running

**Fix:** Start backend server (see above)

---

### Error: "Failed to process resume"

**Causes:**
1. File is password-protected → Remove password
2. File is corrupted → Try re-saving
3. PDF contains only images → Use text-based PDF
4. File is empty → Check file has content

**Fix:** Try a different file or re-save your resume

---

### Error: "Only PDF and DOCX files are allowed"

**Cause:** Wrong file type

**Fix:** Convert your resume to PDF or DOCX format

---

### Error: "File size must be less than 5MB"

**Cause:** File too large

**Fix:** 
- Compress PDF using online tools
- Remove images from resume
- Save as optimized PDF

---

## 🔍 Troubleshooting Checklist

Before asking for help, check:

- [ ] Backend server is running (port 5000)
- [ ] Frontend server is running (port 3000)
- [ ] File is PDF or DOCX
- [ ] File size is under 5MB
- [ ] File is not password-protected
- [ ] File contains actual text (not just images)

---

## 📊 What You Should See

### When Backend Starts:
```
🚀 Server running on port 5000
📝 Environment: development
```

### When Frontend Starts:
```
Compiled successfully!

You can now view ai-cv-formatter in the browser.

  Local:            http://localhost:3000
```

### When Uploading Resume:
Backend terminal shows:
```
📤 Upload request received
📄 Parsing resume: YourResume.pdf
📍 File path: /path/to/file
📏 File size: 123456 bytes
🔍 Attempting to parse file
📖 Reading PDF file...
📊 PDF buffer size: 123456 bytes
📝 Extracted text from PDF, length: 5000
✅ Successfully parsed file. Text length: 5000
✅ Resume stored with ID: 1234567890
```

If you don't see these messages, the upload didn't reach the server.

---

## 🚀 Pro Tips

1. **Always start backend FIRST**, then frontend
2. **Use `start.bat`** for easiest setup
3. **Keep both terminal windows open** while using the app
4. **Check backend logs** if upload fails
5. **Test with a simple PDF** first to verify everything works

---

## 📁 File Requirements

✅ **Supported Formats:**
- PDF (.pdf)
- Microsoft Word (.docx)

❌ **NOT Supported:**
- DOC (old Word format) - convert to DOCX
- Images (JPG, PNG)
- Text files (TXT)
- RTF files

✅ **File Requirements:**
- Maximum size: 5MB
- Must contain actual text (not just images)
- Not password-protected
- Not corrupted

---

## 🆘 Still Not Working?

1. **Restart everything:**
   ```bash
   # Stop all servers (Ctrl+C in both terminals)
   # Close all terminals
   # Double-click start.bat
   ```

2. **Check the logs:**
   - Backend terminal: Look for error messages
   - Browser console (F12): Check for errors

3. **Try a different file:**
   - Create a simple PDF with text
   - Upload it to test if the issue is your file

4. **Reinstall dependencies:**
   ```bash
   # Delete node_modules
   rm -rf node_modules server/node_modules
   
   # Reinstall
   npm install
   cd server
   npm install
   ```

---

## 📞 Need Help?

Check the detailed guides:
- [Full Documentation](docs/USER_GUIDE.md)
- [Troubleshooting Guide](docs/TROUBLESHOOTING.md)
- [FAQ](docs/FAQ.md)

---

## ✅ Success Checklist

When everything is working, you should have:

- [x] Two terminal windows open
- [x] Backend showing: `🚀 Server running on port 5000`
- [x] Frontend showing: `Compiled successfully!`
- [x] Browser open at `http://localhost:3000`
- [x] Able to upload and analyze resumes

---

**Remember: BOTH servers must be running for the app to work!** 🚀

*Last updated: January 2026*
