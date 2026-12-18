@echo off
setlocal
cd /d "%~dp0"

if not exist ".venv\Scripts\python.exe" (
    echo Creating the virtual environment, one moment...
    python -m venv .venv
    if errorlevel 1 goto :failed
)

call ".venv\Scripts\activate.bat"
if errorlevel 1 goto :failed

pip install --quiet --upgrade pip
pip install --quiet -r requirements.txt
if errorlevel 1 goto :failed

if not exist ".env" (
    echo.
    echo No .env file found - copying .env.example to .env.
    echo Open .env in Notepad and fill in your real values, then run this again.
    copy /y ".env.example" ".env" >nul
    pause
    exit /b 0
)

echo Starting the skim bot on http://localhost:8000 ...
python main.py
pause
exit /b 0

:failed
echo.
echo Something went wrong above. Read the last few lines.
pause
exit /b 1
