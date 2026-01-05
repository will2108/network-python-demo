@echo off
echo ====================================
echo 正在启动 Flask 应用...
echo ====================================
echo.

REM 切换到脚本所在目录
cd /d "%~dp0"

REM 激活虚拟环境
call venv\Scripts\activate.bat

echo.
echo 虚拟环境已启动！
echo.
echo 正在运行 app.py...
echo ====================================
echo.

REM 运行 Flask 应用
python app.py

echo.
echo ====================================
echo Flask 应用已停止
echo ====================================
pause
