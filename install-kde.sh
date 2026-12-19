#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="$HOME/.local/share/rightclickscripts"

# Detect Plasma 6 / Plasma 5 Service Menu directory
if [[ "${KDE_SESSION_VERSION:-}" == "5" ]]; then
    SERVICE_DIR="$HOME/.local/share/kservices5/ServiceMenus"
    SYSCOCA_CMD="kbuildsycoca5"
elif command -v kbuildsycoca6 &>/dev/null || [[ "${KDE_SESSION_VERSION:-}" == "6" ]]; then
    SERVICE_DIR="$HOME/.local/share/kio/servicemenus"
    SYSCOCA_CMD="kbuildsycoca6"
elif command -v kbuildsycoca5 &>/dev/null; then
    SERVICE_DIR="$HOME/.local/share/kservices5/ServiceMenus"
    SYSCOCA_CMD="kbuildsycoca5"
else
    SERVICE_DIR="$HOME/.local/share/kio/servicemenus"
    SYSCOCA_CMD=""
fi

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

echo "[*] Preparing scripts directory: $DEST"
echo "[*] Preparing Dolphin Service Menu directory: $SERVICE_DIR"
mkdir -p "$DEST" "$SERVICE_DIR"
rm -f "$SERVICE_DIR"/rightclickscripts-*.desktop

# Format: "Category|Script Filename|Slug|Display Name|MimeType|Icon"
entries=(
    "audio|Convert Audio|convert-audio|Convert Audio|audio/*;|audio-x-generic"
    "audio|Extract Audio|extract-audio|Extract Audio|video/*;audio/*;|audio-x-generic"
    "document|Compress PDF|compress-pdf|Compress PDF|application/pdf;|application-pdf"
    "document|Convert CSV to XLSX|convert-csv-to-xlsx|Convert CSV to XLSX|text/csv;text/tab-separated-values;text/plain;|x-office-spreadsheet"
    "document|Create DOCX|create-docx|Create DOCX|image/*;text/*;application/json;application/xml;|x-office-document"
    "document|Create PDF|create-pdf|Create PDF|all/allfiles;|application-pdf"
    "image|Convert Image|convert-image|Convert Image|image/*;|image-x-generic"
    "image|Optimize Image|optimize-image|Optimize Image|image/*;|image-x-generic"
    "image|Resize Image|resize-image|Resize Image|image/*;|image-x-generic"
    "system|Clean Metadata|clean-metadata|Clean Metadata|all/allfiles;|edit-clear"
    "video|Compress Video|compress-video|Compress Video|video/*;|video-x-generic"
    "video|Convert Video|convert-video|Convert Video|video/*;|video-x-generic"
    "video|Create GIF|create-gif|Create GIF|video/*;|image-x-generic"
    "video|Mute Video|mute-video|Mute Video|video/*;|audio-volume-muted"
    "video|Trim Video|trim-video|Trim Video|video/*;|video-x-generic"
)

echo "[*] Copying scripts and generating Dolphin .desktop entries..."
for entry in "${entries[@]}"; do
    IFS='|' read -r category script_name slug label mimes icon <<< "$entry"

    cp -v "$SCRIPT_DIR/scripts/$category/$script_name" "$DEST/$script_name"
    chmod +x "$DEST/$script_name"

    action_id="${slug//-/_}"
    desktop_file="${SERVICE_DIR}/rightclickscripts-${slug}.desktop"

    cat > "$desktop_file" <<EOF
[Desktop Entry]
Type=Service
MimeType=${mimes}
Actions=${action_id};
X-KDE-Submenu=RightClickScripts

[Desktop Action ${action_id}]
Name=${label}
Icon=${icon}
Exec="${DEST}/${script_name}" %F
EOF
    chmod +x "$desktop_file"
done

if [[ -n "$SYSCOCA_CMD" ]] && command -v "$SYSCOCA_CMD" &>/dev/null; then
    echo "[*] Refreshing KDE service cache ($SYSCOCA_CMD)..."
    "$SYSCOCA_CMD" --noincremental &>/dev/null || true
fi

echo "[✔] Installation complete. Access them via Right Click > RightClickScripts in Dolphin."
notify-send "RightClickScripts" "Installation complete" 2>/dev/null || true
