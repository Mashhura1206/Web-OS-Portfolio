@echo off
echo Web-OS Portfolio Platform
echo ========================
echo.
echo 1. Backend serverni ishga tushirish...
start "Backend Server" cmd /k "cd backend && python manage.py runserver 8000"

echo 2. Frontendni browserda ochish...
timeout /t 3 >nul
start http://localhost:3000/frontend/index.html

echo.
echo ✅ Serverlar ishga tushirildi!
echo Backend: http://localhost:8000
echo Frontend: http://localhost:3000/frontend/index.html
echo Admin Panel: http://localhost:8000/admin
echo.
echo Admin login: admin / admin123
echo.
pause
