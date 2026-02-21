# Web-OS Portfolio Platform

An interactive, Windows 11-inspired portfolio platform built with React + Vite frontend and Django REST Framework backend.

## 🚀 Features

### Frontend
- **Interactive OS Simulation**: Windows 11/MacOS-like interface with draggable, resizable windows
- **8 Built-in Applications**:
  - 📁 Projects Explorer - Showcase your projects with categories, likes, and comments
  - 🌐 Browser - Embedded web browser
  - 📝 Notepad - Simple text editor
  - ⌨️ Terminal - Command-line interface
  - 🖼️ Gallery - Display certificates and achievements
  - 🧮 Calculator - Functional calculator
  - ⚙️ Settings - System configuration
  - 🗑️ Trash - Manage deleted projects (admin only)
- **Modern UI/UX**: Glassmorphism, smooth animations, dark mode support
- **State Management**: Zustand for efficient state handling
- **Responsive Design**: Optimized for desktop (mobile banner recommended)

### Backend
- **RESTful API**: Django REST Framework with comprehensive endpoints
- **Authentication**: JWT-based authentication
- **Database Models**:
  - Projects with soft delete (trash functionality)
  - Certificates for Gallery app
  - User profiles with social links
  - Skills, Comments, Likes
  - System settings
- **Admin Interface**: Enhanced Django admin for content management
- **Rate Limiting**: IP-based rate limiting for comments/likes
- **File Uploads**: Support for images and documents

## 📋 Prerequisites

- **Node.js** 18+ (for frontend)
- **Python** 3.9+ (for backend)
- **PostgreSQL** (optional, SQLite fallback available)
- **Redis** (optional, in-memory cache fallback available)

## 🛠️ Installation

### Backend Setup

```bash
cd backend

# Create virtual environment
python -m venv venv

# Activate virtual environment
# Windows:
venv\Scripts\activate
# Linux/Mac:
source venv/bin/activate

# Install dependencies
pip install -r requirements.txt

# Create .env file (copy from .env.example)
copy .env.example .env  # Windows
# OR
cp .env.example .env    # Linux/Mac

# Edit .env and set your SECRET_KEY and other settings

# Run migrations
python manage.py makemigrations
python manage.py migrate

# Create superuser (admin)
python manage.py createsuperuser

# Run development server
python manage.py runserver
```

Backend will be available at `http://localhost:8000`

### Frontend Setup

```bash
cd frontend

# Install dependencies
npm install

# Create .env file (copy from .env.example)
copy .env.example .env  # Windows
# OR
cp .env.example .env    # Linux/Mac

# Run development server
npm run dev
```

Frontend will be available at `http://localhost:5173`

## 🔧 Configuration

### Backend Environment Variables

Create `backend/.env`:

```env
SECRET_KEY=your-secret-key-here
DEBUG=True
ALLOWED_HOSTS=localhost,127.0.0.1

# CORS (comma-separated)
CORS_ALLOWED_ORIGINS=http://localhost:5173,http://localhost:3000

# Database (optional - defaults to SQLite)
DATABASE_URL=postgresql://username:password@localhost:5432/webos_db

# Redis (optional - defaults to in-memory cache)
REDIS_URL=redis://localhost:6379/0
```

### Frontend Environment Variables

Create `frontend/.env`:

```env
VITE_API_BASE_URL=http://localhost:8000
VITE_API_TIMEOUT=10000
VITE_ENABLE_ANIMATIONS=true
```

## 📁 Project Structure

```
Web-OS/
├── backend/
│   ├── backend/          # Django project settings
│   ├── portfolio/        # Main app
│   │   ├── models.py     # Database models
│   │   ├── views.py      # API views
│   │   ├── serializers.py # DRF serializers
│   │   ├── admin.py      # Admin configuration
│   │   └── urls.py       # URL routing
│   ├── media/            # Uploaded files
│   ├── manage.py
│   └── requirements.txt
│
└── frontend/
    ├── src/
    │   ├── api/          # API client layer
    │   ├── components/   # React components
    │   │   ├── Apps/     # Application components
    │   │   ├── Desktop/  # Desktop component
    │   │   ├── Taskbar/  # Taskbar component
    │   │   └── Window/   # Window system
    │   ├── store/        # Zustand stores
    │   ├── utils/        # Utility functions
    │   ├── App.jsx       # Main app component
    │   └── main.jsx      # Entry point
    ├── index.html
    ├── package.json
    └── vite.config.js
```

## 🎯 API Endpoints

### Public Endpoints
- `GET /api/projects/` - List all projects
- `GET /api/projects/{id}/` - Get project details
- `POST /api/projects/{id}/like/` - Like a project
- `POST /api/projects/{id}/comment/` - Comment on project
- `GET /api/profile/public/` - Get public profile
- `GET /api/skills/` - List skills
- `GET /api/certificates/` - List certificates
- `GET /api/settings/public/` - Get public settings
- `GET /api/stats/` - Get site statistics
- `POST /api/login/` - User login

### Admin Endpoints (Authentication Required)
- `POST /api/projects/` - Create project
- `PATCH /api/projects/{id}/` - Update project
- `DELETE /api/projects/{id}/` - Delete project
- `POST /api/projects/{id}/trash/` - Move to trash
- `POST /api/projects/{id}/restore/` - Restore from trash
- `GET /api/projects/trash_list/` - List deleted projects
- `POST /api/certificates/` - Create certificate
- `DELETE /api/certificates/{id}/` - Delete certificate

## 🎨 Customization

### Changing Wallpaper
1. Admin: Use Settings app or Django admin
2. Default wallpapers in `frontend/src/utils/constants.js`

### Adding New Applications
1. Create component in `frontend/src/components/Apps/`
2. Add to `APP_CONFIG` in `frontend/src/utils/constants.js`
3. Add icon to Desktop in `frontend/src/components/Desktop/Desktop.jsx`

### Styling
- Tailwind CSS configuration: `frontend/tailwind.config.js`
- Custom styles: `frontend/src/index.css`
- Component-specific styles: Use Tailwind classes

## 🚀 Deployment

### Backend (Django)

```bash
# Install production dependencies
pip install gunicorn whitenoise

# Collect static files
python manage.py collectstatic

# Run with Gunicorn
gunicorn backend.wsgi:application --bind 0.0.0.0:8000
```

### Frontend (Vite)

```bash
# Build for production
npm run build

# Preview production build
npm run preview

# Deploy dist/ folder to your hosting service
```

### Docker (Optional)

```bash
# Build and run with Docker Compose
docker-compose up -d
```

## 🔐 Security

- JWT authentication for admin operations
- IP-based rate limiting for comments/likes
- CORS configuration for frontend
- Environment variables for sensitive data
- File upload validation
- SQL injection protection (Django ORM)

## 📝 License

MIT License - feel free to use this project for your portfolio!

## 👨‍💻 Author

Your Name - [GitHub](https://github.com/yourusername) | [LinkedIn](https://linkedin.com/in/yourprofile)

## 🙏 Acknowledgments

- React + Vite for frontend framework
- Django REST Framework for backend API
- Zustand for state management
- Tailwind CSS for styling
- Lucide React for icons

---

**Note**: This is a portfolio platform. Customize it to showcase your own projects and achievements!
