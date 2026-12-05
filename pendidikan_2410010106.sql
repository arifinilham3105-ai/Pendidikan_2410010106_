-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Waktu pembuatan: 05 Des 2026 pada 13.43
-- Versi server: 5.7.44
-- Versi PHP: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Basis data: `pendidikan_2410010106`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `area_rayon`
--

CREATE TABLE `area_rayon` (
  `id_area_rayon` int(3) NOT NULL,
  `nama_area_rayon` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `area_rayon`
--

INSERT INTO `area_rayon` (`id_area_rayon`, `nama_area_rayon`) VALUES
(111, 'Banjarmasin'),
(222, 'Rayon Banjarbaru'),
(333, 'Marabahann');

-- --------------------------------------------------------

--
-- Struktur dari tabel `jadwan_unas`
--

CREATE TABLE `jadwan_unas` (
  `id_jadwal_unas` varchar(3) NOT NULL,
  `id_mata_pelajaran` int(2) NOT NULL,
  `tanggal_ujian` date NOT NULL,
  `hari_ujian` varchar(10) NOT NULL,
  `waktu_ujian` time NOT NULL,
  `nama_mata_pelajaran` varchar(25) NOT NULL,
  `program_jurusan` varchar(25) NOT NULL,
  `id_user_member` int(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `jadwan_unas`
--

INSERT INTO `jadwan_unas` (`id_jadwal_unas`, `id_mata_pelajaran`, `tanggal_ujian`, `hari_ujian`, `waktu_ujian`, `nama_mata_pelajaran`, `program_jurusan`, `id_user_member`) VALUES
('J01', 1, '2026-11-02', 'Senin', '08:00:00', 'Matematika', 'RPL', 1),
('J02', 2, '2026-12-02', 'Kamis', '08:00:00', 'PBO', 'TI', 2),
('J03', 3, '2026-12-02', 'Senin', '08:00:00', 'IOT', 'TI', 3),
('J04', 4, '2026-12-12', 'Selasa', '08:00:00', 'Maching Learning', 'SI', 4);

-- --------------------------------------------------------

--
-- Struktur dari tabel `mata_pelajaran`
--

CREATE TABLE `mata_pelajaran` (
  `id_mata_pelajaran` int(2) NOT NULL,
  `nama_mata_pelajaran` varchar(20) NOT NULL,
  `kode_uji` int(2) NOT NULL,
  `jumlah_soal` int(2) NOT NULL,
  `nama_pendek` varchar(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `mata_pelajaran`
--

INSERT INTO `mata_pelajaran` (`id_mata_pelajaran`, `nama_mata_pelajaran`, `kode_uji`, `jumlah_soal`, `nama_pendek`) VALUES
(1, 'Matematika', 101, 45, 'MTK'),
(2, 'Bahasa Indonesia', 102, 40, 'BINDO');

-- --------------------------------------------------------

--
-- Struktur dari tabel `nama_sekolah`
--

CREATE TABLE `nama_sekolah` (
  `nomor_induk_sekolah` int(4) NOT NULL,
  `id_user_member` int(3) NOT NULL,
  `jenis_sekolah` varchar(5) NOT NULL,
  `nama_sekolah` varchar(30) NOT NULL,
  `status_sekolah` varchar(10) NOT NULL,
  `id_area_rayon` int(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `nama_sekolah`
--

INSERT INTO `nama_sekolah` (`nomor_induk_sekolah`, `id_user_member`, `jenis_sekolah`, `nama_sekolah`, `status_sekolah`, `id_area_rayon`) VALUES
(101, 1, 'SMA', 'SMAN1', 'NEGERI', 111),
(102, 2, 'SMK', 'SMKN2', 'NEGERI', 2222);

--
-- Indeks untuk tabel yang dibuang
--

--
-- Indeks untuk tabel `area_rayon`
--
ALTER TABLE `area_rayon`
  ADD PRIMARY KEY (`id_area_rayon`);

--
-- Indeks untuk tabel `jadwan_unas`
--
ALTER TABLE `jadwan_unas`
  ADD PRIMARY KEY (`id_jadwal_unas`),
  ADD UNIQUE KEY `id_user_member` (`id_user_member`),
  ADD UNIQUE KEY `id_mata_pelajaran` (`id_mata_pelajaran`),
  ADD UNIQUE KEY `id_user_member_2` (`id_user_member`),
  ADD UNIQUE KEY `id_user_member_3` (`id_user_member`),
  ADD KEY `id_user_member_4` (`id_user_member`);

--
-- Indeks untuk tabel `mata_pelajaran`
--
ALTER TABLE `mata_pelajaran`
  ADD PRIMARY KEY (`id_mata_pelajaran`);

--
-- Indeks untuk tabel `nama_sekolah`
--
ALTER TABLE `nama_sekolah`
  ADD PRIMARY KEY (`nomor_induk_sekolah`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
