#!/usr/bin/env bash

set -euo pipefail

REPO="ktechhydle/insite"
INSTALL_DIR="${INSTALL_DIR:-$HOME/.local/bin}"

# Detect operating system
OS="$(uname -s)"
ARCH="$(uname -m)"

case "$OS" in
    Linux)
        case "$ARCH" in
            x86_64)
                ASSET="insite-linux-x86_64"
                ;;
            aarch64|arm64)
                ASSET="insite-linux-aarch64"
                ;;
            *)
                echo "Unsupported Linux architecture: $ARCH"
                exit 1
                ;;
        esac
        ;;

    Darwin)
        ASSET="insite-macos-universal"
        ;;

    *)
        echo "Unsupported operating system: $OS"
        exit 1
        ;;
esac

URL="https://github.com/$REPO/releases/latest/download/$ASSET"

echo "Installing Insite..."
echo "Platform: $OS ($ARCH)"
echo "Destination: $INSTALL_DIR"

mkdir -p "$INSTALL_DIR"

# Download to a temporary file first
TMP_FILE="$(mktemp "$INSTALL_DIR/.insite.XXXXXX")"
trap 'rm -f "$TMP_FILE"' EXIT

curl -fL --retry 3 "$URL" -o "$TMP_FILE"

# Install executable
chmod +x "$TMP_FILE"
mv "$TMP_FILE" "$INSTALL_DIR/insite"

echo "Insite installed successfully!"

# Check PATH
if [[ ":$PATH:" != *":$INSTALL_DIR:"* ]]; then
    echo ""
    echo "$INSTALL_DIR is not currently in your PATH."
    echo "Add this to your shell configuration:"
    echo ""
    echo "export PATH=\"$INSTALL_DIR:\$PATH\""
fi
