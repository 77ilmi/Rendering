@echo off
chcp 65001 >nul
title 경상국립대학교 3D 온라인 전시관
echo.
echo  ==========================================
echo    경상국립대학교 3D 온라인 전시관
echo    GNU AI Design Online Gallery
echo  ==========================================
echo.
echo  서버를 시작합니다. 잠시만 기다려 주세요...
echo.

cd /d "%~dp0"
set "PATH=C:\Program Files\nodejs;%PATH%"

:: 3초 후 브라우저 자동 열기
start "" cmd /c "timeout /t 3 /nobreak >nul & start http://localhost:5173"

:: Vite 개발 서버 실행
call npm run dev

echo.
echo  서버가 종료되었습니다. 아무 키나 누르면 창이 닫힙니다.
pause >nul
ㅅ;