#!/bin/bash

# ============================================
# Plash Installer Script
# Tries Homebrew Cask first, falls back to
# direct download from GitHub releases
# ============================================

set -e

echo "🟩 Plash Installer"
echo "===================="

# --- Check if Homebrew is installed ---
if ! command -v brew &>/dev/null; then
  echo "❌ Homebrew not found. Installing Homebrew first..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
else
  echo "✅ Homebrew found."
fi

# --- Try installing via Homebrew Cask ---
echo ""
echo "🔍 Checking if Plash is available via Homebrew Cask..."

if brew info --cask plash &>/dev/null 2>&1; then
  echo "✅ Found Plash on Homebrew Cask! Installing..."
  brew install --cask plash
  echo ""
  echo "🎉 Plash installed via Homebrew! Open it from your Applications folder."
else
  echo "⚠️  Plash not found on Homebrew Cask. Falling back to direct download..."
  echo ""

  # --- Direct download from GitHub releases ---
  DOWNLOAD_URL="https://github.com/sindresorhus/Plash/releases/latest/download/Plash.zip"
  DEST="$HOME/Downloads/Plash.zip"

  echo "📥 Downloading Plash from GitHub releases..."
  curl -L "$DOWNLOAD_URL" -o "$DEST"

  echo "📦 Unzipping..."
  unzip -o "$DEST" -d "$HOME/Downloads/Plash_app"

  echo "🚚 Moving to /Applications..."
  cp -R "$HOME/Downloads/Plash_app/Plash.app" /Applications/

  echo "🧹 Cleaning up..."
  rm -rf "$DEST" "$HOME/Downloads/Plash_app"

  echo ""
  echo "🎉 Plash installed! You'll find it in /Applications."
  echo ""
  echo "💡 Note: macOS may block it since it's from outside the App Store."
  echo "   If that happens: System Settings → Privacy & Security → 'Open Anyway'"
fi