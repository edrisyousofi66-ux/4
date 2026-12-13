@echo off
setlocal
cd /d "%~dp0.."
where flutter >nul 2>nul
if errorlevel 1 (echo ERROR: Flutter is not installed or not on PATH.& exit /b 1)
if not exist android (flutter create --platforms=android --org com.ratenow --project-name rate_now .)
if errorlevel 1 exit /b 1
flutter pub get
if errorlevel 1 exit /b 1
echo Android project bootstrapped. Configure Firebase with FlutterFire CLI before enabling cloud features.
