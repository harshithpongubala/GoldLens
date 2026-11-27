@echo off
title GoldLens — Commodity Derivatives Intelligence Platform
cd /d "%~dp0"

set "PYTHON_EXE=python.exe"
where python.exe >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    if exist "c:\Users\rahul\anaconda3\python.exe" (
        set "PYTHON_EXE=c:\Users\rahul\anaconda3\python.exe"
    ) else (
        echo [ERROR] Python not found. Please install Python 3.10+.
        pause
        exit /b 1
    )
)

"%PYTHON_EXE%" "%~dp0launcher.py"
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo [ERROR] Launcher encountered an issue.
    pause
) else (
    ping 127.0.0.1 -n 3 >nul
)
