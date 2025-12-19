# ==========================================
# run_skeleton.ps1
# BASELINE RUNNER (SAFE + CORRECT ROOT)
# ==========================================

Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass -Force

# --- Resolve paths SAFELY ---
$SCRIPT_PATH = $MyInvocation.MyCommand.Path
$SCRIPTS_DIR = Split-Path -Parent $SCRIPT_PATH
$ROOT = Split-Path -Parent $SCRIPTS_DIR

Write-Host "This will RESET project in:" -ForegroundColor Yellow
Write-Host "$ROOT" -ForegroundColor Cyan
$confirm = Read-Host "Continue? [Y/N]"

if ($confirm -ne "Y" -and $confirm -ne "y") {
    Write-Host "Cancelled"
    exit
}

# --- Clear ROOT except /scripts ---
Write-Host "Clearing root folder (scripts preserved)..."

Get-ChildItem -Path $ROOT -Force | Where-Object {
    $_.FullName -ne $SCRIPTS_DIR
} | ForEach-Object {
    if ($_.PSIsContainer) {
        Remove-Item $_.FullName -Recurse -Force
    } else {
        Remove-Item $_.FullName -Force
    }
}

Write-Host "Root cleaned"

# --- Run INIT ---
$INIT = Join-Path $SCRIPTS_DIR "init_project_skeleton.ps1"

if (-not (Test-Path $INIT)) {
    Write-Host "init_project_skeleton.ps1 not found" -ForegroundColor Red
    exit
}

Write-Host "Creating project skeleton..."
& $INIT

Write-Host "Skeleton created successfully" -ForegroundColor Green

# --- Delete ONLY runner + init (NOT whole scripts folder) ---
Write-Host "Removing setup scripts..."

Remove-Item $INIT -Force
Remove-Item $SCRIPT_PATH -Force

Write-Host "Setup scripts removed"
