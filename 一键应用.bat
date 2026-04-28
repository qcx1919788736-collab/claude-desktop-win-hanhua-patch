@echo off
setlocal
cd /d %~dp0

net session >nul 2>&1
if errorlevel 1 (
    echo 正在请求管理员权限...
    powershell -NoLogo -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

echo ========================================
echo Claude Desktop 1.4758.0.0 汉化一键应用
echo 包含：备份 ^> 应用 ^> 自动校验
echo ========================================
echo.
powershell -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\apply_localization.ps1"
set "EXITCODE=%errorlevel%"
echo.
pause
exit /b %EXITCODE%
