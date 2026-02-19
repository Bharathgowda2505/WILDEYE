# Wild Eye - AI Animal Detection System

A full-stack application for real-time animal detection using YOLO (You Only Look Once) deep learning model.

## Features

- 🎯 Real-time animal detection using YOLO
- 📹 Camera stream management
- 📊 Detection statistics and analytics
- 🔐 User authentication and authorization
- 🌙 Dark mode support
- 💬 AI-powered chatbot for detection insights
- 📸 Image and video upload for detection

## Tech Stack

### Backend
- Flask (Python web framework)
- MySQL (Database)
- YOLO/Ultralytics (Object detection)
- OpenCV (Computer vision)
- JWT (Authentication)

### Frontend
- React 18
- Vite (Build tool)
- Tailwind CSS (Styling)
- React Router (Routing)
- Axios (HTTP client)

## Prerequisites

- Python 3.8+
- Node.js 16+
- MySQL 5.7+ or MariaDB
- npm or yarn

## Setup Instructions

### 1. Database Setup

**Quick Setup (Recommended):**

Run the automated setup script:
```bash
setup_database.bat
```

This will:
- Install required packages (`mysql-connector-python`)
- Create the database `wild_eye_db` if it doesn't exist
- Create all necessary tables (users, cameras, detections, settings)
- Verify the setup

**Manual Setup:**

1. Create a MySQL database:
```sql
CREATE DATABASE wild_eye_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

2. Configure environment variables (create `backend/.env`):
```env
MYSQL_HOST=localhost
MYSQL_USER=root
MYSQL_PASSWORD=your_password
MYSQL_DB=wild_eye_db
```

3. Run the setup script:
```bash
cd backend
python setup_database.py
```

Or use the SQL schema file:
```bash
mysql -u root -p < backend/database_schema.sql
```

**Verify Database:**
```bash
test_database.bat
```

For detailed database setup instructions, see [DATABASE_SETUP.md](DATABASE_SETUP.md).

### 2. Backend Setup

```bash
cd backend

# Create virtual environment (if not exists)
python -m venv venv

# Activate virtual environment
# Windows:
venv\Scripts\activate
# Linux/Mac:
source venv/bin/activate

# Install dependencies
pip install -r requirements.txt

# Run the server
python app.py
```

The backend will run on `http://localhost:5000`

### 3. Frontend Setup

```bash
cd frontend

# Install dependencies
npm install

# Run development server
npm run dev
```

The frontend will run on `http://localhost:5173`

## Configuration

### Backend Environment Variables

Create a `.env` file in the `backend` directory (optional):

```env
SECRET_KEY=your-secret-key
JWT_SECRET_KEY=your-jwt-secret-key
MYSQL_HOST=localhost
MYSQL_USER=root
MYSQL_PASSWORD=your-password
MYSQL_DB=wild_eye_db
```

### YOLO Model

The application will use the trained model from `runs/detect/train6/weights/best.pt` if available.
Otherwise, it will download the default YOLOv8n model automatically.

## Usage

1. Start the MySQL database
2. Start the backend server (`python backend/app.py`)
3. Start the frontend server (`npm run dev` in frontend directory)
4. Open `http://localhost:5173` in your browser
5. Create an account or login
6. Start using the Wild Eye system!

## API Endpoints

- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user
- `GET /api/auth/me` - Get current user
- `GET /api/cameras` - Get all cameras
- `POST /api/cameras` - Add new camera
- `GET /api/detections` - Get detections
- `GET /api/detections/stats` - Get detection statistics
- `POST /api/upload/image` - Upload image for detection
- `POST /api/upload/video` - Upload video for detection
- `GET /api/settings` - Get user settings
- `PUT /api/settings` - Update user settings
- `POST /api/chatbot/query` - Query AI chatbot

## Project Structure

```
.
├── backend/
│   ├── app.py                 # Main Flask application
│   ├── models/                # Database models
│   ├── routes/                # API routes
│   ├── detection/             # YOLO detection module
│   ├── static/                # Static files (uploads, detections)
│   └── requirements.txt       # Python dependencies
├── frontend/
│   ├── src/
│   │   ├── components/        # React components
│   │   ├── context/           # React contexts
│   │   ├── pages/             # Page components
│   │   ├── App.jsx            # Main app component
│   │   └── main.jsx           # Entry point
│   ├── package.json           # Node dependencies
│   └── vite.config.js         # Vite configuration
└── runs/                      # YOLO training results
```

## License

This project is for educational purposes.


