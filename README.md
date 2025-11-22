# Workout Buddy - Full-Stack Application

A comprehensive fitness tracking application built with React (frontend) and Node.js/Express/MongoDB (backend). Users can browse exercises, create custom workouts, log their progress, and track their fitness journey.

## Tech Stack

### Frontend
- **React 18** - UI library
- **Vite** - Build tool
- **React Router** - Routing
- **Tailwind CSS** - Styling
- **Shadcn UI** - Component library
- **React Query** - Data fetching

### Backend
- **Node.js** - Runtime environment
- **Express.js** - Web framework
- **MongoDB Atlas** - Cloud database
- **Mongoose** - ODM for MongoDB
- **JWT** - Authentication
- **bcrypt** - Password hashing

## Project Structure

```
workout-buddy-ui/
├── backend/
│   ├── config/
│   │   └── db.js              # MongoDB connection
│   ├── controllers/
│   │   ├── authController.js  # Authentication logic
│   │   ├── exerciseController.js
│   │   ├── workoutController.js
│   │   └── progressLogController.js
│   ├── middleware/
│   │   ├── auth.js            # JWT authentication middleware
│   │   └── errorHandler.js   # Global error handler
│   ├── models/
│   │   ├── User.js
│   │   ├── Exercise.js
│   │   ├── Workout.js
│   │   └── ProgressLog.js
│   ├── routes/
│   │   ├── authRoutes.js
│   │   ├── exerciseRoutes.js
│   │   ├── workoutRoutes.js
│   │   └── progressRoutes.js
│   ├── server.js              # Express server entry point
│   └── package.json
├── src/
│   ├── components/            # React components
│   ├── context/
│   │   └── AuthContext.jsx    # Authentication context
│   ├── pages/                 # Page components
│   ├── services/
│   │   └── api.js             # API service layer
│   └── ...
├── .env.example
└── package.json
```

## Setup Instructions

### Prerequisites
- Node.js (v16 or higher)
- MongoDB Atlas account (or local MongoDB)
- npm or yarn

### Backend Setup

1. **Install backend dependencies:**
   ```bash
   cd backend
   npm install
   ```

2. **Create `.env` file in the root directory:**
   ```env
   PORT=5000
   MONGODB_URI="mongodb+srv://adminUser:Admin1234!@cluster0.dq6cqzr.mongodb.net/?appName=Cluster0"
   JWT_SECRET="change_this_secret_for_prod"
   ```

3. **Start the backend server:**
   ```bash
   # From backend directory
   npm start
   # Or with nodemon for development
   npm run dev
   ```

   Or from root directory:
   ```bash
   npm run backend:start
   # Or
   npm run backend:dev
   ```

### Frontend Setup

1. **Install frontend dependencies:**
   ```bash
   npm install
   ```

2. **Create `.env` file in the root directory (optional):**
   ```env
   VITE_API_URL=http://localhost:5000/api
   ```

3. **Start the development server:**
   ```bash
   npm run dev
   ```

The frontend will run on `http://localhost:5173` (or another port if 5173 is taken).

## Data Models

### User
- `name` (String, required)
- `email` (String, required, unique)
- `password` (String, required, hashed)
- `goals` (String, optional)
- `joinDate` (Date, auto-generated)
- `createdAt`, `updatedAt` (timestamps)

### Exercise
- `name` (String, required)
- `category` (Enum: strength, cardio, flexibility, sports)
- `difficulty` (Enum: beginner, intermediate, advanced)
- `description` (String)
- `targetMuscles` (Array of Strings)
- `equipment` (Array of Strings)
- `instructions` (Array of Strings)
- `sets` (Number, optional)
- `reps` (Number, optional)
- `duration` (Number, minutes)
- `caloriesBurned` (Number)
- `createdBy` (ObjectId, reference to User, null for system exercises)
- `createdAt`, `updatedAt` (timestamps)

### Workout
- `name` (String, required)
- `category` (Enum: strength, cardio, flexibility, sports)
- `difficulty` (Enum: beginner, intermediate, advanced)
- `description` (String)
- `duration` (Number, minutes)
- `caloriesBurned` (Number)
- `exercises` (Array of ObjectIds, references to Exercise)
- `createdBy` (ObjectId, reference to User, required)
- `createdAt`, `updatedAt` (timestamps)

### ProgressLog
- `userId` (ObjectId, reference to User, required)
- `workoutId` (ObjectId, reference to Workout, optional)
- `workoutName` (String, required)
- `date` (Date, required)
- `duration` (Number, minutes)
- `caloriesBurned` (Number)
- `notes` (String)
- `completed` (Boolean, default: true)
- `createdAt`, `updatedAt` (timestamps)

## API Endpoints

### Authentication

#### POST `/api/auth/register`
Register a new user.

**Request Body:**
```json
{
  "name": "John Doe",
  "email": "john@example.com",
  "password": "Password123",
  "goals": "Build muscle and increase strength"
}
```

**Response:**
```json
{
  "success": true,
  "message": "User registered successfully",
  "data": {
    "token": "jwt_token_here",
    "user": {
      "id": "user_id",
      "name": "John Doe",
      "email": "john@example.com",
      "goals": "Build muscle and increase strength",
      "joinDate": "2024-01-01T00:00:00.000Z"
    }
  }
}
```

#### POST `/api/auth/login`
Login with email and password.

**Request Body:**
```json
{
  "email": "john@example.com",
  "password": "Password123"
}
```

**Response:** Same as register response.

#### GET `/api/auth/me`
Get current authenticated user (requires JWT token).

**Headers:**
```
Authorization: Bearer <token>
```

**Response:**
```json
{
  "success": true,
  "data": {
    "user": {
      "id": "user_id",
      "name": "John Doe",
      "email": "john@example.com",
      "goals": "Build muscle and increase strength",
      "joinDate": "2024-01-01T00:00:00.000Z"
    }
  }
}
```

### Exercises

#### GET `/api/exercises`
Get all exercises (public).

**Response:**
```json
{
  "success": true,
  "count": 25,
  "data": [...]
}
```

#### GET `/api/exercises/:id`
Get single exercise by ID (public).

#### POST `/api/exercises`
Create new exercise (requires authentication).

**Request Body:**
```json
{
  "name": "Custom Squat",
  "category": "strength",
  "difficulty": "beginner",
  "description": "A custom squat variation",
  "targetMuscles": ["Quadriceps", "Glutes"],
  "equipment": ["None"],
  "instructions": ["Stand with feet shoulder-width apart", "Lower down..."],
  "sets": 3,
  "reps": 12,
  "duration": 10,
  "caloriesBurned": 100
}
```

#### PUT `/api/exercises/:id`
Update exercise (requires authentication, owner only).

#### DELETE `/api/exercises/:id`
Delete exercise (requires authentication, owner only).

### Workouts

#### GET `/api/workouts`
Get all workouts (public).

#### GET `/api/workouts/:id`
Get single workout by ID (public).

#### POST `/api/workouts`
Create new workout (requires authentication).

**Request Body:**
```json
{
  "name": "Upper Body Blast",
  "category": "strength",
  "difficulty": "intermediate",
  "description": "Intense upper body workout",
  "duration": 45,
  "caloriesBurned": 350,
  "exercises": ["exercise_id_1", "exercise_id_2"]
}
```

#### PUT `/api/workouts/:id`
Update workout (requires authentication, owner only).

#### DELETE `/api/workouts/:id`
Delete workout (requires authentication, owner only).

### Progress Logs

#### GET `/api/progress`
Get all progress logs for current user (requires authentication).

#### GET `/api/progress/:id`
Get single progress log (requires authentication, owner only).

#### POST `/api/progress`
Create new progress log (requires authentication).

**Request Body:**
```json
{
  "workoutId": "workout_id_optional",
  "workoutName": "Morning Upper Body Session",
  "date": "2024-01-01T00:00:00.000Z",
  "duration": 45,
  "caloriesBurned": 350,
  "notes": "Great workout!",
  "completed": true
}
```

#### PUT `/api/progress/:id`
Update progress log (requires authentication, owner only).

#### DELETE `/api/progress/:id`
Delete progress log (requires authentication, owner only).

#### GET `/api/progress/stats`
Get user statistics (requires authentication).

**Response:**
```json
{
  "success": true,
  "data": {
    "totalWorkouts": 10,
    "totalMinutes": 450,
    "totalCalories": 3500,
    "averageCaloriesPerWorkout": 350
  }
}
```

## Authentication

The application uses JWT (JSON Web Tokens) for authentication:

1. **Registration/Login:** User provides credentials, server returns a JWT token.
2. **Token Storage:** Frontend stores the token in `localStorage`.
3. **Protected Routes:** Frontend includes the token in the `Authorization: Bearer <token>` header for protected API calls.
4. **Token Verification:** Backend middleware verifies the token and extracts user information.

## Features

- ✅ User registration and authentication
- ✅ Browse exercise library
- ✅ Create custom exercises
- ✅ Browse workout plans
- ✅ Create custom workouts
- ✅ Log workout sessions
- ✅ Track progress and statistics
- ✅ View workout and exercise details
- ✅ Responsive design

## Development

### Running Both Frontend and Backend

1. **Terminal 1 - Backend:**
   ```bash
   npm run backend:dev
   ```

2. **Terminal 2 - Frontend:**
   ```bash
   npm run dev
   ```

### Environment Variables

Make sure to set up your `.env` file with:
- `MONGODB_URI` - MongoDB Atlas connection string
- `JWT_SECRET` - Secret key for JWT signing
- `PORT` - Backend server port (default: 5000)

## Deployment Notes

- Change `JWT_SECRET` to a strong, random string in production
- Use environment variables for all sensitive configuration
- Ensure CORS is properly configured for your frontend domain
- Set up proper error logging and monitoring
- Use HTTPS in production

## Deployment

This application can be deployed to:
- **Backend**: Render (free tier available)
- **Frontend**: Vercel (free tier available)

See [DEPLOYMENT.md](./DEPLOYMENT.md) for detailed deployment instructions.

### Quick Deploy

1. **Backend to Render**:
   - Connect GitHub repo
   - Set build command: `cd backend && npm install`
   - Set start command: `cd backend && npm start`
   - Add environment variables (see DEPLOYMENT.md)

2. **Frontend to Vercel**:
   - Import GitHub repo
   - Framework: Vite
   - Add `VITE_API_URL` environment variable pointing to your Render backend

See [DEPLOY_CHECKLIST.md](./DEPLOY_CHECKLIST.md) for a step-by-step checklist.

## License

This project is for educational purposes (CSC443 - Fall 2025).

