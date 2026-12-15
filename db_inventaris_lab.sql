-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 15 Des 2026 pada 14.03
-- Versi server: 10.11.19-MariaDB
-- Versi PHP: 8.3.37

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Basis data: `db_inventaris_lab`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `barang`
--

CREATE TABLE `barang` (
  `id_barang` int(11) NOT NULL,
  `kode_barang` varchar(20) NOT NULL,
  `nama_barang` varchar(150) NOT NULL,
  `id_kategori` int(11) NOT NULL,
  `jumlah` int(11) NOT NULL DEFAULT 0,
  `kondisi` enum('Baik','Rusak Ringan','Rusak Berat') NOT NULL DEFAULT 'Baik',
  `lokasi` varchar(100) NOT NULL,
  `tanggal_masuk` date NOT NULL,
  `keterangan` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `barang`
--

INSERT INTO `barang` (`id_barang`, `kode_barang`, `nama_barang`, `id_kategori`, `jumlah`, `kondisi`, `lokasi`, `tanggal_masuk`, `keterangan`, `created_at`, `updated_at`) VALUES
(1, 'KMP-001', 'PC Desktop Core i5', 1, 20, 'Baik', 'Lab Komputer 1', '2024-08-12', 'Dipakai untuk praktikum pemrograman', '2026-12-15 12:07:10', NULL),
(2, 'KMP-002', 'Monitor LED 22 inch', 1, 20, 'Baik', 'Lab Komputer 1', '2024-08-12', NULL, '2026-12-15 12:07:10', NULL),
(3, 'KMP-003', 'Laptop Dosen', 1, 3, 'Rusak Ringan', 'Ruang Asisten', '2023-02-20', 'Satu unit baterai lemah', '2026-12-15 12:07:10', NULL),
(4, 'JRG-001', 'Switch 24 Port', 2, 2, 'Baik', 'Lab Komputer 1', '2024-01-15', NULL, '2026-12-15 12:07:10', NULL),
(5, 'JRG-002', 'Router Wi-Fi', 2, 4, 'Baik', 'Lab Komputer 2', '2024-03-05', NULL, '2026-12-15 12:07:10', NULL),
(6, 'JRG-003', 'Kabel LAN Cat6 (roll)', 2, 5, 'Baik', 'Gudang Lab', '2025-01-10', 'Per roll 305 meter', '2026-12-15 12:07:10', NULL),
(7, 'ELK-001', 'Multimeter Digital', 3, 10, 'Baik', 'Lab Elektronika', '2023-09-01', NULL, '2026-12-15 12:07:10', NULL),
(8, 'ELK-002', 'Arduino Uno R3', 3, 25, 'Baik', 'Lab Elektronika', '2025-02-14', 'Untuk praktikum IoT', '2026-12-15 12:07:10', NULL),
(9, 'ELK-003', 'Solder Listrik', 3, 8, 'Rusak Berat', 'Lab Elektronika', '2022-07-18', 'Tiga unit tidak panas', '2026-12-15 12:07:10', NULL),
(10, 'PRB-001', 'Meja Komputer', 4, 40, 'Baik', 'Lab Komputer 2', '2022-06-01', NULL, '2026-12-15 12:07:10', NULL),
(11, 'PRB-002', 'Kursi Lipat', 4, 40, 'Rusak Ringan', 'Lab Komputer 2', '2022-06-01', 'Beberapa engsel longgar', '2026-12-15 12:07:10', NULL),
(12, 'MLT-001', 'Proyektor', 5, 3, 'Baik', 'Lab Komputer 1', '2024-10-21', NULL, '2026-12-15 12:07:10', NULL),
(13, 'KMP-011', 'PC Lenovo', 1, 7, 'Baik', 'Lab Komputer1', '2026-12-15', NULL, '2026-12-15 12:24:21', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `kategori`
--

CREATE TABLE `kategori` (
  `id_kategori` int(11) NOT NULL,
  `nama_kategori` varchar(100) NOT NULL,
  `keterangan` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `kategori`
--

INSERT INTO `kategori` (`id_kategori`, `nama_kategori`, `keterangan`) VALUES
(1, 'Komputer & Laptop', 'Unit PC, laptop, dan monitor'),
(2, 'Jaringan', 'Perangkat jaringan seperti router, switch, kabel'),
(3, 'Elektronika', 'Komponen dan alat ukur elektronika'),
(4, 'Perabot', 'Meja, kursi, dan lemari laboratorium'),
(5, 'Multimedia', 'Proyektor, kamera, speaker, dan sejenisnya');

--
-- Indeks untuk tabel yang dibuang
--

--
-- Indeks untuk tabel `barang`
--
ALTER TABLE `barang`
  ADD PRIMARY KEY (`id_barang`),
  ADD UNIQUE KEY `uk_kode_barang` (`kode_barang`),
  ADD KEY `fk_barang_kategori` (`id_kategori`);

--
-- Indeks untuk tabel `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`id_kategori`),
  ADD UNIQUE KEY `uk_nama_kategori` (`nama_kategori`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `barang`
--
ALTER TABLE `barang`
  MODIFY `id_barang` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT untuk tabel `kategori`
--
ALTER TABLE `kategori`
  MODIFY `id_kategori` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `barang`
--
ALTER TABLE `barang`
  ADD CONSTRAINT `fk_barang_kategori` FOREIGN KEY (`id_kategori`) REFERENCES `kategori` (`id_kategori`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
