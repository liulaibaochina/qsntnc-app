@echo off
chcp 936 >nul
title 计算文件校验值 SHA256
if "%~1"=="" (
  echo.
  echo   用法：把 APK 或 EXE 文件直接拖到这个 bat 图标上
  echo         松手后会自动算出 SHA256 和文件大小
  echo.
  echo   （也可以把整个文件夹里的文件一个一个拖过来）
  echo.
  pause
  exit /b
)
echo.
echo ============================================
echo   文件： %~nx1
for %%A in ("%~1") do echo   大小： %%~zA 字节
echo ============================================
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$h=(Get-FileHash -LiteralPath '%~1' -Algorithm SHA256).Hash; Write-Host 'SHA256：' -NoNewline; Write-Host $h -ForegroundColor Green; Set-Clipboard -Value $h; Write-Host ''; Write-Host '（已自动复制到剪贴板）' -ForegroundColor Cyan"
echo.
echo 把上面这一长串填到 index.html 里对应的：
echo   安卓包 -^> apkSha
echo   电脑包 -^> exeSha
echo.
pause
