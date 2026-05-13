@echo off
setlocal enabledelayedexpansion

echo ========================================
echo   🚀 洛克王国攻略站 一键部署工具
echo ========================================

:: 检查 git 是否安装
git --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] 未检测到 Git，请先安装 Git！
    pause
    exit /b
)

echo [1/3] 正在保存本地更改...
git add .
set /p msg="请输入本次更新说明 (直接回车使用默认说明): "
if "!msg!"=="" set msg="Auto deploy at %date% %time%"
git commit -m "!msg!"

echo [2/3] 正在同步到 GitHub...
echo (如果是第一次运行，可能需要弹出浏览器登录)
git push -u origin main

if %errorlevel% neq 0 (
    echo.
    echo [❌] 部署失败！请检查以下原因：
    echo 1. 网络是否通畅
    echo 2. 是否已经在 GitHub 上创建了仓库 "roco-guide"
    echo 3. 远程地址是否正确
) else (
    echo.
    echo [✅] 部署成功！
    echo 你的网站地址通常是: https://zchu0318-netizen.github.io/roco-guide/
    echo (注意：GitHub Pages 开启后可能需要几分钟生效)
)

echo ========================================
pause
