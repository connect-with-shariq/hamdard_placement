# API Documentation - Jamia Hamdard Placement Portal

Complete REST API documentation for all endpoints.

## Base URL
```
Development: http://localhost:5000/api
Production: https://your-backend-url.com/api
```

## Authentication
All protected endpoints require a JWT token in the Authorization header:
```
Authorization: Bearer <your_jwt_token>
```

---

## Authentication Endpoints

### Register User
```http
POST /auth/register
```

**Request Body:**
```json
{
  "email": "student@example.com",
  "password": "password123",
  "role": "student",
  "name": "John Doe",
  "rollNo": "2021001",
  "course": "B.Tech",
  "department": "Computer Science",
  "cgpa": 8.5,
  "phone": "1234567890"
}
```

**Response:**
```json
{
  "success": true,
  "message": "User registered successfully",
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": "60d5ec49f1b2c72b8c8e4f1a",
    "email": "student@example.com",
    "role": "student"
  }
}
```

### Login
```http
POST /auth/login
```

**Request Body:**
```json
{
  "email": "student@example.com",
  "password": "password123"
}
```

**Response:**
```json
{
  "success": true,
  "message": "Login successful",
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": "60d5ec49f1b2c72b8c8e4f1a",
    "email": "student@example.com",
    "role": "student"
  }
}
```

---

## Student Endpoints

### Get Student Profile
```http
GET /students/profile
Authorization: Bearer <token>
```

**Response:**
```json
{
  "success": true,
  "data": {
    "_id": "60d5ec49f1b2c72b8c8e4f1a",
    "name": "John Doe",
    "rollNo": "2021001",
    "course": "B.Tech",
    "department": "Computer Science",
    "cgpa": 8.5,
    "skills": ["JavaScript", "React", "Node.js"],
    "resumeUrl": "/uploads/resume-123456.pdf",
    "phone": "1234567890",
    "placementStatus": "sitting",
    "isProfileApproved": true
  }
}
```

### Apply to Opportunity
```http
POST /students/apply/:opportunityId
Authorization: Bearer <token>
```

**Response:**
```json
{
  "success": true,
  "message": "Application submitted successfully",
  "data": {
    "_id": "60d5ec49f1b2c72b8c8e4f1b",
    "studentId": "60d5ec49f1b2c72b8c8e4f1a",
    "opportunityId": "60d5ec49f1b2c72b8c8e4f1c",
    "status": "applied",
    "appliedAt": "2024-02-05T10:30:00.000Z"
  }
}
```

---

## Opportunity Endpoints

### Get All Opportunities
```http
GET /opportunities
Authorization: Bearer <token>
Query Parameters: ?type=job&status=active&company=Google
```

**Response:**
```json
{
  "success": true,
  "count": 10,
  "data": [
    {
      "_id": "60d5ec49f1b2c72b8c8e4f1c",
      "title": "Software Engineer Intern",
      "company": "Google",
      "type": "internship",
      "stipend": 50000,
      "location": "Bangalore",
      "eligibility": {
        "minCGPA": 7.5,
        "courses": ["B.Tech", "M.Tech"],
        "departments": ["Computer Science"],
        "requiredSkills": ["JavaScript", "Python"]
      },
      "deadline": "2024-03-01T00:00:00.000Z",
      "description": "Looking for talented interns...",
      "status": "active",
      "createdAt": "2024-02-01T10:00:00.000Z"
    }
  ]
}
```

### Create Opportunity (Admin/Recruiter)
```http
POST /opportunities
Authorization: Bearer <token>
```

**Request Body:**
```json
{
  "title": "Software Engineer Intern",
  "company": "Google",
  "type": "internship",
  "stipend": 50000,
  "location": "Bangalore",
  "eligibility": {
    "minCGPA": 7.5,
    "courses": ["B.Tech"],
    "departments": ["Computer Science"],
    "requiredSkills": ["JavaScript"]
  },
  "deadline": "2024-03-01",
  "description": "Looking for talented interns..."
}
```

---

## Application Endpoints

### Get All Applications (Admin/Recruiter)
```http
GET /applications
Authorization: Bearer <token>
Query Parameters: ?opportunityId=xxx&status=shortlisted
```

**Response:**
```json
{
  "success": true,
  "count": 5,
  "data": [
    {
      "_id": "60d5ec49f1b2c72b8c8e4f1d",
      "studentId": {
        "name": "John Doe",
        "rollNo": "2021001",
        "cgpa": 8.5
      },
      "opportunityId": {
        "title": "Software Engineer Intern",
        "company": "Google"
      },
      "status": "shortlisted",
      "appliedAt": "2024-02-05T10:30:00.000Z"
    }
  ]
}
```

### Update Application Status
```http
PUT /applications/:id/status
Authorization: Bearer <token>
```

**Request Body:**
```json
{
  "status": "shortlisted",
  "notes": "Good profile"
}
```

### Schedule Interview
```http
POST /applications/:id/schedule-interview
Authorization: Bearer <token>
```

**Request Body:**
```json
{
  "scheduledDate": "2024-02-15T14:00:00.000Z",
  "mode": "online",
  "meetingLink": "https://meet.google.com/xxx-yyyy-zzz"
}
```

---

## Admin Endpoints

### Get Analytics
```http
GET /admin/analytics
Authorization: Bearer <token>
```

**Response:**
```json
{
  "success": true,
  "data": {
    "placementStats": {
      "totalStudents": 500,
      "placedStudents": 350,
      "placementRate": "70.00"
    },
    "departmentStats": [
      {
        "department": "Computer Science",
        "totalStudents": 200,
        "placedStudents": 150,
        "placementRate": 75
      }
    ],
    "companyStats": [
      {
        "company": "Google",
        "totalOpportunities": 5,
        "selectedStudents": 10
      }
    ]
  }
}
```

### Create Announcement
```http
POST /admin/announcements
Authorization: Bearer <token>
```

**Request Body:**
```json
{
  "title": "Placement Drive 2024",
  "message": "All students are requested to update their profiles...",
  "targetRoles": ["student"]
}
```

---

## Notification Endpoints

### Get User Notifications
```http
GET /notifications
Authorization: Bearer <token>
```

**Response:**
```json
{
  "success": true,
  "count": 10,
  "unreadCount": 3,
  "data": [
    {
      "_id": "60d5ec49f1b2c72b8c8e4f1e",
      "title": "New Opportunity: Software Engineer",
      "message": "Google is hiring...",
      "type": "opportunity",
      "isRead": false,
      "createdAt": "2024-02-05T10:00:00.000Z"
    }
  ]
}
```

### Mark as Read
```http
PUT /notifications/:id/read
Authorization: Bearer <token>
```

---

## Error Responses

All endpoints return errors in this format:

```json
{
  "success": false,
  "message": "Error description"
}
```

**Common Status Codes:**
- `200` - Success
- `201` - Created
- `400` - Bad Request
- `401` - Unauthorized
- `403` - Forbidden
- `404` - Not Found
- `500` - Server Error

---

## Rate Limiting
No rate limiting implemented yet. Consider adding in production.

## Pagination
Not implemented yet. All endpoints return full results. Consider adding for large datasets.
