# Tugas Praktikum Kelompok Minggu 10: Database Security
**Mata Kuliah:** Sistem Basis Data (CAK2CAB3)  
**Program Studi:** S1 Informatika – Telkom University Surabaya  
**Studi Kasus:** Database "Klinik Sehat" (PostgreSQL 14+)  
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
- **URL Video:** `https://[ISI_LINK_YOUTUBE_UNLISTED_ATAU_GDRIVE_PUBLIC_DI_SINI]`
- **Durasi:** Maksimal 7 menit (Pastikan akses publik / *anyone with the link can view*)

---

## 📂 Struktur Isi Repositori & Arsip Pengumpulan
1. `Laporan_Tubes_Minggu10_Database_Security.pdf` — Laporan lengkap Langkah 1 sampai 9 beserta bukti *screenshot* dan analisis (maks. 15 halaman, wajib disertakan di arsip ZIP LMS).
2. `klinik_sehat.sql` — Skrip SQL lengkap (DDL, DML 10 baris data dummy, RBAC, View, Stored Procedure, DAC, Enkripsi `pgcrypto`, dan kueri agregasi) yang dapat dijalankan ulang dari awal tanpa *error*.
3. `db_config.py` — Modul koneksi database PostgreSQL yang membaca konfigurasi dari `.env` (atau input terminal interaktif) agar aman diunggah ke GitHub.
4. `login_rawan.py` — Program simulasi login Python yang rentan terhadap serangan SQL Injection (*string concatenation*).
5. `login_aman.py` — Program simulasi login Python yang aman menggunakan *prepared statement* (`%s`).
6. `.env.example` & `.gitignore` — Template konfigurasi *environment variables* dan aturan pengecualian Git agar kredensial rahasia tidak ikut terunggah.
7. `README.md` — Dokumentasi proyek, panduan instalasi, dan naskah video demonstrasi.

---

## 🚀 Cara Menjalankan Proyek (Versi Aman GitHub)

### 1. Prasyarat Sistem & Konfigurasi Keamanan (`.env`)
1. Pastikan **PostgreSQL 14+** (dengan ekstensi `pgcrypto`) dan **Python 3.x** sudah terinstal.
2. Instal library konektor PostgreSQL untuk Python:
   ```bash
   pip install psycopg2-binary
   ```
3. Salin file `.env.example` menjadi `.env` di direktori proyek:
   ```bash
   cp .env.example .env
   ```
4. Buka file `.env` dan sesuaikan `DB_PASSWORD` serta `ENCRYPTION_KEY` dengan konfigurasi lokal Anda.  
   *(Catatan: File `.env` otomatis diabaikan oleh Git melalui `.gitignore`, sehingga password lokal Anda tidak akan bocor saat di-push ke GitHub).*

### 2. Menjalankan Skrip Database (`klinik_sehat.sql`)
1. Buka terminal / SQL Shell (`psql`) dan login sebagai superuser `postgres`.
2. Sesuaikan placeholder `CHANGE_ME_...` di dalam `klinik_sehat.sql` (jika diperlukan), lalu jalankan dari awal:
   ```sql
   \i 'D:/sbdtb/w10security/klinik_sehat.sql'
   ```

### 3. Menjalankan Simulasi SQL Injection (Langkah 8)
1. Pastikan tabel `users` sudah terisi akun uji coba dari `klinik_sehat.sql` (misal: `admin`).
2. Jalankan **versi rawan**:
   ```bash
   python login_rawan.py
   ```
   *Masukkan Username:* `admin`  
   *Masukkan Password:* `' OR '1'='1`  
   *(Hasil: `Login BERHASIL!` — Serangan berhasil menembus sistem).*
3. Jalankan **versi aman**:
   ```bash
   python login_aman.py
   ```
   *Masukkan Username:* `admin`  
   *Masukkan Password:* `' OR '1'='1`  
   *(Hasil: `Login DITOLAK!` — Input diperlakukan murni sebagai string literal).*

---

## 🎬 Panduan Action & Naskah Video Demo (Maks. 7 Menit)

> **Persiapan Sebelum Rekam:**
> * Perbesar ukuran font terminal (`psql` dan PowerShell/VS Code) ke ukuran **16–18** agar perintah dan tulisan `ERROR: permission denied` terbaca jelas.
> * Siapkan *cheat sheet* perintah SQL di Notepad/VS Code agar tinggal *copy-paste* dan tidak membuang durasi karena salah ketik.
> * Pastikan semua anggota (3–4 orang) bersuara dan bergantian tampil/*share screen*.
> * Siapkan file `.env` lokal terlebih dahulu agar skrip Python langsung terhubung ke PostgreSQL tanpa perlu mengetik password berulang kali saat rekaman.

### SEGMEN 1: Pembukaan & Konsep Dasar (00:00 – 00:45)
**Pemeran:** Anggota 1  

* **🖥️ ACTION (Tampilkan di Layar):**
  Tampilkan halaman pertama Laporan PDF (Judul, Nama/NIM kelompok, dan Link Video) lalu *scroll* singkat ke Skema Tabel & Tabel Analisis Ancaman (CIA Triad).
* **🎙️ YANG DIBACA & DIJELASKAN:**
  > "Assalamualaikum warahmatullahi wabarakatuh. Halo semuanya, kami dari Kelompok 3 mata kuliah Sistem Basis Data Telkom University Surabaya. Perkenalkan saya [Nama], bersama rekan-rekan saya [Sebutkan nama anggota 2, 3, 4].  
  > Pada video ini kami akan mendemonstrasikan implementasi keamanan basis data pada studi kasus **Database Klinik Sehat** menggunakan PostgreSQL. Sebelumnya, seluruh pegawai klinik mengakses database menggunakan satu akun superuser yang sama, sehingga melanggar aspek *Confidentiality*, *Integrity*, dan *Availability* (CIA Triad)—misalnya resepsionis bisa mengintip diagnosis pasien dan kasir bisa memanipulasi tagihan.  
  > Untuk mengatasinya, kami menerapkan RBAC, pembatasan akses per kolom, View, Stored Procedure, DAC, enkripsi `pgcrypto`, serta pencegahan SQL Injection. Mari kita masuk ke demonstrasi teknisnya."

---

### SEGMEN 2: RBAC, Column-Level Privilege, View & Stored Procedure (00:45 – 02:45)
**Pemeran:** Anggota 2  

#### 1. Uji RBAC (Langkah 2)
* **🖥️ ACTION:**
  ```sql
  \c klinik_sehat maya
  SELECT diagnosis FROM rekam_medis;
  ```
  *(Tunjukkan muncul pesan `ERROR: permission denied for table rekam_medis`).*
* **🎙️ NARASI:**
  > "Baik, saya akan mendemonstrasikan Langkah 2 hingga Langkah 5. Pertama adalah **RBAC**. Kami sudah membuat 5 role sesuai matriks kewenangan dan menugaskannya ke masing-masing user tanpa memberikan privilege langsung ke user.  
  > Sekarang saya login sebagai **Maya** dengan role `manajer`. Ketika Maya mencoba membaca data sensitif diagnosis pasien dengan `SELECT diagnosis FROM rekam_medis;`, sistem langsung menolak dengan pesan *permission denied*."

#### 2. Uji Column-Level Privilege & Stored Procedure (Langkah 3 & 5)
* **🖥️ ACTION:**
  ```sql
  \c klinik_sehat tono
  UPDATE pembayaran SET total = 0 WHERE id_bayar = 1;
  CALL bayar_lunas(2);
  SELECT * FROM pembayaran WHERE id_bayar = 2;
  ```
  *(Tunjukkan `UPDATE total` ditolak dan `CALL bayar_lunas(2)` mengubah `status` menjadi `'LUNAS'`).*
* **🎙️ NARASI:**
  > "Selanjutnya pada Langkah 3 dan 5, saya login sebagai **Tono** dengan role `kasir`. Pada tabel `pembayaran`, kasir hanya diberi hak `UPDATE` khusus pada kolom `status`. Saat Tono mencoba memanipulasi kolom `total` menjadi 0, aksesnya ditolak.  
  > Untuk transaksi yang lebih aman, kami menggunakan Stored Procedure `bayar_lunas`. Saat Tono memanggil `CALL bayar_lunas(2);`, status tagihan berubah menjadi `LUNAS`. Cara ini jauh lebih aman dibanding hak `UPDATE` langsung karena logika perubahan dikunci di dalam prosedur, sehingga kasir tidak bisa mengubah kolom lain atau memanipulasi klausa `WHERE` secara sembarangan."

#### 3. Uji View (Langkah 4)
* **🖥️ ACTION:**
  ```sql
  \c klinik_sehat dr_ani
  SELECT * FROM v_pasien_dokter LIMIT 3;
  SELECT * FROM pasien;
  ```
* **🎙️ NARASI:**
  > "Terakhir pada Langkah 4, saya login sebagai **dr_ani**. Dokter membutuhkan identitas pasien namun tidak boleh melihat NIK. Ketika `dr_ani` mengakses `v_pasien_dokter`, data pasien tampil tanpa kolom NIK. Namun saat mencoba mengakses tabel fisik `pasien` secara langsung, sistem menolaknya."

---

### SEGMEN 3: DAC & Enkripsi NIK dengan `pgcrypto` (02:45 – 04:30)
**Pemeran:** Anggota 3  

#### 1. Uji DAC: GRANT OPTION, RESTRICT & CASCADE (Langkah 6)
* **🖥️ ACTION:**
  ```sql
  \c klinik_sehat budi
  GRANT SELECT ON dokter TO dr_ani WITH GRANT OPTION;

  \c klinik_sehat dr_ani
  GRANT SELECT ON dokter TO dr_rio;

  \c klinik_sehat budi
  REVOKE SELECT ON dokter FROM dr_ani RESTRICT;
  REVOKE SELECT ON dokter FROM dr_ani CASCADE;

  \c klinik_sehat dr_rio
  SELECT * FROM dokter;
  ```
* **🎙️ NARASI:**
  > "Terima kasih. Saya akan melanjutkan ke Langkah 6 mengenai **Discretionary Access Control (DAC)**. Di sini admin **Budi** memberikan izin `SELECT` pada tabel `dokter` kepada `dr_ani` disertai `WITH GRANT OPTION`, sehingga `dr_ani` bisa meneruskan izin tersebut kepada `dr_rio`.  
  > Ketika Budi mencoba mencabut izin `dr_ani` menggunakan opsi `RESTRICT`, PostgreSQL menolaknya karena masih ada izin `dr_rio` yang bergantung padanya. Namun ketika Budi menggunakan opsi `CASCADE`, sistem berhasil mencabut izin `dr_ani` sekaligus memutus rantai izin turunan milik `dr_rio`. Terbukti saat `dr_rio` mencoba mengakses tabel `dokter`, aksesnya langsung ditolak."

#### 2. Uji Enkripsi NIK (Langkah 7)
* **🖥️ ACTION:** *(Sesuaikan kunci dekripsi dengan yang digunakan saat `INSERT`)*
  ```sql
  \c klinik_sehat postgres
  SELECT id_pasien, nama, nik FROM pasien LIMIT 3;
  SELECT id_pasien, nama, pgp_sym_decrypt(nik, 'kunci_rahasia') AS nik_asli FROM pasien LIMIT 3;
  ```
* **🎙️ NARASI:**
  > "Selanjutnya pada Langkah 7, kami mengamankan kolom NIK pada tabel `pasien` menggunakan enkripsi simetris `pgp_sym_encrypt` dari ekstensi `pgcrypto`. Ketika kolom `nik` dibaca langsung, yang muncul hanyalah karakter biner terenkripsi sehingga aman jika file database bocor. Data NIK asli hanya dapat dibaca menggunakan fungsi `pgp_sym_decrypt` dengan kunci yang valid.  
  > Sebagai catatan keamanan, kunci enkripsi dan kredensial database tidak boleh ditulis secara *hardcode* di dalam kode aplikasi agar tidak bocor saat diunggah ke repositori seperti GitHub, melainkan disimpan terpisah pada *environment variable* (`.env`) atau *Key Management Service* (KMS)."

---

### SEGMEN 4: SQL Injection, Kebocoran Agregasi & Penutup (04:30 – 06:30)
**Pemeran:** Anggota 4  

#### 1. Simulasi SQL Injection (Langkah 8)
* **🖥️ ACTION:**
  1. Tampilkan sekilas kode `login_rawan.py` (sorot bagian *string concatenation* `f"SELECT ... '{p}'"`) dan `login_aman.py` (sorot bagian *prepared statement* `%s`).
  2. Di terminal PowerShell/CMD, jalankan `login_rawan.py` dengan Username `admin` dan Password `' OR '1'='1` $\rightarrow$ `Login BERHASIL!`.
  3. Jalankan `login_aman.py` dengan input yang sama persis $\rightarrow$ `Login DITOLAK!`.
* **🎙️ NARASI:**
  > "Bagian terakhir adalah Langkah 8 dan 9. Pada Langkah 8, kami menguji serangan **SQL Injection** menggunakan dua skrip login Python yang konfigurasinya sudah dipisahkan menggunakan `.env`. Pada `login_rawan.py`, kueri disusun dengan penggabungan string biasa. Ketika kami memasukkan payload `' OR '1'='1` pada kolom password, logika `WHERE` berubah menjadi selalu bernilai *TRUE*, sehingga penyerang berhasil login tanpa mengetahui password asli.  
  > Sebaliknya, pada `login_aman.py`, kami menggunakan *prepared statement* dengan placeholder `%s`. Saat payload yang sama dimasukkan, sistem memperlakukan input tersebut murni sebagai teks biasa, bukan perintah SQL, sehingga login ditolak."

#### 2. Kebocoran Data Ringkasan & Penutup (Langkah 9)
* **🖥️ ACTION:**
  ```sql
  SELECT spesialis, COUNT(*) AS jumlah_dokter, AVG(gaji) AS rata_rata_gaji
  FROM dokter
  GROUP BY spesialis;

  SELECT spesialis, COUNT(*) AS jumlah_dokter, AVG(gaji) AS rata_rata_gaji
  FROM dokter
  GROUP BY spesialis
  HAVING COUNT(*) >= 3;
  ```
* **🎙️ NARASI:**
  > "Terakhir pada Langkah 9, kami menganalisis kebocoran data lewat kueri ringkasan. Meskipun akses ke baris individual sudah dibatasi, kueri agregasi `AVG(gaji)` berdasarkan spesialis tetap membocorkan gaji individu apabila dalam satu spesialis hanya ada 1 dokter—seperti pada spesialis Saraf di tabel ini.  
  > Solusinya, kami menerapkan kontrol ukuran kelompok minimum menggunakan klausa `HAVING COUNT(*) >= 3`, sehingga ringkasan statistik hanya ditampilkan jika mencakup minimal 3 entitas dan privasi individu tetap terjaga.  
  > Sekian demonstrasi implementasi Database Security dari Kelompok 3. Terima kasih atas perhatiannya, wassalamualaikum warahmatullahi wabarakatuh."

---

## ⚠️ Catatan Etika
Seluruh pengujian serangan SQL Injection dan eskalasi hak akses pada proyek ini hanya dilakukan pada database lokal milik sendiri untuk tujuan pembelajaran praktikum.
