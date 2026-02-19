# Database Setup Guide for Wild Eye

This guide will help you set up the MySQL database for the Wild Eye application.

## Prerequisites

1. **MySQL Server** must be installed and running on your system
   - Download from: https://dev.mysql.com/downloads/mysql/
   - Or use XAMPP/WAMP which includes MySQL

2. **Python packages** (will be installed automatically):
   - `mysql-connector-python`
   - `python-dotenv`

## Quick Setup (Windows)

1. **Run the setup script:**
   ```bash
   setup_database.bat
   ```

   This will:
   - Install required Python packages
   - Create the database `wild_eye_db` if it doesn't exist
   - Create all necessary tables (users, cameras, detections, settings)
   - Verify the setup

## Manual Setup

### Step 1: Create Database

Open MySQL command line or MySQL Workbench and run:

```sql
CREATE DATABASE IF NOT EXISTS wild_eye_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

### Step 2: Configure Environment Variables

Create a `.env` file in the `backend` folder (or set environment variables):

```env
MYSQL_HOST=localhost
MYSQL_USER=root
MYSQL_PASSWORD=your_password_here
MYSQL_DB=wild_eye_db
```

### Step 3: Run Setup Script

```bash
cd backend
python setup_database.py
```

Or use the SQL schema file:

```bash
mysql -u root -p < backend/database_schema.sql
```

## Database Schema

The database includes the following tables:

### 1. `users`
- Stores user accounts (currently not used, but available for future features)

### 2. `cameras`
- Stores camera configurations
- Fields: id, camera_name, location, stream_url, status, created_at

### 3. `detections`
- **Main table for storing all animal detections**
- Fields: id, camera_id, animal_name, confidence, image_path, timestamp
- Indexed for fast queries on timestamp, animal_name, and camera_id
- Stores detections from:
  - Image uploads
  - Video uploads
  - Live camera feeds
  - Webcam detection

### 4. `settings`
- Stores user preferences (dark mode, alarm settings, API keys)

## Verifying Database Setup

After setup, you can verify by:

1. **Check database connection:**
   ```bash
   python backend/setup_database.py
   ```
   Should show: `✓ Database verified`

2. **Check via API:**
   - Start the backend server
   - Visit: `http://localhost:5000/api/health`
   - Should show: `"mysql_available": true`

3. **Check tables:**
   ```sql
   USE wild_eye_db;
   SHOW TABLES;
   SELECT COUNT(*) FROM detections;
   ```

## Troubleshooting

### Error: "Access denied for user"
- Check your MySQL username and password in `.env` file
- Make sure MySQL is running

### Error: "Can't connect to MySQL server"
- Make sure MySQL server is running
- Check if MySQL is running on the default port (3306)
- Verify the host in `.env` is correct

### Error: "Database doesn't exist"
- Run the setup script again: `setup_database.bat`
- Or manually create: `CREATE DATABASE wild_eye_db;`

### Tables not created
- Check MySQL user has CREATE privileges
- Run the setup script again
- Check for error messages in the console

## Testing Database

After setup, test by:

1. **Upload an image** through the frontend
2. **Check detections table:**
   ```sql
   SELECT * FROM detections ORDER BY timestamp DESC LIMIT 10;
   ```

3. **Check statistics:**
   - Visit the Statistics tab in the frontend
   - Should show detection counts

4. **Check detection history:**
   - Visit the Detections History tab
   - Should show all saved detections

## Notes

- The database is **optional** - the app will work without it, but detections won't be saved
- All detections are automatically saved when:
  - Images are uploaded
  - Videos are uploaded
  - Live camera detects animals
  - Webcam detects animals
- Statistics are calculated from the database
- Detection history is loaded from the database

