# Ocal Office Premium Build Script (aligned with Ocal Browser)
param (
    [string]$PfxPath,
    [object]$Password,
    [string]$Thumbprint,
    [switch]$Sign
)

$ErrorActionPreference = "Stop"
Push-Location $PSScriptRoot

$version = (Get-Content "apps\shell\package.json" | ConvertFrom-Json).version
Write-Host "--- Ocal Office v$version Build ---" -ForegroundColor Cyan

# Preserve earlier versions for local rollback.
Write-Host "[1/4] Preparing versioned output..." -ForegroundColor Gray
New-Item -ItemType Directory -Path "dist-inno" -Force | Out-Null

# 2. Build all workspaces + package unpacked Windows app
Write-Host "[2/4] Building workspaces and packaging Electron application..." -ForegroundColor Yellow
cmd.exe /c npm run build:all
if ($LASTEXITCODE -ne 0) { throw "Workspace build failed." }

cmd.exe /c npm --prefix apps\shell run notices
if ($LASTEXITCODE -ne 0) { throw "Notices generation failed." }

Push-Location "apps\shell"
try {
    cmd.exe /c npx electron-builder --win --dir --config electron-builder.cjs --publish never
    if ($LASTEXITCODE -ne 0) { throw "Electron packaging failed." }
} finally {
    Pop-Location
}

# 3. Inno Setup Compilation
Write-Host "[3/4] Compiling Inno Setup installer..." -ForegroundColor Magenta
$isccPaths = @(
    "ISCC.exe",
    "$env:USERPROFILE\AppData\Local\Programs\Inno Setup 6\ISCC.exe",
    "C:\Program Files (x86)\Inno Setup 6\ISCC.exe",
    "C:\Program Files\Inno Setup 6\ISCC.exe"
)

$isccPath = $null
foreach ($path in $isccPaths) {
    if (Get-Command $path -ErrorAction SilentlyContinue) {
        $isccPath = (Get-Command $path).Source
        break
    }
    if (Test-Path $path) {
        $isccPath = $path
        break
    }
}

if (-not $isccPath) {
    throw "Inno Setup 6 is required. Install ISCC.exe before building Windows setup."
} else {
    Write-Host "Using ISCC at: $isccPath" -ForegroundColor Gray
    & $isccPath "/DMyAppVersion=$version" installer.iss
    if ($LASTEXITCODE -ne 0) { throw "Inno Setup compilation failed." }
}

Write-Host "[4/4] Build complete! Output in dist-inno\Ocal-Office-$version-Setup.exe" -ForegroundColor Green
