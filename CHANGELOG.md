# Changelog — Template Research 🚀

Semua perubahan penting pada infrastruktur riset ini akan dicatat di file ini.

## [v1.2.3] — 2026-12-16

### Added
- **Universal Cross-Agent Entry Points (`AGENTS.md` & `CLAUDE.md`)**: Menambahkan berkas instruksi root universal untuk Antigravity, Claude Code, Codex, dan Cursor, lengkap dengan aturan *Experiment Comprehension Gate*, *Locked Files Guardrail*, *No Unauthorized Graphify Sync*, *No Raw LaTeX Macros in Plain Chat*, serta tabel *On-Demand Context Pointers*.
- **Critical Peer Partnership Rules (`.agents/AGENTS.md`)**: Menambahkan blok `<RULE[user_persona_and_peer_partnership]>` universal (prinsip *Why over What*, *Adversarial Intellectual Honesty*, gaya komunikasi *Peer*, dan *Analisis Dulu, Baru Jawab*) tanpa hardcode identitas/hardware pengguna.
- **Portable `word-mcp-live` Setup**: Menambahkan panduan portabel `supportFiles/word_mcp_live_setup.md` (`uvx`, `uv tool install`, dan fallback `$HOME\thesis_venv`) serta skrip Windows PowerShell 5.1 `scripts/setup_word_mcp.ps1` untuk registrasi aman ke `%USERPROFILE%\.gemini\config\mcp_config.json`.

### Changed
- **NotebookLM MCP Guide Modernization (`supportFiles/notebooklm_mcp_setup.md`)**: Memperbarui panduan dari `notebooklm-mcp-cli` Python ke `@m4ykeldev/notebooklm-mcp` berbasis Node.js/`npx` (`npx -y @m4ykeldev/notebooklm-mcp serve` & `auth`) yang lintas platform dan bebas konflik venv.
- **Update Engine Tiering & Non-Destructive Migration (`scripts/update_infra.py`, `.agents/workflows/update-infra.md`, `update_prompt.md`, `gemini.md`)**: Mendaftarkan `AGENTS.md` dan `supportFiles/word_mcp_live_setup.md` ke `tier2_patterns`, menambahkan migrasi 2 lapis non-destruktif `gemini.md` -> `AGENTS.md` (`migrate_gemini_to_agents()` + *Post-Update Handshake*), serta menyinkronkan *Onboarding Protocol* untuk menulis ke `gemini.md` dan `AGENTS.md` sekaligus.
- **Registry & Manifest Sync**: Memperbarui `supportFiles/FILE_INDEX.md`, menaikkan versi `gemini.md` ke `v1.2.3`, serta menyegarkan baseline SHA-256 pada `.agents/infra_manifest.json`.

## [v1.2.2] — 2026-09-29

### Added
- **Universal Sempro & Thesis Revision Guide**: Menambahkan dokumen `supportFiles/revisi_sempro/laporan_komparasi_bab_handoff.md` yang memuat pedoman komprehensif struktur logika Bab 1, 2, dan 3, formula UPOD, prinsip *formula purge*, checklist kesiapan sidang, serta benang merah (*golden thread*) antar-bab.
- Pendaftaran berkas panduan sempro ke dalam `supportFiles/FILE_INDEX.md`.

### Changed
- Pembaruan versi global di `gemini.md` ke v1.2.2.
- **Cross-Platform Manifest & Sync Optimization**: Pembaruan menyeluruh pada `.agents/infra_manifest.json` (termasuk sinkronisasi file v1.2.1 yang terlewat) dan peningkatan fleksibilitas separator path (`/` dan `\`) pada lookup manifest di `scripts/update_infra.py`.

## [v1.2.1] — 2026-07-04

### Added
- **Caveman Mode Integration**: Mengintegrasikan mode Caveman (*token-saving terse mode*) untuk tugas teknis harian.
- **Explicit Global Decision Tree**: Merombak total `AGENTS.md` menjadi 4-Tier Decision Tree (Human-Writer, ML-Diagnostic, Blueprint, Caveman) yang tervalidasi menggunakan *array keyword* bilingual.
- **ML-Diagnostic Mode**: Mode khusus baru untuk investigasi *Root Cause Analysis* metrik ML tanpa tebakan koding prematur.
- **Split-Output Feature**: Aturan baru yang mengizinkan AI menggunakan gaya Caveman (untuk teknis) dan Akademik (untuk teori) secara bersamaan dalam satu respons.

### Changed
- Penyesuaian `setup_docx_infra.ps1` (pembersihan komentar & pembaruan minor).
- Pembaruan versi global di `gemini.md` ke v1.2.1.

## [v1.2.0] — 2026-06-29

### Added
- **V2 Update Engine (Robust Architecture)**: Perombakan total skrip `update_infra.py` menjadi arsitektur 4-Fase Transaksional. Mengadopsi mekanisme *Three-Way Merge* (`difflib`) dan sistem *Manifest* (`infra_manifest.json`) berbasis *SHA-256 hash* untuk melindungi kustomisasi pengguna secara mutlak (mencegah *overwrite* membabi-buta) saat melakukan sinkronisasi dengan hulu (*upstream*).
- **NotebookLM Deep Integration (Mandatory)**: Kini **mewajibkan** seluruh pengguna untuk menginstal dan melakukan setup `notebooklm-mcp` di awal. Sistem juga mengotomatiskan pembuatan notebook utama via MCP `notebook_create` saat *onboarding* serta mendirikan alur kerja `/sync-notebooklm` untuk sinkronisasi referensi lokal-cloud dua arah (*bi-directional*).
- **Revision Tracker**: *Workflow* `/revision-tracker` untuk membedah, melacak, dan membuat skala prioritas manajemen catatan revisi dari penguji sidang secara instan.
- **Modular FAQ Foundation**: Struktur basis pengetahuan terpisah di `supportFiles/faq/` dengan *template* generik (algoritma, arsitektur, hardware) guna memaksimalkan akurasi *GraphRAG* dan efisiensi penarikan konteks.

### Changed
- Pembaruan `gemini.md` (Penyertaan Primary Notebook ID dan pemicu wajib *Reference Sync Guard* pada siklus hidup *agent*).
- Peningkatan visibilitas `README.md` (Menyoroti integrasi NBLM sebagai *Killer Feature* di puncak fitur andalan).

## [v1.1.3] — 2026-06-23

### Added
- **MAXIMUM REASONING MODE**: Mengekstrak dan menyematkan protokol kognitif AI (Perceive, Critique, Socratic Layer, Uncertainty Check) secara permanen ke dalam file konteks lokal `gemini.md` untuk menjamin ketajaman analisis asisten.
- **Smart Merge & Update Transparency**: Peningkatan pada skrip `update_infra.py` yang kini dapat menggabungkan (merge) aturan AI terbaru ke `gemini.md` tanpa mereset identitas skripsi pengguna, serta menampilkan log *Changelog* terbaru langsung di terminal pasca-pembaruan.

## [v1.1.2] — 2026-06-19

### Added
- **IDE Marketplace Configuration**: Menambahkan panduan awal (Langkah 0) untuk migrasi dari Open VSX ke official VS Code Marketplace di `GETTING_STARTED.md`.
- **Python Venv Registration Guide**: Menambahkan instruksi eksplisit untuk mendaftarkan path *virtual environment* ke ekstensi Python di `GETTING_STARTED.md` agar terdeteksi secara otomatis oleh IDE.

### Changed
- **NotebookLM MCP Version Bump**: Memperbarui instruksi instalasi versi `notebooklm-mcp-cli` dari `0.6.13` menjadi `0.7.1` pada panduan `supportFiles/notebooklm_mcp_setup.md`.

## [v1.1.1] — 2026-06-05

### Added
- **Python-Native Update Engine**: Menambahkan skrip baru `scripts/update_infra.py` untuk mengotomatisasi pembaruan infrastruktur repositori dengan penanganan *cross-platform* (Windows, macOS, Linux).
- **Pre-check Versioning**: Menambahkan sistem deteksi versi online sebelum mengunduh ZIP untuk menghindari pembaruan redundan dan memberikan konfirmasi *force update*.
- **Post-Update Smoke Testing**: Rangkaian tes pasca-pembaruan untuk memvalidasi kesiapan paket `scienceskillscommon` dan fungsionalitas Node.js `docx`.

### Changed
- **update-infra Workflow Optimization**: Memotong dan menyederhanakan kode PowerShell yang panjang pada `.agents/workflows/update-infra.md` menjadi panggilan langsung ke mesin pembaruan Python-native.

## [v1.1.0] — 2026-06-05

### Added
- **Windows Compatibility for Science Skills**: Menambahkan penanganan kompatibilitas platform Windows (`win32`) menggunakan `msvcrt` dan `threading.Lock` di dalam paket utilitas bersama `scienceskillscommon` untuk menggantikan modul `fcntl` (Unix-only).
- **scienceskillscommon Package**: Menambahkan paket baru `scienceskillscommon` (tanpa tanda hubung) untuk mendistribusikan kode utilitas bersama tanpa kendala import di environment python/uv.
- **Academic Writing & Safety Protocols in gemini.md**: Mengadopsi pedoman penulisan akademik yang ketat (Zero Colon/Semicolon in Prose, Zero Em-dash, Zero Space Table, UPOD Structure, Physical Reference Verification) serta protokol keamanan asisten (Execution Safety, New File Indexing, Glossary, dan Commit Log).

### Changed
- **Science Skills Update**: Memperbarui dependensi inline, tool sources, dan baris import di modul `literature-search-arxiv` dan `literature-search-openalex` agar merujuk ke paket `scienceskillscommon`.
- **arXiv API Endpoints**: Mengubah protocol endpoint arXiv API dari `http` ke `https` untuk keamanan dan reliabilitas.

## [v1.0.9] — 2026-05-28

### Added
- **NotebookLM MCP Technical Guide**: Menyusun panduan setup, autentikasi (PowerShell & direct path), troubleshooting (mismatch jalur Python dan cookie kedaluwarsa), serta penggunaan perkakas model (`notebook_list`, `notebook_describe`, `notebook_query`, `source_add`) pada `supportFiles/notebooklm_mcp_setup.md` dengan sanitasi total dari data privat.

### Changed
- **Proactive Integration Rules**: Menambahkan pedoman proaktif pada konstitusi AI `gemini.md` dan `README.md` agar agen AI dapat mendeteksi, menawarkan, dan mengoperasikan perkakas `notebooklm-mcp` secara mandiri dalam melakukan deep literature research.
- **Central File Indexing**: Mendaftarkan panduan `notebooklm_mcp_setup.md` ke dalam indeks repositori global `supportFiles/FILE_INDEX.md` di bawah sub-bagian **🔄 Sync & Infrastructure**.
- **User Guide Alignment**: Memperbarui berkas panduan utama **[HOW_TO_USE_ANTIGRAVITY.md](HOW_TO_USE_ANTIGRAVITY.md)** untuk mendokumentasikan kedua metode integrasi NotebookLM (Hybrid Workflow & Direct MCP Server) secara lengkap bagi pengguna akhir.

## [v1.0.8] — 2026-05-26

### Added
- **Walkthrough Merge Protocol (MANDATORY)**: Mengintegrasikan aturan penggabungan berkas walkthrough secara kumulatif ke dalam berkas `gemini.md` konstitusi asisten AI.
- **Sanitized Walkthrough Activity Log**: Menginisialisasi dan mencatat sesi log kumulatif pertama di [`supportFiles/walkthrough.md`](supportFiles/walkthrough.md) secara steril dan generik untuk distribusi publik.
- **Onboarding-First Auditor Protocol**: Merombak Auditor di `gemini.md` agar memicu interview terarah (9-pertanyaan) secara interaktif untuk mengisi identitas riset secara otomatis saat mendeteksi placeholder, alih-alih memblokir keras sesi di awal.
- **Self-Bootstrapping Update (Pivot Protocol)**: Menambahkan protokol pivoting (Step 1.5) di `update-infra.md` agar setelah unduhan repositori terbaru selesai ke folder jembatan, agen langsung beralih mengeksekusi alur kerja pembaruan baru dari folder tersebut.

### Changed
- **Adaptive Document Referencing**: Mengubah seluruh pranala berkas absolut (`file:///g:/Project/Template/`) pada berkas `gemini.md` menjadi pranala relatif yang adaptif terhadap repositori lokal pengguna akhir.
- **Dynamic Environment Resilience**: Memperbaiki skrip `setup_env.ps1` agar mendeteksi interpreter Python secara adaptif (`python`, `py`, atau `python3`) dan memindahkan path OneDrive `sync_word.ps1` ke berkas terpisah `supportFiles/word_sync_config.json` agar konfigurasi pengguna tidak tertimpa saat pembaruan infrastruktur.

### Removed
- **PDF Announcement Architecture**: Menghapus seluruh berkas biner selebaran rilis `supportFiles/announcement_v1.0.7.pdf` beserta skrip penyusunnya `scripts/generate_announcement_pdf.py` demi meminimalkan ukuran repositori dan menjaga fokus pada berkas teks/markdown yang bersih.

## [v1.0.7] — 2026-05-25

### Added
- **Academic Literature Search Skills**: Menambahkan *skills* riset ilmiah global `literature-search-arxiv`, `literature-search-openalex`, dan `science_skills_common` secara lokal ke dalam repositori.
- **Advanced Support Guides**: Mengintegrasikan 5 dokumen pendukung generik berstandar tinggi ke folder `supportFiles/` (`thesis_writing_guide.md`, `UNIVERSAL_THESIS_AI_GUIDE.md`, `GRAPHRAG_GUIDE.md`, `DOCX_SYNC_GUIDE.md`, `FILE_INDEX.md`).
- **Venv-First Path Activation**: Menyelaraskan seluruh path eksekusi skrip sinkronisasi dan Word agar merujuk ke *virtual environment* terpusat `$HOME\thesis_venv` sesuai dengan alur kerja asli `setup_env.ps1`.

### Fixed
- **Universal Sanitization**: Melakukan pembersihan menyeluruh secara mandiri untuk menghapus data pribadi (Syahril, NIM, Kelas) dan spesifik proyek (EcoBin, MobileNet, YOLOv8) dari seluruh file yang baru disalin.

## [v1.0.6] — 2026-05-23

### Added
- **Local Ingestion of pptx & xlsx**: Memindahkan seluruh berkas *skill* global `pptx` dan `xlsx` ke direktori lokal `.agents/skills/` agar terintegrasi penuh ke dalam repositori riset portabel.
- **Dynamic Skill Junctioning SOP**: Pembersihan otomatis tanda pengenal pribadi serta pembuatan *Directory Junction* Windows (`/j`) untuk mengarahkan 11 berkas *skills* global ke versi lokal secara terintegrasi secara *real-time*.

### Fixed
- **Docx Validation Hotfix**: Injeksi parameter `encoding="utf-8"` saat pembacaan berkas XML di validator untuk mencegah kegagalan *decoding* `'charmap'` pada Windows default codepage.
- **Generic Docx Skill Sync**: Sinkronisasi penuh seluruh skrip pengaman Word (`pack.py`, `unpack.py`, `sync_check.py`, `extract_docx.py`) dalam bentuk generik ke repositori lokal.
- **Sterile Documentation Sync**: Mengintegrasikan `SKILL.md` generik baru yang bersih dari *path* pribadi dan tersemat dengan otomatisasi interpretasi virtual environment (*Dynamic Setup Protocol*).

## [v1.0.5] — 2026-05-23

### Added
- **Dynamic Setup Protocol**: Implementasi sistem deteksi environment virtual otomatis untuk Agent. Memungkinkan penyesuaian path Python secara lokal tanpa merusak standarisasi repositori publik.
- **Agent-Led Environment Configuration**: Instruksi baru yang mewajibkan Agent melakukan scanning (`.venv`, `.venv_ecobin`, dll) dan menawarkan opsi interpreter kepada user jika terdeteksi placeholder `[PYTHON_PATH_PLACEHOLDER]`.

### Changed
- **Universal Sanitization**: Pembersihan total informasi sensitif dan path hardcoded (e.g., nama user lokal, venv spesifik) dari skill `docx` untuk keamanan distribusi publik.
- **Docx Skill Synchronization**: Integrasi perbaikan kritis pada `ImageRun` (mandatory type extension) dan penanganan *File Lock* via *Shadow Packaging* (Word Desktop compatibility).

## [v1.0.4] — 2026-04-29

### Added
- **Surgical XML Math Equation Insertion**: Panduan teknis baru untuk injeksi rumus matematika (`OMath`) secara presisi ke dalam struktur XML Word menggunakan font **Cambria Math**.
- **LaTeX-to-XML Mapping SOP**: Standar operasional untuk konversi manual notasi matematika kompleks (superscript, subscript, fraction) ke format OOXML.
- **Interactive Math Workflow**: Protokol keamanan 2-tahap (Draft -> Verify -> Surgical Convert) untuk mencegah kerusakan file saat melakukan injeksi rumus matematika.
- **Infra Audit Dashboard**: Protokol mandatori untuk transparansi update infrastruktur via tabel perbandingan otomatis.

## [v1.0.3] — 2026-04-28

### Added
- **Precise Code Extraction**: Penambahan skrip `extract_code.py` untuk ekstraksi blok kode karakter-per-karakter dari XML Word secara presisi.
- **High-Fidelity Docx SOP**: Sinkronisasi skill `docx` dengan standar global (Audit-Draft-Build-Verify).
- **Safe-Grafting Hotfix**: Injeksi protokol keamanan update-infra langsung ke `gemini.md` untuk menjamin backup otomatis.
- **Infra Audit Dashboard**: Sistem pelaporan update interaktif via Artifact untuk transparansi penuh sebelum melakukan overwriting file.

### Changed
- Hardening workflow `/update-infra` dengan protokol **Smart Audit & Backup** untuk melindungi kustomisasi user.

## [v1.0.2] — 2026-04-26

### Added
- **Smart Extractor V2.5 (High-Octane Parallel)**: Arsitektur baru menggunakan `ProcessPoolExecutor` untuk pemanfaatan 100% CPU core saat ekstraksi PDF massal.
- **Markdown Data Appendix**: Seluruh ekstraksi tabel kini dikonversi otomatis menjadi tabel Markdown yang disisipkan di akhir file `.md` hasil ekstraksi.
- **Dual-Mirror Renaming**: Protokol penamaan identik antara PDF di `references/` dan asisten `.md` di `supportFiles/extracted_pdfs/`.

### Changed
- Refaktor workflow `/extract-metrics` untuk menggunakan sistem `DATA APPENDIX` yang lebih presisi (Zero Hallucination logic).
- Menghapus skrip ekstraksi single-thread yang usang.

## [v1.0.1] — 2026-04-25

### Added
- **Heartbeat Protocol**: Prosedur pengecekan update otomatis yang proaktif setiap kali sesi dimulai.
- **Agentic Initiative**: Implementasi semantic triggers pada seluruh skill/persona.
- **Universal Sterilization**: Pembersihan total kode spesifik agar repo 100% template-agnostik.
- **Draw.io Workflow**: Penomoran SOP Diagram baru (`supportFiles/SOP_DIAGRAMS.md`).

## [v1.0.0] — 2026-04-25

### Added
- **Auto-Update System**: Integrasi AI Auditor di `gemini.md` untuk cek update otomatis via URL GitHub.
- **Workflow /update-infra**: Sistem pencangkokan (grafting) infrastruktur mandiri (Git-less friendly).
- **Comprehensive Audit**: Workflow `/check-sync` untuk deteksi inkonsistensi parameter riset antara Markdown vs Word.
- **Enhanced Global Brain**: Skrip `update_global_brain.py` dengan deteksi folder dinamis (`Path.home`).
- **New Utility Scripts**: `apply_obsidian_colors.py`, `official_vault_export.py`, dan `audit_prose_sync.py`.

### Changed
- **Modular Skills**: Local Skill `graphify` dipindahkan ke `.agents/skills/graphify/` agar lebih portabel.
- **AI Audit Protocol**: Pengetatan aturan onboarding di `gemini.md` (mandatori `setup_docx_infra.ps1`).

### Fixed
- Menghapus referensi skrip usang `inject_docx_xml.py` dan beralih ke sistem `docx` Node.js yang lebih stabil.
- Memperbaiki path hardcoded agar 100% sterile untuk distribusi pengguna baru.

---

*"Build smarter, write faster, research deeper."*
