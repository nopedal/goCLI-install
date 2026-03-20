#!/usr/bin/env sh
# goCLI installer for macOS and Linux.
# Downloads the correct pre-built binary from GitHub Releases.
#
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/nopedal/gocli-install/main/install.sh | sh
#
# To install to a custom directory:
#   INSTALL_DIR=/usr/local/bin curl -fsSL ... | sh

set -e

VERSION="v0.1.0"
REPO="nopedal/gocli-install"
INSTALL_DIR="${INSTALL_DIR:-$HOME/.local/bin}"

# Detect OS and arch.
OS="$(uname -s | tr '[:upper:]' '[:lower:]')"
ARCH="$(uname -m)"

case "$ARCH" in
    x86_64)  ARCH="amd64" ;;
    aarch64|arm64) ARCH="arm64" ;;
    *)
        echo "Unsupported architecture: $ARCH"
        exit 1
        ;;
esac

case "$OS" in
    linux|darwin) ;;
    *)
        echo "Unsupported OS: $OS"
        echo "On Windows, use install.ps1 instead."
        exit 1
        ;;
esac

BINARY="gocli-${VERSION}-${OS}-${ARCH}"
URL="https://github.com/${REPO}/releases/download/${VERSION}/${BINARY}"

echo "goCLI installer"
echo "  version   $VERSION"
echo "  platform  ${OS}/${ARCH}"
echo "  install   $INSTALL_DIR/gocli"
echo

mkdir -p "$INSTALL_DIR"

echo "Downloading..."
if command -v curl >/dev/null 2>&1; then
    curl -fsSL "$URL" -o "$INSTALL_DIR/gocli"
elif command -v wget >/dev/null 2>&1; then
    wget -q "$URL" -O "$INSTALL_DIR/gocli"
else
    echo "Error: curl or wget is required."
    exit 1
fi

chmod +x "$INSTALL_DIR/gocli"

echo "Installed to $INSTALL_DIR/gocli"
echo

# Check if install dir is on PATH.
case ":$PATH:" in
    *":$INSTALL_DIR:"*)
        echo "Run: gocli"
        ;;
    *)
        echo "Add this to your shell profile to use gocli from anywhere:"
        echo "  export PATH=\"\$PATH:$INSTALL_DIR\""
        ;;
esac
