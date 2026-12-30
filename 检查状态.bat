@echo off
chcp 65001 >nul
title Antigravity 补丁状态检查
python "%~dp0src\apply_patch.py" --status
echo.
pause
