@echo off
setlocal
cd /d "%~dp0" || exit /b 1
if exist ".venv\Scripts\python.exe" goto dependencies
py -3.11 -V >nul 2>&1
if errorlevel 1 goto use_uv
py -3.11 -m venv .venv || goto failed
goto dependencies

:use_uv
where uv >nul 2>&1 || goto need_python
uv venv --seed --python 3.11 .venv || goto failed

:dependencies
if not exist ".venv\pcb-requirements.lock" goto install
fc /b requirements.lock.txt ".venv\pcb-requirements.lock" >nul
if not errorlevel 1 goto serve

:install
".venv\Scripts\python.exe" -m pip install -r requirements.lock.txt || goto failed
".venv\Scripts\python.exe" -m pip check || goto failed
copy /y requirements.lock.txt ".venv\pcb-requirements.lock" >nul || goto failed

:serve
rem 关闭旧的本地 8000 端口进程，避免新代码被旧服务占用
for /f "tokens=5" %%P in ('netstat -ano ^| findstr /R /C:"127.0.0.1:8000 .*LISTENING"') do taskkill /PID %%P /F >nul 2>&1
timeout /t 1 /nobreak >nul
".venv\Scripts\python.exe" app.py
if errorlevel 1 goto failed
exit /b 0

:need_python
echo Install 64-bit Python 3.11 with the Python Launcher, or install uv.
:failed
echo Startup stopped. See the message above.
pause
exit /b 1
