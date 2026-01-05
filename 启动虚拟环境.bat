@echo off
echo ====================================
echo 正在启动虚拟环境...
echo ====================================
echo.
cd /d "%~dp0"
call venv\Scripts\activate.bat
echo.
echo ====================================
echo 虚拟环境已启动！
echo 命令提示符前面应该会显示 (venv)
echo ====================================
echo.
cmd /k
