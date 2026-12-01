-- ============================================================================
-- PRAKTIKUM SISTEM BASIS DATA - MINGGU 10: DATABASE SECURITY
-- Studi Kasus: Database "Klinik Sehat" (PostgreSQL 14+)
-- Cara menjalankan dengan variabel dinamis (psql):
--   psql -U postgres -v secret_key="'kunci_rahasia_anda'" -v pass_budi="'budi123'" -f klinik_sehat.sql
-- Atau jalankan langsung (akan memakai nilai default yang aman untuk lokal)
-- ============================================================================

DROP DATABASE IF EXISTS klinik_sehat;
CREATE DATABASE klinik_sehat;
\c klinik_sehat

-- Mengaktifkan ekstensi enkripsi simetris
CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- ============================================================================
-- LANGKAH 1: PEMBUATAN SKEMA TABEL & DATA FIKTIF (MINIMAL 10 BARIS PER TABEL)
-- ============================================================================

-- 1. Tabel dokter (Spesialis 'Saraf' dan 'Mata' hanya memiliki 1 dokter untuk demo Langkah 9)
CREATE TABLE dokter (
    id_dokter INT PRIMARY KEY,
    nama VARCHAR(80) NOT NULL,
    spesialis VARCHAR(50),
    gaji NUMERIC(12,2)
);

-- 2. Tabel pasien (kolom nik disimpan terenkripsi menggunakan tipe BYTEA)
CREATE TABLE pasien (
    id_pasien INT PRIMARY KEY,
    nama VARCHAR(80) NOT NULL,
    nik BYTEA,
    alamat TEXT,
    no_hp VARCHAR(20)
);

-- 3. Tabel rekam_medis
CREATE TABLE rekam_medis (
    id_rm INT PRIMARY KEY,
    id_pasien INT REFERENCES pasien(id_pasien),
    id_dokter INT REFERENCES dokter(id_dokter),
    tanggal DATE NOT NULL,
    diagnosis TEXT,
    resep TEXT
);

-- 4. Tabel pembayaran
CREATE TABLE pembayaran (
    id_bayar INT PRIMARY KEY,
    id_rm INT REFERENCES rekam_medis(id_rm),
    total NUMERIC(12,2),
    status VARCHAR(10) CHECK (status IN ('BELUM', 'LUNAS'))
);

-- 5. Tabel users (untuk simulasi login & pengujian SQL Injection pada Langkah 8)
CREATE TABLE users (
    id_user SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    role VARCHAR(30) NOT NULL
);

-- Pengisian 10 baris data fiktif pada tabel dokter
INSERT INTO dokter (id_dokter, nama, spesialis, gaji) VALUES
(1, 'dr. Ani Wijaya, Sp.S', 'Saraf', 15000000.00),
(2, 'dr. Rio Pratama, Sp.M', 'Mata', 13000000.00),
(3, 'dr. Bagus Santoso, Sp.KK', 'Kulit', 11000000.00),
(4, 'dr. Clara Dewi, Sp.KK', 'Kulit', 11500000.00),
(5, 'dr. Dimas Saputra', 'Umum', 8000000.00),
(6, 'dr. Eka Lestari', 'Umum', 8500000.00),
(7, 'dr. Farhan Hakim, Sp.KG', 'Gigi', 10000000.00),
(8, 'dr. Gita Permata, Sp.KG', 'Gigi', 10500000.00),
(9, 'dr. Hendra Kusuma, Sp.A', 'Anak', 12000000.00),
(10, 'dr. Indah Sari, Sp.A', 'Anak', 12500000.00);

-- Pengisian 10 baris data fiktif pada tabel pasien (NIK terenkripsi PGP simetris)
-- Catatan: Ganti 'CHANGE_ME_SECRET_KEY' dengan kunci enkripsi dari .env Anda
INSERT INTO pasien (id_pasien, nama, nik, alamat, no_hp) VALUES
(1, 'Andi Saputra', pgp_sym_encrypt('3578000000000001', 'CHANGE_ME_SECRET_KEY'), 'Jl. Ketintang No. 1', '081200000001'),
(2, 'Budi Santoso', pgp_sym_encrypt('3578000000000002', 'CHANGE_ME_SECRET_KEY'), 'Jl. Wonokromo No. 2', '081200000002'),
(3, 'Citra Lestari', pgp_sym_encrypt('3578000000000003', 'CHANGE_ME_SECRET_KEY'), 'Jl. Gayungsari No. 3', '081200000003'),
(4, 'Deni Pratama', pgp_sym_encrypt('3578000000000004', 'CHANGE_ME_SECRET_KEY'), 'Jl. Rungkut No. 4', '081200000004'),
(5, 'Eka Putri', pgp_sym_encrypt('3578000000000005', 'CHANGE_ME_SECRET_KEY'), 'Jl. Gubeng No. 5', '081200000005'),
(6, 'Fajar Nugroho', pgp_sym_encrypt('3578000000000006', 'CHANGE_ME_SECRET_KEY'), 'Jl. Darmo No. 6', '081200000006'),
(7, 'Gita Permata', pgp_sym_encrypt('3578000000000007', 'CHANGE_ME_SECRET_KEY'), 'Jl. Diponegoro No. 7', '081200000007'),
(8, 'Hendra Wijaya', pgp_sym_encrypt('3578000000000008', 'CHANGE_ME_SECRET_KEY'), 'Jl. Ahmad Yani No. 8', '081200000008'),
(9, 'Intan Sari', pgp_sym_encrypt('3578000000000009', 'CHANGE_ME_SECRET_KEY'), 'Jl. Jemursari No. 9', '081200000009'),
(10, 'Joko Susilo', pgp_sym_encrypt('3578000000000010', 'CHANGE_ME_SECRET_KEY'), 'Jl. Mulyosari No. 10', '081200000010');

-- Pengisian 10 baris data fiktif pada tabel rekam_medis
INSERT INTO rekam_medis (id_rm, id_pasien, id_dokter, tanggal, diagnosis, resep) VALUES
(1, 1, 1, '2026-10-05', 'Migrain Kronis', 'Sumatriptan 50mg'),
(2, 2, 2, '2026-10-10', 'Miopia Ringan', 'Tetes Mata Vitamin'),
(3, 3, 3, '2026-10-15', 'Dermatitis Kontak', 'Salep Hidrokortison'),
(4, 4, 5, '2026-10-20', 'ISPA Ringan', 'Paracetamol 500mg, Ambroxol'),
(5, 5, 7, '2026-10-25', 'Karies Gigi', 'Asam Mefenamat 500mg'),
(6, 6, 9, '2026-11-02', 'Demam Ringan', 'Sirup Paracetamol'),
(7, 7, 4, '2026-11-06', 'Alergi Kulit', 'Cetirizine 10mg'),
(8, 8, 6, '2026-11-11', 'Gastritis Akut', 'Omeprazole 20mg, Antasida'),
(9, 9, 8, '2026-11-16', 'Gingivitis', 'Obat Kumur Antiseptik'),
(10, 10, 10, '2026-11-21', 'Batuk Pilek', 'Vitamin C, Dekongestan');

-- Pengisian 10 baris data fiktif pada tabel pembayaran
INSERT INTO pembayaran (id_bayar, id_rm, total, status) VALUES
(1, 1, 150000.00, 'BELUM'),
(2, 2, 175000.00, 'BELUM'),
(3, 3, 220000.00, 'LUNAS'),
(4, 4, 200000.00, 'BELUM'),
(5, 5, 300000.00, 'LUNAS'),
(6, 6, 180000.00, 'LUNAS'),
(7, 7, 250000.00, 'LUNAS'),
(8, 8, 195000.00, 'LUNAS'),
(9, 9, 210000.00, 'LUNAS'),
(10, 10, 190000.00, 'LUNAS');

-- Pengisian data tabel users (untuk simulasi login Python)
INSERT INTO users (username, password, role) VALUES
('admin', 'admin_pass_placeholder', 'admin_klinik'),
('dr_ani', 'ani_pass_placeholder', 'dokter'),
('sinta', 'sinta_pass_placeholder', 'resepsionis'),
('tono', 'tono_pass_placeholder', 'kasir'),
('maya', 'maya_pass_placeholder', 'manajer');

-- ============================================================================
-- LANGKAH 2: ROLE-BASED ACCESS CONTROL (RBAC)
-- ============================================================================

DROP ROLE IF EXISTS admin_klinik, dokter, resepsionis, kasir, manajer;
CREATE ROLE admin_klinik;
CREATE ROLE dokter;
CREATE ROLE resepsionis;
CREATE ROLE kasir;
CREATE ROLE manajer;

-- Pemberian hak akses ke masing-masing role (bukan langsung ke user)
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_klinik;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO admin_klinik;
GRANT SELECT, INSERT ON rekam_medis TO dokter;
GRANT INSERT, UPDATE (nama, alamat, no_hp) ON pasien TO resepsionis;
GRANT SELECT ON pembayaran TO kasir;

-- Pembuatan akun user & penugasan role (sesuaikan password saat setup lokal)
DROP USER IF EXISTS budi, dr_ani, dr_rio, sinta, tono, maya;
CREATE USER budi WITH PASSWORD 'CHANGE_ME_BUDI' SUPERUSER CREATEROLE;
CREATE USER dr_ani WITH PASSWORD 'CHANGE_ME_ANI';
CREATE USER dr_rio WITH PASSWORD 'CHANGE_ME_RIO';
CREATE USER sinta WITH PASSWORD 'CHANGE_ME_SINTA';
CREATE USER tono WITH PASSWORD 'CHANGE_ME_TONO';
CREATE USER maya WITH PASSWORD 'CHANGE_ME_MAYA';

GRANT admin_klinik TO budi;
GRANT dokter TO dr_ani, dr_rio;
GRANT resepsionis TO sinta;
GRANT kasir TO tono;
GRANT manajer TO maya;

-- ============================================================================
-- LANGKAH 3: HAK AKSES PER KOLOM (COLUMN-LEVEL PRIVILEGE)
-- ============================================================================

GRANT SELECT, UPDATE (status) ON pembayaran TO kasir;

-- ============================================================================
-- LANGKAH 4: PENYEMBUNYIAN DATA DENGAN VIEW
-- ============================================================================

CREATE OR REPLACE VIEW v_pasien_dokter AS
SELECT id_pasien, nama, alamat, no_hp
FROM pasien;

CREATE OR REPLACE VIEW v_pendapatan_bulanan AS
SELECT DATE_TRUNC('month', rm.tanggal) AS bulan, SUM(p.total) AS total_pendapatan
FROM pembayaran p
JOIN rekam_medis rm ON p.id_rm = rm.id_rm
WHERE p.status = 'LUNAS'
GROUP BY DATE_TRUNC('month', rm.tanggal);

GRANT SELECT ON v_pasien_dokter TO dokter;
GRANT SELECT ON v_pendapatan_bulanan TO manajer;

-- ============================================================================
-- LANGKAH 5: STORED PROCEDURE UNTUK TRANSAKSI AMAN
-- ============================================================================

CREATE OR REPLACE PROCEDURE bayar_lunas(p_id_bayar INT)
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
BEGIN
    UPDATE pembayaran SET status = 'LUNAS' WHERE id_bayar = p_id_bayar;
END;
$$;

GRANT EXECUTE ON PROCEDURE bayar_lunas(INT) TO kasir;

-- ============================================================================
-- LANGKAH 6: DISCRETIONARY ACCESS CONTROL (DAC) - CONTOH SKENARIO
-- ============================================================================

GRANT ALL PRIVILEGES ON TABLE dokter TO budi WITH GRANT OPTION;

-- ============================================================================
-- LANGKAH 9: VIEW MITIGASI KEBOCORAN AGREGASI (K-ANONYMITY >= 3)
-- ============================================================================

CREATE OR REPLACE VIEW v_rata_gaji_spesialis AS
SELECT spesialis, COUNT(*) AS jumlah_dokter, AVG(gaji) AS rata_rata_gaji
FROM dokter
GROUP BY spesialis
HAVING COUNT(*) >= 3;

GRANT SELECT ON v_rata_gaji_spesialis TO manajer;
