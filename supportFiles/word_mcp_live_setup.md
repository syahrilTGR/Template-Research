## 🔍 File Properties (Inline Index Block)
- **File Path:** `supportFiles/word_mcp_live_setup.md`
- **Purpose:** Portable setup, configuration, and troubleshooting guide for `word-mcp-live` across Windows and macOS without hardcoded user paths.
- **Functions & Roles:** Documents 3 portable installation/path strategies (`uvx`, `uv tool install`, and `scripts/setup_word_mcp.ps1`) targeting Antigravity global `%USERPROFILE%\.gemini\config\mcp_config.json`, provides an agentic setup prompt, and explains COM/JXA permissions.
- **Upstream Dependencies:** `scripts/setup_word_mcp.ps1`
- **Downstream Dependencies:** `supportFiles/FILE_INDEX.md`, `AGENTS.md`

---

# 📘 Portable Setup Guide: `word-mcp-live` (Live Microsoft Word MCP)

`word-mcp-live` ([PyPI](https://pypi.org/project/word-mcp-live/) | [GitHub](https://github.com/ykarapazar/word-mcp-live)) adalah server Model Context Protocol (MCP) untuk membaca, menyunting, mengomentari, dan melacak perubahan (*track changes*) dokumen Microsoft Word secara langsung (*live* lewat Windows COM / macOS JXA) maupun lintas platform lewat `python-docx`.

> [!IMPORTANT]
> **Jangan pernah melakukan hardcode path user** seperti `C:\Users\<nama>\.venv\Scripts\word-mcp-live.exe` ke dalam berkas repo template atau panduan tim. Daftarkan konfigurasi portabel di **Antigravity Global Config** (`%USERPROFILE%\.gemini\config\mcp_config.json`, konsisten dengan [notebooklm_mcp_setup.md](./notebooklm_mcp_setup.md)) menggunakan salah satu dari **3 opsi portabel** berikut.

---

## 1. Perbandingan 3 Strategi Path Portabel

| Opsi | Metode | Kelebihan | Cocok Untuk |
| :--- | :--- | :--- | :--- |
| **Opsi A (Direkomendasikan)** | `uvx word-mcp-live` | **Nol path lokal**, identik di Windows & macOS, aktif global untuk semua proyek | Semua pengguna yang sudah menginstal `uv` |
| **Opsi B** | `uv tool install word-mcp-live` | Startup instan via executable global `word-mcp-live` di `PATH` | Pengguna harian yang sering membuka/edit Word live |
| **Opsi C (Otomatisasi Windows)** | `scripts/setup_word_mcp.ps1` | Otomatis deteksi `uvx` atau `$HOME\thesis_venv`, lalu merge aman ke `mcp_config.json` | Pengguna Windows PowerShell yang ingin setup 1-klik |

---

## 2. Opsi A — Zero Hardcoded Path via `uvx` (Antigravity Global `mcp_config.json`)

Prasyarat: `uv` sudah terpasang (`winget install astral-sh.uv` di Windows, atau `brew install uv` di macOS).

Tambahkan entri berikut ke **`%USERPROFILE%\.gemini\config\mcp_config.json`** (Antigravity IDE; untuk Claude Code gunakan `.mcp.json`):

```json
{
  "mcpServers": {
    "word-mcp-live": {
      "command": "uvx",
      "args": ["word-mcp-live"],
      "env": {
        "MCP_AUTHOR": "[Your Name]",
        "MCP_AUTHOR_INITIALS": "[YN]"
      }
    }
  }
}
```

> [!TIP]
> Karena `uvx` dicari dari sistem `PATH` dan terdaftar di `mcp_config.json` global, `word-mcp-live` langsung tersedia di seluruh proyek tanpa path username atau path venv hardcoded.

---

## 3. Opsi B — Global CLI via `uv tool install`

Jika `uvx` terasa lambat saat cold-start, pasang secara global sebagai CLI tool:

```powershell
uv tool install word-mcp-live
```

Verifikasi bahwa executable tersedia di `PATH`:

```powershell
word-mcp-live --help
```

Lalu gunakan `"command": "word-mcp-live"` (dengan `"args": []`) di `%USERPROFILE%\.gemini\config\mcp_config.json`:

```json
{
  "mcpServers": {
    "word-mcp-live": {
      "command": "word-mcp-live",
      "args": [],
      "env": {
        "MCP_AUTHOR": "[Your Name]",
        "MCP_AUTHOR_INITIALS": "[YN]"
      }
    }
  }
}
```

---

## 4. Opsi C — Auto-Setup Lokal via `scripts/setup_word_mcp.ps1` (Windows)

Jika Anda tidak memakai `uv` dan ingin memakai virtual environment proyek (`$HOME\thesis_venv` dari `scripts/setup_env.ps1`), jalankan skrip helper berikut:

```powershell
powershell -ExecutionPolicy Bypass -File scripts\setup_word_mcp.ps1
```

Atau secara non-interaktif dengan parameter:

```powershell
powershell -ExecutionPolicy Bypass -File scripts\setup_word_mcp.ps1 -Author "Your Name" -Initials "YN" -Mode auto
```

Apa yang dilakukan skrip ini secara otomatis:
1. Mengecek apakah `uvx` tersedia (`Mode=auto` memprioritaskan `uvx` karena paling portabel; gunakan `-Mode venv` untuk memaksa instalasi di `$HOME\thesis_venv`).
2. Jika memakai mode `venv`, skrip menginstal `word-mcp-live` ke `$HOME\thesis_venv` dan me-resolve path absolut lokal mesin tersebut secara dinamis.
3. Membuat backup ke `%TEMP%\mcp_config.json.bak` jika `mcp_config.json` sudah ada, lalu me-merge blok `word-mcp-live` ke **`%USERPROFILE%\.gemini\config\mcp_config.json`** tanpa menimpa server MCP lain.

---

## 5. Prompt Setup Otomatis via Asisten AI

Salin prompt ini ke chat AI bila ingin asisten menyiapkan MCP ini secara otomatis:

```text
Tolong bantu aktifkan integrasi `word-mcp-live` di Antigravity saya secara portabel:
1. Cek apakah `uvx` tersedia. Jika ya, pakai command `uvx` dengan args `["word-mcp-live"]`. Jika tidak, jalankan `scripts/setup_word_mcp.ps1`.
2. Tanya nama dan inisial saya untuk `MCP_AUTHOR` dan `MCP_AUTHOR_INITIALS`.
3. Gabungkan konfigurasi `word-mcp-live` ke `%USERPROFILE%\.gemini\config\mcp_config.json` tanpa menimpa server MCP yang sudah ada.
```

---

## 6. Troubleshooting

- **Windows Live Editing (`word_live_*` gagal / COM error):**
  1. Pastikan Microsoft Word versi desktop (bukan Word Web) terinstal dan sedang terbuka, atau minimal dapat diluncurkan via COM (`pywin32` otomatis ikut terpasang bersama `word-mcp-live`).
  2. Jika muncul dialog *"This file is locked for editing"* atau *Protected View*, tutup dialog tersebut di jendela Word terlebih dahulu.
- **macOS Live Editing (`word_live_*` ditolak):**
  - Saat pertama kali berjalan, macOS akan meminta izin **Automation (JXA)** agar terminal/IDE dapat mengontrol `Microsoft Word.app`. Izinkan di *System Settings -> Privacy & Security -> Automation*.
- **Mode Offline / Tanpa Aplikasi Word Terbuka:**
  - Tool non-live (`get_document_text`, `search_and_replace`, `add_paragraph`, dll.) berbasis `python-docx` dan tetap bekerja tanpa jendela Microsoft Word terbuka.
- **Perubahan `mcp_config.json` belum terbaca:**
  - Restart sesi/IDE Antigravity (atau reload MCP servers) setelah `%USERPROFILE%\.gemini\config\mcp_config.json` diperbarui.
