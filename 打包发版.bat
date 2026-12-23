@echo off
chcp 936 >nul
title 打包并发布站点
cd /d "%~dp0"
if exist "site.zip" del "site.zip"
powershell -NoProfile -ExecutionPolicy Bypass -Command "Compress-Archive -Path 'index.html','app','guide.html' -DestinationPath 'site.zip' -Force"
if not exist "site.zip" (
  echo [失败] 没有生成 site.zip，请检查 index.html、app 文件夹、guide.html 是否都在。
  pause
  exit /b
)
echo.
echo [成功] 已生成 site.zip
echo.
echo 接下来三步：
echo   1. 浏览器会打开你的 Netlify 项目页（已登录状态）
echo   2. 点页面中间的 "Drop files to deploy"，选本目录下的 site.zip
echo   3. 等十几秒自动上线，网址不变：https://qsntnc.netlify.app
echo.
start "" "https://app.netlify.com/projects/qsntnc"
explorer /select,"%~dp0site.zip"
pause
