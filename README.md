> **Note:** This project is developed with the assistance of an LLM (Large Language Model).

# RightClickScripts

**English** | [Türkçe](README.tr.md)

Lightweight right-click desktop automation scripts for Linux file managers that support custom scripts or service menus. Scripts are file-manager-agnostic and receive selected paths via `"$@"`, so additional file managers can be supported with dedicated installers.

- **Lightweight by design:** Uses built-in/stdlib features and small CLI tools instead of heavy desktop suites.

## Folder Structure

```text
scripts/
├── audio/     # Convert Audio, Extract Audio
├── document/  # Compress PDF, Convert CSV to XLSX, Create DOCX, Create PDF
├── image/     # Convert Image, Optimize Image, Resize Image
├── system/    # Clean Metadata
└── video/     # Compress Video, Convert Video, Create GIF, Mute Video, Trim Video
```

## Scripts

| Category | Script | Description |
|---|---|---|
| Audio | `Convert Audio` | Converts audio files to `mp3`, `flac`, `opus`, `m4a`, `ogg`, or `wav`. |
| Audio | `Extract Audio` | Extracts audio tracks from video or audio files as `opus`, `mp3`, `m4a`, or `wav`. |
| Document | `Compress PDF` | Compresses PDF files using `ebook`, `screen`, `printer`, or `prepress` profiles (`ghostscript`). |
| Document | `Convert CSV to XLSX` | Converts CSV/TSV files to XLSX with automatic delimiter detection and column sizing. |
| Document | `Create DOCX` | Combines selected images and text/code files into a single `.docx` with drag-and-drop ordering. |
| Document | `Create PDF` | Converts a single file to PDF or merges multiple files (including PDFs) with ordering and a custom output name. Supports PDF, DOCX/DOCM/DOTX, ODT/OTT, XLSX/XLSM/XLTX, ODS/OTS, PPTX/PPTM/POTX/PPSX, ODP/OTP, CSV/TSV, Markdown, RTF, HTML/XHTML, EPUB, PS/EPS, images, and text/code files. |
| Image | `Convert Image` | Converts images to `png`, `jpg`, `webp`, `bmp`, `tiff`, `pdf`, or `gif`. |
| Image | `Optimize Image` | Strips metadata and compresses images (lossless optimization for PNG). |
| Image | `Resize Image` | Resizes images using presets, percentages, or validated custom geometry. |
| System | `Clean Metadata` | Removes file metadata using `ffmpeg`, `mat2`, `exiftool`, or ImageMagick. |
| Video | `Compress Video` | Compresses videos to a target size (MB) using 2-pass `libx264`. |
| Video | `Convert Video` | Converts videos to `mp4`, `mkv`, `webm`, `mov`, or `avi` (`h264`, `h265`, `av1`, `vp9`, `mpeg4`, `copy`). |
| Video | `Create GIF` | Creates GIFs from videos with custom FPS, width, and optional target size (MB) limit. |
| Video | `Mute Video` | Removes the audio track without re-encoding (`-c copy -an`). |
| Video | `Trim Video` | Trims videos with a GTK3 slider dialog (fast stream copy or format-aware re-encode). |

## Installation

Installers check required packages on Debian/Ubuntu-based systems (`apt`) and install anything missing.

### Nemo

```bash
chmod +x install.sh
./install.sh
```

Installs scripts into `~/.local/share/nemo/scripts/` (**Right Click → Scripts**).

### KDE Dolphin (Plasma 5 & Plasma 6)

```bash
chmod +x install-kde.sh
./install-kde.sh
```

Installs scripts into `~/.local/share/rightclickscripts/` and generates MIME-filtered Service Menu `.desktop` files:
- **Plasma 6:** `~/.local/share/kio/servicemenus/`
- **Plasma 5:** `~/.local/share/kservices5/ServiceMenus/`

Access them via **Right Click → RightClickScripts**.

## Dependencies

Checked by `install.sh` and `install-kde.sh`:

`ffmpeg`, `imagemagick`, `zenity`, `ghostscript`, `poppler-utils`, `libnotify-bin`, `file`, `paps`, `mat2`, `libimage-exiftool-perl`, `python3-gi`, `gir1.2-gtk-3.0`, `python3-openpyxl`, `python3-docx`, `weasyprint`

*(Optional: if `rsvg-convert`, `unrtf`, `antiword`, `catdoc`, `catppt`, `abiword`, `wkhtmltopdf`, or `ebook-convert` are installed, `Create PDF` uses them automatically for extra formats.)*

## License

This project is licensed under the **GNU General Public License v3.0 (GPL-3.0)**. See [LICENSE](LICENSE) for details.
