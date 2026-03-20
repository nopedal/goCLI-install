# goCLI installer for Windows (PowerShell).
# Downloads the correct pre-built binary from GitHub Releases.
#
# Usage (run in PowerShell as administrator, or with -ExecutionPolicy Bypass):
#   irm https://raw.githubusercontent.com/nopedal/gocli-install/main/install.ps1 | iex
#
# To install to a custom directory:
#   $env:INSTALL_DIR = "C:\Tools"; irm ... | iex

$ErrorActionPreference = "Stop"

$VERSION    = "v0.1.0"
$REPO       = "nopedal/gocli-install"
$BINARY     = "gocli-$VERSION-windows-amd64.exe"
$URL        = "https://github.com/$REPO/releases/download/$VERSION/$BINARY"
$INSTALL_DIR = if ($env:INSTALL_DIR) { $env:INSTALL_DIR } else { "$env:USERPROFILE\.local\bin" }
$DEST       = Join-Path $INSTALL_DIR "gocli.exe"

Write-Host "goCLI installer"
Write-Host "  version   $VERSION"
Write-Host "  platform  windows/amd64"
Write-Host "  install   $DEST"
Write-Host ""

if (-not (Test-Path $INSTALL_DIR)) {
    New-Item -ItemType Directory -Path $INSTALL_DIR | Out-Null
}

Write-Host "Downloading..."
Invoke-WebRequest -Uri $URL -OutFile $DEST -UseBasicParsing

Write-Host "Installed to $DEST"
Write-Host ""

# Check if install dir is on PATH.
$currentPath = [Environment]::GetEnvironmentVariable("PATH", "User")
if ($currentPath -notlike "*$INSTALL_DIR*") {
    Write-Host "Adding $INSTALL_DIR to your user PATH..."
    [Environment]::SetEnvironmentVariable(
        "PATH",
        "$currentPath;$INSTALL_DIR",
        "User"
    )
    Write-Host "Restart your terminal, then run: gocli"
} else {
    Write-Host "Run: gocli"
}
