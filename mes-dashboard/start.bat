@echo off
cd /d "%~dp0"
if not exist connection.local.json (
 copy connection.example.json connection.local.json >nul
 echo Enter existing MES connection details and restart.
 notepad connection.local.json
 exit /b 1
)
where python >nul 2>&1
if errorlevel 1 (
 echo Python is required.
 pause
 exit /b 1
)
python -c "import streamlit,pandas,plotly" >nul 2>&1
if errorlevel 1 (
 python -m pip install -r requirements.txt
 if errorlevel 1 (
  pause
  exit /b 1
 )
)
python -m streamlit run app.py --server.address 127.0.0.1 --server.port 8501
pause
