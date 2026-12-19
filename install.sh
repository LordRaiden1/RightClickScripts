#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="$HOME/.local/share/nemo/scripts"

packages=(
    ffmpeg
    imagemagick
    zenity
    ghostscript
    poppler-utils
    libnotify-bin
    file
    paps
    mat2
    libimage-exiftool-perl
    python3-gi
    gir1.2-gtk-3.0
    python3-openpyxl
    python3-docx
    weasyprint
)

echo "[*] Checking required Debian packages..."
missing=()
for pkg in "${packages[@]}"; do
    if ! dpkg -s "$pkg" &>/dev/null; then
        missing+=("$pkg")
    else
        echo "[=] $pkg is already installed."
    fi
done

if [[ ${#missing[@]} -gt 0 ]]; then
    echo "[*] Installing missing packages: ${missing[*]}"
    sudo apt-get update
    sudo apt-get install -y "${missing[@]}"
fi

echo "[*] Preparing Nemo scripts directory: $DEST"
mkdir -p "$DEST"

scripts=(
    "audio/Convert Audio"
    "audio/Extract Audio"
    "document/Compress PDF"
    "document/Convert CSV to XLSX"
    "document/Create DOCX"
    "document/Create PDF"
    "image/Convert Image"
    "image/Optimize Image"
    "image/Resize Image"
    "system/Clean Metadata"
    "video/Compress Video"
    "video/Convert Video"
    "video/Create GIF"
    "video/Mute Video"
    "video/Trim Video"
)

echo "[*] Copying scripts..."
for s in "${scripts[@]}"; do
    name="$(basename "$s")"
    cp -v "$SCRIPT_DIR/scripts/$s" "$DEST/$name"
    chmod +x "$DEST/$name"
done

echo "[✔] Installation complete. Access them via Right Click > Scripts in Nemo."
notify-send "RightClickScripts" "Installation complete" 2>/dev/null || true
