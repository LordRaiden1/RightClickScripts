> **Not:** Bu proje bir LLM (büyük dil modeli) yardımıyla geliştirilmiştir.

# RightClickScripts

[English](README.md) | **Türkçe**

Özel sağ tık scripti veya servis menüsü destekleyen Linux dosya yöneticileri için hafif masaüstü otomasyon scriptleri. Scriptler dosya yöneticisinden bağımsızdır ve seçilen dosya yollarını `"$@"` ile alır; bu nedenle ileride farklı dosya yöneticileri için yeni kurulum betikleri kolayca eklenebilir.

- **Hafif yapı:** Ağır ofis/masaüstü paketleri yerine yerleşik/standart kütüphaneler ve hafif komut satırı araçlarını tercih eder.

## Klasör Yapısı

```text
scripts/
├── audio/     # Convert Audio, Extract Audio
├── document/  # Compress PDF, Convert CSV to XLSX, Create DOCX, Create PDF
├── image/     # Convert Image, Optimize Image, Resize Image
├── system/    # Clean Metadata
└── video/     # Compress Video, Convert Video, Create GIF, Mute Video, Trim Video
```

## Scriptler

| Kategori | Script | Açıklama |
|---|---|---|
| Audio | `Convert Audio` | Ses dosyalarını `mp3`, `flac`, `opus`, `m4a`, `ogg` veya `wav` formatlarına dönüştürür. |
| Audio | `Extract Audio` | Video veya ses dosyalarından `opus`, `mp3`, `m4a` veya `wav` ses çıkarır. |
| Document | `Compress PDF` | PDF dosyalarını `ebook`, `screen`, `printer` veya `prepress` profilleriyle sıkıştırır (`ghostscript`). |
| Document | `Convert CSV to XLSX` | CSV/TSV dosyalarını otomatik ayraç ve sütun genişliği algılamasıyla XLSX'e dönüştürür. |
| Document | `Create DOCX` | Seçilen görsel ve metin/kod dosyalarını sıralama penceresiyle tek bir `.docx` belgesinde birleştirir. |
| Document | `Create PDF` | Tek dosyayı PDF'e çevirir veya birden fazla dosyayı (PDF dahil) sıralama ve özel çıktı adıyla birleştirir. Desteklenenler: PDF, DOCX/DOCM/DOTX, ODT/OTT, XLSX/XLSM/XLTX, ODS/OTS, PPTX/PPTM/POTX/PPSX, ODP/OTP, CSV/TSV, Markdown, RTF, HTML/XHTML, EPUB, PS/EPS, görseller ve metin/kod dosyaları. |
| Image | `Convert Image` | Görselleri `png`, `jpg`, `webp`, `bmp`, `tiff`, `pdf` veya `gif` formatına dönüştürür. |
| Image | `Optimize Image` | Metadata bilgisini temizleyip görselleri sıkıştırır (PNG kayıpsız optimize edilir). |
| Image | `Resize Image` | Görselleri hazır boyutlar, yüzde veya doğrulanmış özel geometriye göre yeniden boyutlandırır. |
| System | `Clean Metadata` | Dosya metadata bilgisini `ffmpeg`, `mat2`, `exiftool` veya ImageMagick ile temizler. |
| Video | `Compress Video` | Videoları 2-pass `libx264` ile hedef dosya boyutuna (MB) sıkıştırır. |
| Video | `Convert Video` | Videoları `mp4`, `mkv`, `webm`, `mov` veya `avi` formatlarına (`h264`, `h265`, `av1`, `vp9`, `mpeg4`, `copy`) dönüştürür. |
| Video | `Create GIF` | Videolardan özel FPS, genişlik ve isteğe bağlı hedef boyut (MB) sınırıyla GIF oluşturur. |
| Video | `Mute Video` | Videoların ses izini yeniden kodlamadan (`-c copy -an`) kaldırır. |
| Video | `Trim Video` | GTK3 kaydırıcılı zaman aralığı seçici ile hızlı (kayıpsız) veya formata uygun yeniden kodlamayla video keser. |

## Kurulum

Kurulum betikleri Debian/Ubuntu tabanlı sistemlerde gerekli paketleri (`apt`) kontrol edip eksikleri kurar.

### Nemo

```bash
chmod +x install.sh
./install.sh
```

Scriptler `~/.local/share/nemo/scripts/` dizinine kurulur (**Sağ Tık → Scripts**).

### KDE Dolphin (Plasma 5 & Plasma 6)

```bash
chmod +x install-kde.sh
./install-kde.sh
```

Scriptler `~/.local/share/rightclickscripts/` dizinine kurulur ve MIME filtreli Service Menu `.desktop` dosyaları oluşturulur:
- **Plasma 6:** `~/.local/share/kio/servicemenus/`
- **Plasma 5:** `~/.local/share/kservices5/ServiceMenus/`

Dolphin'de **Sağ Tık → RightClickScripts** menüsünden erişebilirsin.

## Bağımlılıklar

`install.sh` ve `install-kde.sh` tarafından kontrol edilen paketler:

`ffmpeg`, `imagemagick`, `zenity`, `ghostscript`, `poppler-utils`, `libnotify-bin`, `file`, `paps`, `mat2`, `libimage-exiftool-perl`, `python3-gi`, `gir1.2-gtk-3.0`, `python3-openpyxl`, `python3-docx`, `weasyprint`

*(Opsiyonel: `rsvg-convert`, `unrtf`, `antiword`, `catdoc`, `catppt`, `abiword`, `wkhtmltopdf` veya `ebook-convert` kuruluysa `Create PDF` ek formatlar için bunları otomatik kullanır.)*

## Lisans

Bu proje **GNU General Public License v3.0 (GPL-3.0)** ile lisanslanmıştır. Ayrıntılar için [LICENSE](LICENSE) dosyasına bakın.
