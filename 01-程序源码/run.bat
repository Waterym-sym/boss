@echo off
REM 激活虚拟环境（如有）
REM call .venv\Scripts\activate

REM 启动 Flask 服务，并保留窗口
start cmd /k "python app.py"
REM 等待3秒
timeout /t 3 >nul
REM 自动打开浏览器
start http://127.0.0.1:8080