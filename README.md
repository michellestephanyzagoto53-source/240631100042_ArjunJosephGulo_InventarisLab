# SIINLAB — Sistem Inventaris Laboratorium

Aplikasi web sederhana untuk mencatat barang inventaris laboratorium (nama, kode, kategori, jumlah, kondisi, lokasi, tanggal masuk).
Dibuat untuk **UAS Pemrograman CMS — Gasal 2026/2027**, Pendidikan Informatika, Universitas Trunojoyo Madura.

| | |
|---|---|
| Nama | _(isi nama kamu)_ |
| NIM | _(isi NIM kamu)_ |
| Kelas | _(5B / 5C)_ |
| Tema | (a) Aplikasi Inventaris Laboratorium |

## Teknologi
- PHP 7.4 – 8.3 (diuji di PHP 8.3)
- CodeIgniter 3.1.13
- MySQL / MariaDB (dikelola dengan phpMyAdmin)
- Bootstrap 5.3 + Bootstrap Icons, font Source Sans 3, dan qrcode-generator (semua disimpan lokal di folder `assets/`, jadi tetap jalan tanpa internet)

## Fitur
- Tampilan dashboard admin: sidebar gelap, topbar dengan pencarian cepat
- **Dashboard**: kartu statistik per kondisi, grafik jumlah unit per kategori, daftar alat yang perlu perbaikan, barang terbaru, dan sebaran alat per lokasi
- **CRUD Barang**: tambah, tampil (daftar + panel detail dengan QR kode barang), ubah, hapus
- Tab filter kondisi (Semua / Baik / Rusak Ringan / Rusak Berat) beserta jumlahnya
- **CRUD Kategori**: tambah, tampil, ubah, hapus (kategori yang masih dipakai barang tidak bisa dihapus)
- Konfirmasi sebelum hapus (modal Bootstrap)
- Validasi form: kolom wajib tidak boleh kosong, jumlah harus angka ≥ 0, kode barang dan nama kategori tidak boleh kembar
- Pesan berhasil/gagal setelah tambah, ubah, dan hapus (flashdata)
- Fitur tambahan: pencarian, filter kategori, pagination
- Tampilan responsif (bisa dipakai di HP)

## Cara Instalasi (XAMPP)

1. **Salin folder aplikasi**
   Ekstrak ZIP, lalu salin folder `inventaris_lab` ke `C:\xampp\htdocs\`
   sehingga menjadi `C:\xampp\htdocs\inventaris_lab\`.
2. **Jalankan XAMPP**: buka XAMPP Control Panel, klik **Start** pada **Apache** dan **MySQL**.
3. **Import database**
   - Buka `http://localhost/phpmyadmin`
   - Klik tab **Import** (di menu atas, tanpa memilih database apa pun)
   - Klik **Choose File / Pilih File**, pilih `inventaris_lab/database/db_inventaris_lab.sql`
   - Klik **Import** di bagian bawah
   - Database `db_inventaris_lab` (tabel `kategori` dan `barang`) akan dibuat otomatis beserta data contohnya.
4. **Cek konfigurasi database** di `application/config/database.php`:
   ```php
   'hostname' => 'localhost',
   'username' => 'root',
   'password' => '',          // isi jika MySQL kamu memakai password
   'database' => 'db_inventaris_lab',
   ```
5. **Buka aplikasi**: `http://localhost/inventaris_lab/`

> Nama folder boleh diganti (misalnya `NIM_Nama_InventarisLab`); `base_url` sudah otomatis menyesuaikan.

## Struktur Database

**Tabel `kategori`**

| Kolom | Tipe | Keterangan |
|---|---|---|
| id_kategori | INT, AUTO_INCREMENT | Primary key |
| nama_kategori | VARCHAR(100) | Wajib, unik |
| keterangan | VARCHAR(255) | Opsional |

**Tabel `barang`** (tabel utama)

| Kolom | Tipe | Keterangan |
|---|---|---|
| id_barang | INT, AUTO_INCREMENT | Primary key |
| kode_barang | VARCHAR(20) | Wajib, unik |
| nama_barang | VARCHAR(150) | Wajib |
| id_kategori | INT | Foreign key → `kategori.id_kategori` |
| jumlah | INT | Wajib, ≥ 0 |
| kondisi | ENUM('Baik','Rusak Ringan','Rusak Berat') | Wajib |
| lokasi | VARCHAR(100) | Wajib |
| tanggal_masuk | DATE | Wajib |
| keterangan | TEXT | Opsional |
| created_at / updated_at | TIMESTAMP | Otomatis |

Relasi: satu kategori punya banyak barang (one-to-many).

## Struktur MVC

```
application/
├── controllers/
│   ├── Home.php        → halaman beranda
│   ├── Barang.php      → index, detail, tambah, edit, hapus
│   └── Kategori.php    → index, tambah, edit, hapus
├── models/
│   ├── Barang_model.php    → query tabel barang (+ data statistik dashboard)
│   └── Kategori_model.php  → query tabel kategori
├── helpers/
│   └── siinlab_helper.php  → badge_kondisi(), tanggal_indo(), angka(), inisial()
└── views/
    ├── templates/header.php, footer.php  → sidebar, topbar, pesan flash, modal hapus, QR
    ├── home/index.php                    → dashboard
    ├── barang/index.php, form.php, detail.php
    ├── barang/_panel_detail.php          → kartu detail alat (dipakai 2 halaman)
    └── kategori/index.php, form.php
```

**Alur contoh (tambah barang):**
1. Pengguna membuka `index.php/barang/tambah` → CodeIgniter memanggil method `tambah()` di **Controller** `Barang`.
2. Controller memasang aturan validasi. Karena form belum dikirim, validasi gagal → controller memuat **View** `barang/form.php`.
3. Pengguna mengisi form dan klik Simpan (POST ke URL yang sama).
4. Jika validasi lolos, controller memanggil **Model** `Barang_model->insert()` yang menyimpan data ke MySQL.
5. Controller menyimpan pesan "berhasil ditambahkan" ke session (flashdata) lalu redirect ke daftar barang.

## Daftar URL

| URL | Fungsi |
|---|---|
| `/` | Beranda |
| `/index.php/barang` | Daftar barang (+ `?q=` cari, `?kategori=` dan `?kondisi=` filter, `?pilih=` alat di panel detail) |
| `/index.php/barang/tambah` | Form tambah barang |
| `/index.php/barang/edit/{id}` | Form edit barang |
| `/index.php/barang/detail/{id}` | Detail barang |
| `/index.php/barang/hapus/{id}` | Hapus barang (POST) |
| `/index.php/kategori` | Daftar kategori, tambah/edit/hapus |

## Catatan Teknis
- File di folder `system/` adalah CodeIgniter 3.1.13 bawaan, dengan sedikit penyesuaian agar tidak muncul pesan *deprecated* di PHP 8.2+: atribut `#[\AllowDynamicProperties]` pada class inti, dan perbaikan kecil di `system/libraries/Pagination.php`.
- Data di database hanya data contoh (dummy).

## Sumber & Bantuan
- CodeIgniter 3 — https://codeigniter.com/userguide3/
- Bootstrap 5 — https://getbootstrap.com/
- Bootstrap Icons — https://icons.getbootstrap.com/
- Source Sans 3 (Fontsource) — https://fontsource.org/fonts/source-sans-3
- qrcode-generator (Kazuhiko Arase, MIT) — https://github.com/kazuhikoarase/qrcode-generator
- Kode aplikasi dibuat dengan bantuan AI (Claude, Anthropic). Saya sudah mempelajari dan memahami setiap bagian kode yang dipakai.
