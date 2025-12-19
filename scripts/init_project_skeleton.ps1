# ==========================================
# init_project_skeleton.ps1
# BASELINE — AuthFlow / Book-Shop
# Creates FULL folder + file structure
# ==========================================

Write-Host "🚀 Initializing project skeleton..." -ForegroundColor Cyan

# Project root = parent of scripts
$SCRIPTS_DIR = Split-Path -Parent $MyInvocation.MyCommand.Path
$ROOT = Split-Path -Parent $SCRIPTS_DIR

Write-Host "📁 Project root: $ROOT" -ForegroundColor Yellow

# ---------------- BACKEND ----------------
Write-Host "📦 Creating backend structure..."

$backendDirs = @(
    "backend/src/config",
    "backend/src/middlewares",
    "backend/src/modules/auth",
    "backend/src/modules/product",
    "backend/src/modules/user",
    "backend/src/routes",
    "backend/src/utils",
    "backend/swagger",
    "backend/test/integration",
    "backend/test/unit"
)

foreach ($dir in $backendDirs) {
    New-Item -ItemType Directory -Path (Join-Path $ROOT $dir) -Force | Out-Null
}

$backendFiles = @(
    "backend/server.js",
    "backend/src/app.js",
    "backend/src/config/db.js",
    "backend/src/config/env.js",
    "backend/src/config/logger.js",
    "backend/src/config/swagger.js",
    "backend/src/middlewares/auth.middleware.js",
    "backend/src/middlewares/error.middleware.js",
    "backend/src/middlewares/validate.middleware.js",

    "backend/src/modules/auth/auth.controller.js",
    "backend/src/modules/auth/auth.routes.js",
    "backend/src/modules/auth/auth.schema.js",
    "backend/src/modules/auth/auth.service.js",
    "backend/src/modules/auth/auth.swagger.yaml",
    "backend/src/modules/auth/auth.test.js",

    "backend/src/modules/product/product.controller.js",
    "backend/src/modules/product/product.model.js",
    "backend/src/modules/product/product.routes.js",
    "backend/src/modules/product/product.swagger.js",

    "backend/src/modules/user/user.controller.js",
    "backend/src/modules/user/user.model.js",
    "backend/src/modules/user/user.routes.js",
    "backend/src/modules/user/user.schema.js",
    "backend/src/modules/user/user.service.js",
    "backend/src/modules/user/user.swagger.yaml",
    "backend/src/modules/user/user.test.js",

    "backend/src/routes/index.routes.js",
    "backend/src/utils/jwt.js",
    "backend/src/utils/response.js",
    "backend/swagger/components.yaml",
    "backend/test/setup.js"
)

foreach ($file in $backendFiles) {
    New-Item -ItemType File -Path (Join-Path $ROOT $file) -Force | Out-Null
}

# ---------------- FRONTEND ----------------
Write-Host "🎨 Creating frontend structure..."

$frontendDirs = @(
    "frontend/src/app",
    "frontend/src/features/auth/components",
    "frontend/src/features/auth/pages",
    "frontend/src/features/auth/routes",
    "frontend/src/features/auth/services",
    "frontend/src/features/auth/store",
    "frontend/src/routes",
    "frontend/src/shared/components",
    "frontend/src/shared/services",
    "frontend/src/shared/utils",
    "frontend/src/styles"
)

foreach ($dir in $frontendDirs) {
    New-Item -ItemType Directory -Path (Join-Path $ROOT $dir) -Force | Out-Null
}

$frontendFiles = @(
    "frontend/src/app/rootReducer.js",
    "frontend/src/app/store.js",
    "frontend/src/App.jsx",
    "frontend/src/features/auth/auth.constants.js",
    "frontend/src/features/auth/components/AuthForm.jsx",
    "frontend/src/features/auth/components/LogoutButton.jsx",
    "frontend/src/features/auth/components/ProfileCard.jsx",
    "frontend/src/features/auth/pages/DashboardPage.jsx",
    "frontend/src/features/auth/pages/LoginPage.jsx",
    "frontend/src/features/auth/pages/RegisterPage.jsx",
    "frontend/src/features/auth/routes/authRoutes.jsx",
    "frontend/src/features/auth/services/authService.js",
    "frontend/src/features/auth/store/authSelectors.js",
    "frontend/src/features/auth/store/authSlice.js",
    "frontend/src/features/auth/store/authThunks.js",
    "frontend/src/main.jsx",
    "frontend/src/routes/AppRoutes.jsx",
    "frontend/src/shared/components/Navbar.jsx",
    "frontend/src/shared/components/ProtectedRoute.jsx",
    "frontend/src/shared/services/api.js",
    "frontend/src/shared/utils/storage.js",
    "frontend/src/styles/global.css"
)

foreach ($file in $frontendFiles) {
    New-Item -ItemType File -Path (Join-Path $ROOT $file) -Force | Out-Null
}

# ---------------- ROOT LEVEL ----------------
Write-Host "📄 Creating root-level folders..."

New-Item -ItemType Directory -Path (Join-Path $ROOT "postman") -Force | Out-Null

Write-Host "✅ Project skeleton created successfully!" -ForegroundColor Green
