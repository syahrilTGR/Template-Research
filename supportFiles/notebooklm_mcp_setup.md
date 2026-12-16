## 🔍 File Properties (Inline Index Block)
- **File Path:** `supportFiles/notebooklm_mcp_setup.md`
- **Purpose:** Technical guide for setup, authentication, troubleshooting, and tool usage of the `notebooklm-mcp` integration (`@m4ykeldev/notebooklm-mcp`).
- **Functions & Roles:** Provides cross-platform Node.js/`npx` setup instructions, Antigravity global `mcp_config.json` registration, authentication (`auth`) and HTTP 400 recovery steps, and tool cheat sheet.
- **Upstream Dependencies:** None
- **Downstream Dependencies:** `supportFiles/FILE_INDEX.md`, `.agents/workflows/use-notebooklm.md`, `.agents/workflows/sync-notebooklm.md`

---

# 📘 Panduan Teknis Setup & Penggunaan Google NotebookLM MCP

Panduan ini mendokumentasikan secara lengkap langkah setup, autentikasi, penyelesaian masalah (*troubleshooting*), serta cara penggunaan server **`notebooklm-mcp`** menggunakan paket npm **`@m4ykeldev/notebooklm-mcp`** (`npx`). Pendekatan ini berjalan lintas platform (Windows, macOS, Linux), tidak bergantung pada virtual environment Python lokal, dan bebas dari hardcoded path.

---

## 1. Pendahuluan & Prerequisites

**`notebooklm-mcp`** adalah jembatan programatis berbasis Model Context Protocol (MCP) yang menghubungkan asisten AI (seperti Antigravity IDE) ke Google NotebookLM secara langsung. Melalui integrasi ini, asisten dapat membuat notebook, menambahkan sumber referensi, membaca ringkasan, dan mengajukan kueri lintas dokumen tanpa perlu membuka browser secara manual untuk setiap pertanyaan.

### ⚙️ Konfigurasi Lingkungan Sistem

| Parameter Lingkungan | Deskripsi / Lokasi Sistem |
| :--- | :--- |
| **Sistem Operasi** | Windows, macOS, atau Linux |
| **Runtime Utama** | Node.js 18+ (`node` & `npx` tersedia di `PATH`) |
| **Paket MCP** | `@m4ykeldev/notebooklm-mcp` (dieksekusi otomatis via `npx`) |
| **Konfigurasi MCP IDE (Windows)** | `%USERPROFILE%\.gemini\config\mcp_config.json` |
| **Konfigurasi MCP IDE (macOS/Linux)** | `~/.gemini/config/mcp_config.json` |

---

## 2. Verifikasi Runtime (`Node.js` & `npx`)

Pastikan `node` dan `npx` sudah terpasang dan dapat dipanggil dari terminal:

```powershell
node --version
npx --version
```

Jika belum terpasang:
- **Windows:** `winget install OpenJS.NodeJS.LTS`
- **macOS:** `brew install node`

---

## 3. Autentikasi Google NotebookLM

Sebelum server MCP dapat mengakses notebook Anda, lakukan login interaktif satu kali untuk menyimpan token sesi secara lokal:

```powershell
npx -y @m4ykeldev/notebooklm-mcp auth
```

Jendela browser akan terbuka untuk login menggunakan akun Google yang memiliki akses ke Google NotebookLM. Tunggu hingga terminal menyatakan proses autentikasi selesai.

> [!TIP]
> Jika di tengah penggunaan muncul error sesi seperti `HTTP 400` atau token kedaluwarsa, jalankan ulang perintah `npx -y @m4ykeldev/notebooklm-mcp auth` (atau minta asisten menjalankan tool `auth_refresh` / `auth_save_tokens`).

---

## 4. Konfigurasi Server MCP di Antigravity (`mcp_config.json`)

Antigravity membaca daftar server MCP dari berkas **global** `mcp_config.json` (bukan `.gemini/settings.json` di root proyek).

### 🤖 Opsi A: Setup Otomatis via Prompt Asisten

Salin prompt ini ke chat AI bila ingin asisten mendaftarkan server secara otomatis:

```text
Tolong bantu aktifkan integrasi Google NotebookLM MCP (`@m4ykeldev/notebooklm-mcp`) di konfigurasi global Antigravity saya:
1. Verifikasi bahwa `node` dan `npx` tersedia di PATH.
2. Gabungkan konfigurasi server `"notebooklm-mcp"` dengan command `"npx"` dan args `["-y", "@m4ykeldev/notebooklm-mcp", "serve"]` ke `%USERPROFILE%\.gemini\config\mcp_config.json` (atau `~/.gemini/config/mcp_config.json` di macOS/Linux) tanpa menimpa server MCP yang sudah ada.
```

### 💻 Opsi B: Konfigurasi Manual

1. Buka `%USERPROFILE%\.gemini\config\mcp_config.json` (Windows) atau `~/.gemini/config/mcp_config.json` (macOS/Linux).
2. Tambahkan entri `"notebooklm-mcp"` ke dalam objek `"mcpServers"`:

```json
{
  "mcpServers": {
    "notebooklm-mcp": {
      "command": "npx",
      "args": [
        "-y",
        "@m4ykeldev/notebooklm-mcp",
        "serve"
      ]
    }
  }
}
```

3. Simpan berkas, lalu **Restart** atau **Reload Window** pada Antigravity IDE agar server MCP dimuat ulang.

> [!NOTE]
> **Catatan Pengembang Python (`uvx`):** Template ini sebelumnya menggunakan `notebooklm-mcp-cli` (`uvx`). Pendekatan Node.js/`npx` (`@m4ykeldev/notebooklm-mcp`) kini direkomendasikan karena lebih stabil dan bebas konflik dependensi Python venv antar proyek.

---

## 5. Troubleshooting Penting

### 🚨 Masalah 1: `npx` Tidak Ditemukan (`command not found`)
- **Penyebab:** Node.js belum terpasang atau direktori instalasinya belum masuk ke sistem `PATH` (terutama jika Node baru saja diinstal sebelum IDE dibuka).
- **Solusi:** Pastikan `node --version` berhasil di terminal baru, lalu restart Antigravity IDE agar `PATH` terbaru terbaca.

### 🚨 Masalah 2: Error `HTTP 400` / Sesi Kedaluwarsa
- **Gejala:** Pemanggilan `notebook_query` atau `notebook_list` gagal dengan error autentikasi / `HTTP 400`.
- **Solusi:** Jalankan ulang autentikasi interaktif di terminal:
  ```powershell
  npx -y @m4ykeldev/notebooklm-mcp auth
  ```
  Setelah selesai, minta asisten memanggil `auth_refresh` atau muat ulang MCP server.

---

## 6. Perkakas Utama & Cara Penggunaan

Setelah autentikasi berhasil, asisten dapat memanggil tool MCP `@m4ykeldev/notebooklm-mcp` secara langsung:

| Aktivitas Riset | Perkakas MCP | Contoh Perintah Bahasa Alami ke Asisten |
| :--- | :--- | :--- |
| **Daftar Notebook** | `notebook_list` | *"Tampilkan daftar notebook riset saya di Google NotebookLM."* |
| **Buat Notebook Baru** | `notebook_create` | *"Buat notebook baru berjudul sesuai judul tesis saya."* |
| **Ringkasan Notebook** | `notebook_summarize` | *"Buat ringkasan isi dokumen untuk notebook `[Nama/UUID]`."* |
| **Kueri Literatur** | `notebook_query` | *"Tanyakan ke notebook `[Nama/UUID]` perbandingan metode baseline dan metode usulan dari paper yang ada."* |
| **Tambah Sumber URL** | `source_add_url` | *"Tambahkan URL paper `https://arxiv.org/abs/2301.00001` ke notebook `[Nama/UUID]`."* |
| **Tambah Teks / Catatan** | `source_add_text` | *"Tambahkan catatan hasil eksperimen ini sebagai sumber teks ke notebook `[Nama/UUID]`."* |
| **Tambah Google Drive** | `source_add_drive` | *"Tambahkan dokumen Google Drive ID `<file_id>` ke notebook `[Nama/UUID]`."* |
| **Refresh Token Sesi** | `auth_refresh` | *"Refresh sesi autentikasi NotebookLM MCP saya."* |

> [!TIP]
> Anda tidak perlu menghafal UUID notebook. Cukup minta asisten menampilkan `notebook_list` atau sebutkan judul notebooknya, dan asisten akan memetakan UUID yang tepat secara otomatis.
