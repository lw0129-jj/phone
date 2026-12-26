@echo off
set "APP_DIR=%~dp0"
cd /d "%APP_DIR%"

where py >nul 2>&1
if %errorlevel%==0 (
  start "图片转PDF服务" /min py -m http.server 8765 --bind 127.0.0.1
) else (
  where python >nul 2>&1
  if %errorlevel%==0 (
    start "图片转PDF服务" /min python -m http.server 8765 --bind 127.0.0.1
  ) else (
    echo 电脑没有安装 Python，无法用固定网址打开。
    pause
    exit /b 1
  )
)

timeout /t 1 /nobreak >nul
powershell -NoProfile -ExecutionPolicy Bypass -Command "$f=Get-ChildItem -LiteralPath '%APP_DIR%' -Filter '*.html' | Select-Object -First 1; if ($f) { Start-Process ('http://127.0.0.1:8765/' + [uri]::EscapeDataString($f.Name)) } else { Add-Type -AssemblyName PresentationFramework; [System.Windows.MessageBox]::Show('请把 HTML 文件和这个 BAT 文件放在同一个文件夹。') }"
