@echo off
chcp 65001 >nul
title Antigravity 新会话中文标题补丁
echo 正在写入 Antigravity 新会话默认中文标题补丁...
echo.
python "%~dp0src\apply_patch.py" --apply
echo.
echo 处理完成。请重启 Antigravity 客户端，新创建的会话将默认使用简体中文标题。
pause
