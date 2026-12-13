# GreenSA Inn & Training Center — Database & Information System

Proyek perancangan basis data relasional dan sistem informasi berbasis web untuk operasional **GreenSA Inn & Training Center**, dikerjakan sebagai proyek akhir mata kuliah **Basis Data** (Program Studi Sistem Informasi, UIN Sunan Ampel Surabaya).

## Arsitektur & Kontribusi Utama
* **Database Modeling (PowerDesigner):** Pembuatan *Conceptual Data Model* (`.cdm`), *Physical Data Model* (`.pdm`), dan *Entity Relationship Diagram* (ERD) yang tervalidasi.
* **Database Implementation (MySQL):** Pembuatan skema tabel, relasi *primary/foreign key*, dan inisialisasi data (`greensa.sql`).
* **System Documentation:** Penyusunan laporan analisis kebutuhan sistem dan rancangan database lengkap.

## Aset & Dokumen di Repository Ini
* `greensa.sql` — Skrip SQL pembuatan tabel dan relasi basis data.
* `ERD_GreenSA_Inn.jpg` — Diagram *Entity Relationship* sistem.
* `greensainn.cdm` & `greensainn.pdm` — File pemodelan data konseptual dan fisik.
* `Laporan_Sistem_Informasi_GreenSA_Inn.docx` — Laporan dokumentasi proyek.
* File konfigurasi proyek (`composer.json`, `package.json`, `vite.config.js`, `.env.example`).

## Preview Entity Relationship Diagram (ERD)
![ERD GreenSA Inn](ERD_GreenSA_Inn.jpg)

## Tech Stack
- **Database & Modeling:** MySQL, SAP PowerDesigner (`.cdm` / `.pdm`)
- **Backend & Frontend:** PHP (Laravel), JavaScript, Vite

## Cara Menjalankan Database
1. Buka **phpMyAdmin** atau klien MySQL pilihan Anda.
2. Buat database baru bernama `greensa` (atau sesuai konfigurasi koneksi).
3. Import file `greensa.sql` untuk membentuk seluruh tabel dan relasi.
