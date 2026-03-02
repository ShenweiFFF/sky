@echo off
echo 正在查找占用8080端口的进程...
for /f "tokens=5" %%a in ('netstat -ano ^| findstr :8080 ^| findstr LISTENING') do (
    echo 找到进程ID: %%a
    taskkill /F /PID %%a
    echo 已停止进程 %%a
)
echo 完成！
pause

