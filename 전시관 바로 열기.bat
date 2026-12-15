@echo off
chcp 65001 >nul
title 경상국립대학교 3D 온라인 전시관
cd /d "%~dp0"
set "PATH=C:\Program Files\nodejs;%PATH%"

echo.
echo  경상국립대학교 3D 온라인 전시관을 여는 중입니다...
echo.

:: 이미 5173 포트가 열려있는지 확인
netstat -ano | findstr ":5173" | findstr "LISTENING" >nul
if %errorlevel%==0 (
    echo  서버가 이미 실행 중입니다. 브라우저를 엽니다!
    start "" "http://localhost:5173/"
    exit /b
)

:: 서버가 꺼져 있으면 새로 실행 후 브라우저 열기
echo  서버를 시작합니다. 잠시만 기다려 주세요...
start "" cmd /c "timeout /t 3 /nobreak >nul & start http://localhost:5173/"
call npm run dev
pause >nul
