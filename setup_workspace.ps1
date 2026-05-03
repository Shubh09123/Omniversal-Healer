Write-Host "==================================================" -ForegroundColor Cyan
Write-Host "       AUTONOMOUS SYSTEM ENGINEER OVERRIDE       " -ForegroundColor Cyan
Write-Host "==================================================" -ForegroundColor Cyan
Write-Host "Starting full environment re-sync..." -ForegroundColor Yellow

$WorkspaceRoot = "C:\Users\asus\h.helar"
$BackendDir = "$WorkspaceRoot\emergent-project\backend"
$FrontendDir = "$WorkspaceRoot\emergent-project\frontend"
$VenvDir = "$WorkspaceRoot\.venv"
$PythonExe = "$VenvDir\Scripts\python.exe"

# 1. Environment Takeover
Write-Host "`n[1/5] Rebuilding Virtual Environment..." -ForegroundColor Yellow
if (Test-Path $VenvDir) {
    Write-Host "Removing corrupted .venv..." -ForegroundColor Gray
    Remove-Item -Recurse -Force $VenvDir
}
python -m venv $VenvDir
Write-Host ".venv created successfully." -ForegroundColor Green

# 2. Clean Install (Backend)
Write-Host "`n[2/5] Installing Backend Dependencies..." -ForegroundColor Yellow
& $PythonExe -m pip install --upgrade pip
& $PythonExe -m pip install python-dotenv groq uvicorn fastapi pydantic razorpay
Write-Host "Backend dependencies installed successfully." -ForegroundColor Green

# 3. Frontend Fix
Write-Host "`n[3/5] Fixing Frontend & Tailwind CSS..." -ForegroundColor Yellow
if (Test-Path $FrontendDir) {
    Set-Location $FrontendDir
    npm install
    Set-Location $WorkspaceRoot
    Write-Host "Frontend node_modules synced successfully." -ForegroundColor Green
} else {
    Write-Host "Frontend directory not found at $FrontendDir" -ForegroundColor Red
}

# 4. Self-Correction Loop / Validation
Write-Host "`n[4/5] Testing Groq Integration..." -ForegroundColor Yellow
Set-Location $BackendDir
& $PythonExe test_groq.py
if ($LASTEXITCODE -ne 0) {
    Write-Host "Groq Test FAILED! Please check the output above." -ForegroundColor Red
    exit
} else {
    Write-Host "Groq Test PASSED!" -ForegroundColor Green
}

# 5. Final Deployment
Write-Host "`n[5/5] All systems green. Starting Backend Server..." -ForegroundColor Yellow
Write-Host "Press Ctrl+C to stop the server." -ForegroundColor Gray
& $PythonExe -m uvicorn server:app --reload --port 8000
