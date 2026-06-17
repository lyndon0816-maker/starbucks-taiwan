# Git & GitHub Upload Automation Helper for Starbucks Taiwan Website
# This script will guide you through initializing git and pushing to GitHub.

Clear-Host
Write-Host "========================================================" -ForegroundColor Green
Write-Host "     星巴克專案 GitHub 自動上傳小助手 (deploy.ps1)     " -ForegroundColor Green
Write-Host "========================================================" -ForegroundColor Green
Write-Host ""

# 1. Check if git is installed
$gitCheck = Get-Command git -ErrorAction SilentlyContinue
if (-not $gitCheck) {
    Write-Host "[❌ 錯誤] 您的系統中尚未安裝 Git，或未將其加入環境變數。" -ForegroundColor Red
    Write-Host "請依照以下步驟安裝 Git：" -ForegroundColor Yellow
    Write-Host "1. 前往官方網站下載並安裝： https://git-scm.com/download/win" -ForegroundColor White
    Write-Host "2. 安裝完成後，請重新開啟此終端機，並再次執行本腳本。" -ForegroundColor White
    Write-Host ""
    Read-Host "按任意鍵結束腳本..."
    exit
}

Write-Host "[✓] 偵測到 Git 已成功安裝！" -ForegroundColor Green
Write-Host ""

# 2. Get GitHub Repository URL
Write-Host "請輸入您的 GitHub Repository 網址 (例如: https://github.com/您的帳號/專案名稱.git)：" -ForegroundColor Cyan
$repoUrl = Read-Host "👉 網址"
$repoUrl = $repoUrl.Trim()

if ([string]::IsNullOrEmpty($repoUrl)) {
    Write-Host "[❌ 錯誤] 網址不能為空！" -ForegroundColor Red
    Read-Host "按任意鍵結束腳本..."
    exit
}

Write-Host ""
Write-Host "開始執行上傳步驟..." -ForegroundColor Cyan

# Initialize git repository if not done
if (-not (Test-Path .git)) {
    Write-Host "> 正在初始化 Git 數據庫 (git init)..." -ForegroundColor White
    git init
}

# Add files
Write-Host "> 正在暫存檔案 (git add)..." -ForegroundColor White
git add .

# Commit files
Write-Host "> 正在建立提交存檔 (git commit)..." -ForegroundColor White
git commit -m "initial commit: starbucks taiwan website"

# Rename branch to main
Write-Host "> 正在切換預設分支為 main (git branch -M main)..." -ForegroundColor White
git branch -M main

# Link remote
Write-Host "> 正在連結您的 GitHub 遠端倉庫..." -ForegroundColor White
# Remove origin if already exists
git remote remove origin 2>$null
git remote add origin $repoUrl

# Push code
Write-Host ""
Write-Host "> 正在將程式碼推送到 GitHub (git push -u origin main)..." -ForegroundColor Yellow
Write-Host "※ 注意：如果是第一次推送，系統可能會彈出 GitHub 登入視窗要求您驗證身分。" -ForegroundColor Gray
Write-Host ""

git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "========================================================" -ForegroundColor Green
    Write-Host "🎉 恭喜！專案已成功上傳至 GitHub！" -ForegroundColor Green
    Write-Host "========================================================" -ForegroundColor Green
} else {
    Write-Host ""
    Write-Host "[❌ 推送失敗] 請檢查您的網路連線、權限設定或是否已登入 GitHub。" -ForegroundColor Red
}

Write-Host ""
Read-Host "按下 Enter 鍵結束本視窗..."
