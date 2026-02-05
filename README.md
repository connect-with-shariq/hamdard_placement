# Jamia Hamdard Placement Portal

A complete production-ready internship & placement management portal with smart automation, role-based access, and one-click application system.

## 🚀 Features

### Core Features
- ✅ **One-Time Profile Creation** - Students fill profile only once
- ✅ **One-Click Apply** - Quick application to opportunities
- ✅ **Auto Eligibility Checks** - Automatic validation based on CGPA, course, skills
- ✅ **Smart Notifications** - Email + In-app notifications
- ✅ **Central Dashboard** - Role-based dashboards for all users
- ✅ **Application Tracking** - Real-time status tracking
- ✅ **Analytics & Reports** - Comprehensive placement statistics

### User Roles
1. **Student** - Apply to opportunities, track applications, manage profile
2. **Placement Cell Admin** - Post opportunities, manage applications, view analytics
3. **Coordinator** - Manage department students, approve profiles
4. **Recruiter/HR** - Post jobs, view applicants, schedule interviews

## 🛠️ Tech Stack

### Backend
- **Runtime:** Node.js
- **Framework:** Express.js
- **Database:** MongoDB with Mongoose ODM
- **Authentication:** JWT with role-based access control
- **File Upload:** Multer (CV/Resume storage)
- **Email:** Nodemailer
- **Validation:** express-validator

### Frontend
- **Framework:** React.js (Vite)
- **Styling:** TailwindCSS
- **Routing:** React Router v6
- **HTTP Client:** Axios
- **Icons:** React Icons
- **State Management:** Context API

## 📁 Project Structure

```
jamia-placement-portal/
├── backend/
│   ├── models/          # Mongoose models
│   ├── controllers/     # Route controllers
│   ├── routes/          # API routes
│   ├── middleware/      # Custom middleware
│   ├── services/        # Business logic
│   ├── utils/           # Helper functions
│   ├── uploads/         # File uploads directory
│   ├── server.js        # Express server
│   └── package.json
│
└── frontend/
    ├── src/
    │   ├── components/  # Reusable components
    │   ├── pages/       # Page components
    │   ├── services/    # API services
    │   ├── context/     # React context
    │   ├── routes/      # Route guards
    │   └── utils/       # Helper functions
    ├── public/
    └── package.json
```

## 🚀 Getting Started

### Prerequisites
- Node.js (v18 or higher)
- MongoDB (local or Atlas)
- npm or yarn

### Backend Setup

1. **Navigate to backend directory:**
   ```bash
   cd backend
   ```

2. **Install dependencies:**
   ```bash
   npm install
   ```

3. **Create environment file:**
   ```bash
   cp .env.example .env
   ```

4. **Configure environment variables in `.env`:**
   ```env
   PORT=5000
   MONGODB_URI=mongodb://localhost:27017/jamia-placement-portal
   JWT_SECRET=your_super_secret_jwt_key
   JWT_EXPIRE=7d
   
   # Email Configuration
   EMAIL_HOST=smtp.gmail.com
   EMAIL_PORT=587
   EMAIL_USER=your-email@gmail.com
   EMAIL_PASSWORD=your-app-password
   EMAIL_FROM=Jamia Placement Portal <noreply@jamiaplacement.com>
   
   FRONTEND_URL=http://localhost:5173
   ```

5. **Start MongoDB** (if running locally):
   ```bash
   mongod
   ```

6. **Start backend server:**
   ```bash
   npm run dev
   ```

   Backend will run on `http://localhost:5000`

### Frontend Setup

1. **Navigate to frontend directory:**
   ```bash
   cd frontend
   ```

2. **Install dependencies:**
   ```bash
   npm install
   ```

3. **Create environment file:**
   ```bash
   cp .env.example .env
   ```

4. **Configure environment variables in `.env`:**
   ```env
   VITE_API_URL=http://localhost:5000/api
   ```

5. **Start frontend development server:**
   ```bash
   npm run dev
   ```

   Frontend will run on `http://localhost:5173`

## 📡 API Endpoints

### Authentication (`/api/auth`)
- `POST /register` - Register new user
- `POST /login` - Login user
- `GET /me` - Get current user
- `POST /forgot-password` - Request password reset
- `POST /reset-password/:token` - Reset password

### Students (`/api/students`)
- `GET /profile` - Get student profile
- `PUT /profile` - Update student profile
- `POST /upload-resume` - Upload CV/Resume
- `GET /applications` - Get student applications
- `POST /apply/:opportunityId` - Apply to opportunity
- `GET /check-eligibility/:opportunityId` - Check eligibility

### Opportunities (`/api/opportunities`)
- `GET /` - List all opportunities
- `GET /eligible` - Get eligible opportunities (Student)
- `GET /:id` - Get opportunity details
- `POST /` - Create opportunity (Admin/Recruiter)
- `PUT /:id` - Update opportunity
- `DELETE /:id` - Delete opportunity

### Applications (`/api/applications`)
- `GET /` - List applications (Admin/Coordinator/Recruiter)
- `GET /:id` - Get application details
- `PUT /:id/status` - Update application status
- `POST /:id/shortlist` - Shortlist application
- `POST /:id/schedule-interview` - Schedule interview
- `PUT /:id/confirm-attendance` - Confirm interview attendance

### Admin (`/api/admin`)
- `GET /analytics` - Get placement statistics
- `GET /students` - List all students
- `PUT /students/:id/approve` - Approve student profile
- `POST /announcements` - Create announcement
- `GET /announcements` - Get all announcements

### Notifications (`/api/notifications`)
- `GET /` - Get user notifications
- `PUT /:id/read` - Mark notification as read
- `PUT /read-all` - Mark all as read

## 🔐 Authentication Flow

1. User registers with email and password
2. Backend creates user account and role-specific profile
3. JWT token is generated and returned
4. Frontend stores token in localStorage
5. Token is sent with every API request via Authorization header
6. Backend verifies token and attaches user to request

## 🎯 Automation Features

### Auto Eligibility Check
- Validates CGPA, course, department, and skills
- Prevents ineligible applications
- Shows eligibility status on opportunity cards

### Auto Notifications
Triggered automatically on:
- New opportunity posted → Notifies eligible students
- Application shortlisted → Email + in-app notification
- Interview scheduled → Email with date/time/link
- Result announced → Selected/Rejected notification
- Offer letter sent → Notification with download link

### Reminder System
- Interview reminders (24 hours before)
- Application deadline reminders (2 days before)
- Profile completion reminders

## 🚀 Deployment

### Backend Deployment (Render)

1. Create account on [Render](https://render.com)
2. Create new Web Service
3. Connect your GitHub repository
4. Configure:
   - **Build Command:** `npm install`
   - **Start Command:** `npm start`
   - **Environment Variables:** Add all from `.env`
5. Deploy

### Frontend Deployment (Vercel)

1. Create account on [Vercel](https://vercel.com)
2. Import your GitHub repository
3. Configure:
   - **Framework Preset:** Vite
   - **Build Command:** `npm run build`
   - **Output Directory:** `dist`
   - **Environment Variables:** Add `VITE_API_URL`
4. Deploy

### Database (MongoDB Atlas)

1. Create account on [MongoDB Atlas](https://www.mongodb.com/cloud/atlas)
2. Create new cluster
3. Get connection string
4. Update `MONGODB_URI` in backend environment variables

## 📧 Email Configuration

For Gmail:
1. Enable 2-Factor Authentication
2. Generate App Password
3. Use app password in `EMAIL_PASSWORD`

## 🧪 Testing

### Test User Accounts

Create test accounts for each role:

```javascript
// Student
{
  email: "student@test.com",
  password: "test123",
  role: "student",
  name: "Test Student",
  rollNo: "2021001",
  course: "B.Tech",
  department: "Computer Science",
  cgpa: 8.5,
  phone: "1234567890"
}

// Admin
{
  email: "admin@test.com",
  password: "test123",
  role: "admin"
}
```

## 📝 License

This project is open source and available under the MIT License.

## 👥 Contributors

Built for Jamia Hamdard University Placement Cell

## 📞 Support

For issues and questions, please create an issue in the repository.
