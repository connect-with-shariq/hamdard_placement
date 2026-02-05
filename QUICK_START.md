# 🚀 Quick Start Guide - Jamia Hamdard Placement Portal

## Step-by-Step Instructions to Run the Project

### ✅ Step 1: Update Database Password

1. Open the file: `backend/.env`
2. Find this line:
   ```
   MONGODB_URI=mongodb+srv://shariqsss087_db_user:<db_password>@cluster0.7psayin.mongodb.net/...
   ```
3. Replace `<db_password>` with your actual MongoDB Atlas password
4. Save the file

### ✅ Step 2: Start the Backend Server

Open a terminal and run:

```bash
cd /Users/shariqansari/Desktop/HACKthn/jamia-placement-portal/backend
npm install
npm run dev
```

**Expected Output:**
```
MongoDB Connected: cluster0.7psayin.mongodb.net
Server running in development mode on port 5000
```

If you see this, backend is running! ✅

### ✅ Step 3: Start the Frontend Server

Open a **NEW** terminal window and run:

```bash
cd /Users/shariqansari/Desktop/HACKthn/jamia-placement-portal/frontend
npm install
npm run dev
```

**Expected Output:**
```
VITE v5.x.x  ready in xxx ms

➜  Local:   http://localhost:5173/
➜  Network: use --host to expose
```

If you see this, frontend is running! ✅

### ✅ Step 4: Access the Application

Open your browser and go to:
```
http://localhost:5173
```

You should see the **Login Page**!

---

## 🎯 Test the Application

### Register a Student Account

1. Click **"Register"** on the login page
2. Fill in the form:
   - **Name:** Your Name
   - **Email:** student@test.com
   - **Roll Number:** 2021001
   - **Phone:** 1234567890
   - **Course:** B.Tech
   - **Department:** Computer Science
   - **CGPA:** 8.5
   - **Password:** test123
3. Click **"Register"**
4. You'll be redirected to the **Student Dashboard**!

### Login

Use the credentials you just created:
- **Email:** student@test.com
- **Password:** test123

---

## 🔧 Troubleshooting

### Backend won't start?

**Error:** `uri parameter must be a string`
- **Fix:** Make sure you replaced `<db_password>` in `backend/.env`

**Error:** `MongoServerError: bad auth`
- **Fix:** Your password is incorrect. Check MongoDB Atlas for the correct password

### Frontend won't start?

**Error:** Port already in use
- **Fix:** Kill the process using port 5173:
  ```bash
  lsof -ti:5173 | xargs kill -9
  ```

### Can't connect to backend?

- Make sure backend is running on port 5000
- Check `frontend/.env` has: `VITE_API_URL=http://localhost:5000/api`

---

## 📧 Email Configuration (Optional)

To enable email notifications:

1. Open `backend/.env`
2. Update these lines:
   ```
   EMAIL_USER=your-gmail@gmail.com
   EMAIL_PASSWORD=your-app-password
   ```
3. For Gmail:
   - Enable 2-Factor Authentication
   - Generate an "App Password" from Google Account settings
   - Use that app password (not your regular password)

---

## 🎉 You're All Set!

Your placement portal is now running:
- **Backend API:** http://localhost:5000
- **Frontend:** http://localhost:5173

Start by registering a student account and exploring the dashboard!

---

## 📚 Need More Help?

- Check `README.md` for detailed documentation
- Check `API_DOCUMENTATION.md` for API endpoints
- Check `walkthrough.md` for feature explanations
