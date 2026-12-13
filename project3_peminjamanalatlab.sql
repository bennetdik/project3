-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 12 Des 2026 pada 15.47
-- Versi server: 10.11.16-MariaDB
-- Versi PHP: 8.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Basis data: `project3_peminjamanalatlab`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `alat`
--

CREATE TABLE `alat` (
  `kode` varchar(30) NOT NULL,
  `nama` varchar(120) NOT NULL,
  `id_kategori` int(11) NOT NULL,
  `kondisi` varchar(50) NOT NULL,
  `tersedia` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `alat`
--

INSERT INTO `alat` (`kode`, `nama`, `id_kategori`, `kondisi`, `tersedia`) VALUES
('AL001', 'Laptop ASUS Core i5', 1, 'Baik', 0),
('AL002', 'PC Desktop Lab', 1, 'Baik', 1),
('AL003', 'Arduino Uno Kit', 1, 'Baik', 1),
('AL004', 'Raspberry Pi 4 Kit', 1, 'Baik', 1),
('AL005', 'Kabel LAN (UTP) + Crimping', 2, 'Baik', 0),
('AL006', 'Switch Hub 8 Port', 2, 'Baik', 1),
('AL007', 'Router Mikrotik hEX', 2, 'Baik', 0),
('AL008', 'Kamera Digital Canon', 3, 'Baik', 1),
('AL009', 'Tripod Kamera', 3, 'Baik', 1),
('AL010', 'Proyektor Mini', 3, 'Rusak Berat', 0),
('AL011', 'Wireless Access Point TP-Link', 2, 'Baik', 0),
('AL012', 'Fiber Optic Media Converter', 2, 'Baik', 1),
('AL013', 'LAN Tester RJ45', 2, 'Baik', 0),
('AL014', 'Multimeter Digital', 1, 'Baik', 1),
('AL015', 'Crimping Tool & Stripper', 2, 'Rusak Ringan', 0),
('AL016', 'Drawing Tablet Huion', 3, 'Baik', 0),
('AL017', 'Microphone Clip-On Wireless', 3, 'Baik', 1),
('AL018', 'Webcam Logitech Full HD', 3, 'Baik', 1),
('AL019', 'Solder Listrik + Dudukan', 1, 'Baik', 0),
('AL020', 'Access Point Cisco Aironet', 2, 'Rusak Ringan', 0);

-- --------------------------------------------------------

--
-- Struktur dari tabel `detail_peminjaman`
--

CREATE TABLE `detail_peminjaman` (
  `id_detail` int(11) NOT NULL,
  `id_transaksi` varchar(20) NOT NULL,
  `kode_alat` varchar(30) NOT NULL,
  `status_alat` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `detail_peminjaman`
--

INSERT INTO `detail_peminjaman` (`id_detail`, `id_transaksi`, `kode_alat`, `status_alat`) VALUES
(1, 'T001', 'AL001', 'dipinjam'),
(2, 'T001', 'AL002', 'dikembalikan'),
(3, 'T002', 'AL003', 'dikembalikan'),
(4, 'T002', 'AL004', 'dikembalikan'),
(5, 'T003', 'AL005', 'dipinjam'),
(6, 'T004', 'AL006', 'dikembalikan'),
(7, 'T005', 'AL007', 'dipinjam'),
(8, 'T005', 'AL013', 'dipinjam'),
(9, 'T006', 'AL008', 'dikembalikan'),
(10, 'T006', 'AL009', 'dikembalikan'),
(11, 'T007', 'AL011', 'dipinjam'),
(12, 'T007', 'AL012', 'dikembalikan'),
(13, 'T008', 'AL014', 'dikembalikan'),
(14, 'T009', 'AL016', 'dipinjam'),
(15, 'T010', 'AL017', 'dikembalikan'),
(16, 'T010', 'AL018', 'dikembalikan'),
(17, 'T011', 'AL019', 'dipinjam'),
(18, 'T012', 'AL018', 'dikembalikan'),
(19, 'T013', 'AL004', 'dikembalikan');

-- --------------------------------------------------------

--
-- Struktur dari tabel `kategori_alat`
--

CREATE TABLE `kategori_alat` (
  `id_kategori` int(11) NOT NULL,
  `nama_kategori` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `kategori_alat`
--

INSERT INTO `kategori_alat` (`id_kategori`, `nama_kategori`) VALUES
(2, 'Perangkat Jaringan'),
(1, 'Perangkat Komputasi'),
(3, 'Perangkat Multimedia');

-- --------------------------------------------------------

--
-- Struktur dari tabel `log_aktivitas`
--

CREATE TABLE `log_aktivitas` (
  `id_log` int(11) NOT NULL,
  `waktu` datetime NOT NULL,
  `pesan` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `log_aktivitas`
--

INSERT INTO `log_aktivitas` (`id_log`, `waktu`, `pesan`) VALUES
(1, '2026-11-07 09:00:00', 'Mahasiswa 25001 Ahmad Fauzi ditambahkan'),
(2, '2026-11-07 09:01:00', 'Mahasiswa 25002 Budi Santoso ditambahkan'),
(3, '2026-11-07 09:02:00', 'Mahasiswa 25003 Citra Dewi ditambahkan'),
(4, '2026-11-07 09:03:00', 'Mahasiswa 25004 Deni Pratama ditambahkan'),
(5, '2026-11-07 09:04:00', 'Mahasiswa 25005 Eka Rahmawati ditambahkan'),
(6, '2026-11-07 09:05:00', 'Mahasiswa 25006 Fajar Nugraha ditambahkan'),
(7, '2026-11-07 09:06:00', 'Mahasiswa 25007 Gita Lestari ditambahkan'),
(8, '2026-11-07 09:07:00', 'Mahasiswa 25008 Hadi Kurniawan ditambahkan'),
(9, '2026-11-07 09:08:00', 'Mahasiswa 25009 Indah Permata ditambahkan'),
(10, '2026-11-07 09:09:00', 'Mahasiswa 25010 Joko Susilo ditambahkan'),
(11, '2026-11-07 09:10:00', 'Mahasiswa 25011 Kiki Amelia ditambahkan'),
(12, '2026-11-07 09:11:00', 'Mahasiswa 25012 Lutfi Hakim ditambahkan'),
(13, '2026-11-07 09:12:00', 'Mahasiswa 25013 Maya Sari ditambahkan'),
(14, '2026-11-07 09:13:00', 'Mahasiswa 25014 Nanda Saputra ditambahkan'),
(15, '2026-11-07 09:14:00', 'Mahasiswa 25015 Olivia Putri ditambahkan'),
(16, '2026-11-07 09:15:00', 'Mahasiswa 25016 Panji Hidayat ditambahkan'),
(17, '2026-11-07 09:16:00', 'Mahasiswa 25017 Qonita Zahra ditambahkan'),
(18, '2026-11-07 09:17:00', 'Mahasiswa 25018 Rian Ardianto ditambahkan'),
(19, '2026-11-07 09:18:00', 'Mahasiswa 25019 Siti Nurhaliza ditambahkan'),
(20, '2026-11-07 09:19:00', 'Mahasiswa 25020 Taufik Hidayat ditambahkan'),
(21, '2026-11-08 10:00:00', 'Alat AL001 Laptop ASUS Core i5 ditambahkan'),
(22, '2026-11-08 10:01:00', 'Alat AL002 PC Desktop Lab ditambahkan'),
(23, '2026-11-08 10:02:00', 'Alat AL003 Arduino Uno Kit ditambahkan'),
(24, '2026-11-08 10:03:00', 'Alat AL004 Raspberry Pi 4 Kit ditambahkan'),
(25, '2026-11-08 10:04:00', 'Alat AL005 Kabel LAN (UTP) + Crimping ditambahkan'),
(26, '2026-11-08 10:05:00', 'Alat AL006 Switch Hub 8 Port ditambahkan'),
(27, '2026-11-08 10:06:00', 'Alat AL007 Router Mikrotik hEX ditambahkan'),
(28, '2026-11-08 10:07:00', 'Alat AL008 Kamera Digital Canon ditambahkan'),
(29, '2026-11-08 10:08:00', 'Alat AL009 Tripod Kamera ditambahkan'),
(30, '2026-11-08 10:09:00', 'Alat AL010 Proyektor Mini ditambahkan'),
(31, '2026-11-08 10:10:00', 'Alat AL011 Wireless Access Point TP-Link ditambahkan'),
(32, '2026-11-08 10:11:00', 'Alat AL012 Fiber Optic Media Converter ditambahkan'),
(33, '2026-11-08 10:12:00', 'Alat AL013 LAN Tester RJ45 ditambahkan'),
(34, '2026-11-08 10:13:00', 'Alat AL014 Multimeter Digital ditambahkan'),
(35, '2026-11-08 10:14:00', 'Alat AL015 Crimping Tool & Stripper ditambahkan'),
(36, '2026-11-08 10:15:00', 'Alat AL016 Drawing Tablet Huion ditambahkan'),
(37, '2026-11-08 10:16:00', 'Alat AL017 Microphone Clip-On Wireless ditambahkan'),
(38, '2026-11-08 10:17:00', 'Alat AL018 Webcam Logitech Full HD ditambahkan'),
(39, '2026-11-08 10:18:00', 'Alat AL019 Solder Listrik + Dudukan ditambahkan'),
(40, '2026-11-08 10:19:00', 'Alat AL020 Access Point Cisco Aironet ditambahkan');

-- --------------------------------------------------------

--
-- Struktur dari tabel `mahasiswa`
--

CREATE TABLE `mahasiswa` (
  `nim` varchar(20) NOT NULL,
  `nama` varchar(120) NOT NULL,
  `no_hp` varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `mahasiswa`
--

INSERT INTO `mahasiswa` (`nim`, `nama`, `no_hp`) VALUES
('25001', 'Ahmad Fauzi', '081234567890'),
('25002', 'Budi Santoso', '081234567891'),
('25003', 'Citra Dewi', '081234567892'),
('25004', 'Deni Pratama', '081234567893'),
('25005', 'Eka Rahmawati', '081234567894'),
('25006', 'Fajar Nugraha', '081234567895'),
('25007', 'Gita Lestari', '081234567896'),
('25008', 'Hadi Kurniawan', '081234567897'),
('25009', 'Indah Permata', '081234567898'),
('25010', 'Joko Susilo', '081234567899'),
('25011', 'Kiki Amelia', '081234567800'),
('25012', 'Lutfi Hakim', '081234567801'),
('25013', 'Maya Sari', '081234567802'),
('25014', 'Nanda Saputra', '081234567803'),
('25015', 'Olivia Putri', '081234567804'),
('25016', 'Panji Hidayat', '081234567805'),
('25017', 'Qonita Zahra', '081234567806'),
('25018', 'Rian Ardianto', '081234567807'),
('25019', 'Siti Nurhaliza', '081234567808'),
('25020', 'Taufik Hidayat', '081234567809');

-- --------------------------------------------------------

--
-- Struktur dari tabel `transaksi_peminjaman`
--

CREATE TABLE `transaksi_peminjaman` (
  `id_transaksi` varchar(20) NOT NULL,
  `nim_peminjam` varchar(20) NOT NULL,
  `tgl_pinjam` date NOT NULL,
  `tgl_tenggat` date NOT NULL,
  `status` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `transaksi_peminjaman`
--

INSERT INTO `transaksi_peminjaman` (`id_transaksi`, `nim_peminjam`, `tgl_pinjam`, `tgl_tenggat`, `status`) VALUES
('T001', '25001', '2026-11-01', '2026-11-08', 'sebagian dikembalikan'),
('T002', '25002', '2026-10-20', '2026-10-27', 'selesai'),
('T003', '25003', '2026-11-03', '2026-11-10', 'dipinjam'),
('T004', '25004', '2026-10-25', '2026-10-30', 'selesai'),
('T005', '25005', '2026-11-02', '2026-11-06', 'dipinjam'),
('T006', '25006', '2026-10-28', '2026-11-04', 'selesai'),
('T007', '25007', '2026-11-04', '2026-11-11', 'sebagian dikembalikan'),
('T008', '25008', '2026-10-15', '2026-10-18', 'selesai'),
('T009', '25009', '2026-11-05', '2026-11-12', 'dipinjam'),
('T010', '25010', '2026-11-01', '2026-11-05', 'selesai'),
('T011', '25002', '2026-11-06', '2026-11-09', 'dipinjam'),
('T012', '25001', '2026-11-07', '2026-11-14', 'selesai'),
('T013', '25003', '2026-10-10', '2026-10-12', 'selesai');

--
-- Indeks untuk tabel yang dibuang
--

--
-- Indeks untuk tabel `alat`
--
ALTER TABLE `alat`
  ADD PRIMARY KEY (`kode`),
  ADD KEY `fk_alat_kategori` (`id_kategori`);

--
-- Indeks untuk tabel `detail_peminjaman`
--
ALTER TABLE `detail_peminjaman`
  ADD PRIMARY KEY (`id_detail`),
  ADD KEY `fk_detail_transaksi` (`id_transaksi`),
  ADD KEY `fk_detail_alat` (`kode_alat`);

--
-- Indeks untuk tabel `kategori_alat`
--
ALTER TABLE `kategori_alat`
  ADD PRIMARY KEY (`id_kategori`),
  ADD UNIQUE KEY `nama_kategori` (`nama_kategori`);

--
-- Indeks untuk tabel `log_aktivitas`
--
ALTER TABLE `log_aktivitas`
  ADD PRIMARY KEY (`id_log`);

--
-- Indeks untuk tabel `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD PRIMARY KEY (`nim`);

--
-- Indeks untuk tabel `transaksi_peminjaman`
--
ALTER TABLE `transaksi_peminjaman`
  ADD PRIMARY KEY (`id_transaksi`),
  ADD KEY `fk_transaksi_mahasiswa` (`nim_peminjam`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `detail_peminjaman`
--
ALTER TABLE `detail_peminjaman`
  MODIFY `id_detail` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT untuk tabel `kategori_alat`
--
ALTER TABLE `kategori_alat`
  MODIFY `id_kategori` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `log_aktivitas`
--
ALTER TABLE `log_aktivitas`
  MODIFY `id_log` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `alat`
--
ALTER TABLE `alat`
  ADD CONSTRAINT `fk_alat_kategori` FOREIGN KEY (`id_kategori`) REFERENCES `kategori_alat` (`id_kategori`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `detail_peminjaman`
--
ALTER TABLE `detail_peminjaman`
  ADD CONSTRAINT `fk_detail_alat` FOREIGN KEY (`kode_alat`) REFERENCES `alat` (`kode`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_detail_transaksi` FOREIGN KEY (`id_transaksi`) REFERENCES `transaksi_peminjaman` (`id_transaksi`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `transaksi_peminjaman`
--
ALTER TABLE `transaksi_peminjaman`
  ADD CONSTRAINT `fk_transaksi_mahasiswa` FOREIGN KEY (`nim_peminjam`) REFERENCES `mahasiswa` (`nim`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
