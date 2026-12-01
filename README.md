# Tugas Praktikum Kelompok Minggu 10: Database Security
**Mata Kuliah:** Sistem Basis Data (CAK2CAB3)  
**Program Studi:** S1 Informatika – Telkom University Surabaya  
**Kelompok:** Kelompok 3  

---

## 📋 Daftar Anggota & Pembagian Tugas
*(Silakan lengkapi Nama, NIM, dan peran masing-masing anggota sebelum dikumpulkan)*

1. **[Nama Anggota 1]** (`[NIM]`) – Perancangan Skema, Analisis CIA Triad, & Pembukaan Demo
2. **[Nama Anggota 2]** (`[NIM]`) – Implementasi RBAC, Column-Level Privilege, View, & Stored Procedure
3. **[Nama Anggota 3]** (`[NIM]`) – Implementasi DAC (`GRANT OPTION`/`CASCADE`) & Enkripsi `pgcrypto`
4. **[Nama Anggota 4]** (`[NIM]`) – Simulasi SQL Injection (Python) & Mitigasi Kebocoran Kueri Agregasi

---

## 🔗 Link Video Demo
* **URL Video:** `https://[ISI_LINK_YOUTUBE_UNLISTED_ATAU_GDRIVE_PUBLIC_DI_SINI]`
* **Durasi:** Maksimal 7 menit

---

## 📂 Struktur Isi File ZIP (`TugasKelompok10_Kelompok3.zip`)
1. `Laporan_Tubes_Minggu10_Database_Security.pdf` — Laporan lengkap Langkah 1 sampai 9 beserta bukti *screenshot* dan analisis (maks. 15 halaman).
2. `klinik_sehat_security.sql` — Skrip SQL lengkap (DDL, DML 10 baris data dummy, RBAC, View, Stored Procedure, DAC, Enkripsi `pgcrypto`, dan kueri agregasi) yang dapat dijalankan ulang dari awal tanpa *error*.
3. `login_rawan.py` — Program simulasi login Python yang rentan terhadap serangan SQL Injection (*string concatenation*).
4. `login_aman.py` — Program simulasi login Python yang aman menggunakan *prepared statement* (`%s`).
5. `README.md` — Dokumentasi panduan menjalankan proyek.

---

## 🚀 Cara Menjalankan Proyek

### 1. Prasyarat Sistem
* **PostgreSQL 14+** (dengan ekstensi `pgcrypto` aktif)
* **Python 3.x** beserta library `psycopg2` (atau `psycopg`)
  ```bash
  pip install psycopg2-binary
  ```

### 2. Menjalankan Skrip Database (`klinik_sehat_security.sql`)
1. Buka terminal / SQL Shell (`psql`) dan login sebagai superuser `postgres`.
2. Jalankan file SQL dari awal:
   ```sql
   \i 'path/ke/file/klinik_sehat_security.sql'
   ```
   *(Pastikan seluruh perintah berjalan berurutan tanpa error).*

### 3. Menjalankan Simulasi SQL Injection (Langkah 8)
1. Pastikan tabel `users` sudah terisi minimal 1 akun (misal: `admin` / `admin123`).
2. Sesuaikan konfigurasi koneksi database (`dbname`, `user`, `password`, `host`) di dalam `login_rawan.py` dan `login_aman.py`.
3. Jalankan versi rawan:
   ```bash
   python login_rawan.py
   ```
   *Masukkan Username:* `admin`  
   *Masukkan Password:* `' OR '1'='1`  
   *(Hasil: Login berhasil menembus sistem).*
4. Jalankan versi aman:
   ```bash
   python login_aman.py
   ```
   *Masukkan Username:* `admin`  
   *Masukkan Password:* `' OR '1'='1`  
   *(Hasil: Login ditolak karena input diperlakukan sebagai string literal).*
