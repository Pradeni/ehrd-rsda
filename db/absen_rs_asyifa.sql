-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 08 Sep 2024 pada 08.57
-- Versi server: 10.4.27-MariaDB
-- Versi PHP: 8.0.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `absen_rs_asyifa`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `absen_mengajar`
--

CREATE TABLE `absen_mengajar` (
  `id_mengajar` int(11) NOT NULL,
  `id_dosen` int(11) NOT NULL,
  `nm_kegiatan` varchar(200) NOT NULL,
  `catatan` longtext NOT NULL,
  `foto` varchar(300) DEFAULT NULL,
  `longtitude` longtext NOT NULL,
  `tgl_entri` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `absen_mengajar`
--

INSERT INTO `absen_mengajar` (`id_mengajar`, `id_dosen`, `nm_kegiatan`, `catatan`, `foto`, `longtitude`, `tgl_entri`) VALUES
(1, 1, 'Materi', 'baik', '651fb7c266c78.png', '-9.15106,162.59077', '2023-10-06'),
(2, 1, 'materi 2', 'mantap', '651fb7fe0ecb4.png', '-7.15106,112.59077', '2023-10-06');

-- --------------------------------------------------------

--
-- Struktur dari tabel `ajuan_ganti_shift`
--

CREATE TABLE `ajuan_ganti_shift` (
  `id_ajuan` int(11) NOT NULL,
  `id_ptk` int(11) DEFAULT NULL,
  `tgl_ajuan` date DEFAULT NULL,
  `id_shift` int(11) DEFAULT NULL,
  `sts_approve` int(11) DEFAULT NULL,
  `sts_approve_line` int(11) DEFAULT NULL,
  `alasan` longtext DEFAULT NULL,
  `tgl_entri` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `ajuan_ganti_shift`
--

INSERT INTO `ajuan_ganti_shift` (`id_ajuan`, `id_ptk`, `tgl_ajuan`, `id_shift`, `sts_approve`, `sts_approve_line`, `alasan`, `tgl_entri`) VALUES
(3, 2, '2024-09-10', 1, 2, 2, 'Sakit', '2024-09-08');

-- --------------------------------------------------------

--
-- Struktur dari tabel `ajuan_ijin`
--

CREATE TABLE `ajuan_ijin` (
  `id_ajuan` int(11) NOT NULL,
  `id_ptk` int(11) NOT NULL,
  `tgl_pengajuan` date NOT NULL,
  `tgl_approve` datetime DEFAULT NULL,
  `tgl_approve_line` datetime DEFAULT NULL,
  `alasan` longtext NOT NULL,
  `sts_ajuan` int(11) DEFAULT NULL,
  `sts_approve_line` int(11) DEFAULT NULL,
  `sts_ijin` int(11) DEFAULT NULL,
  `file` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `ajuan_ijin`
--

INSERT INTO `ajuan_ijin` (`id_ajuan`, `id_ptk`, `tgl_pengajuan`, `tgl_approve`, `tgl_approve_line`, `alasan`, `sts_ajuan`, `sts_approve_line`, `sts_ijin`, `file`) VALUES
(7, 1, '2024-07-11', '2024-07-09 00:00:00', '2024-07-09 08:44:18', 'Flu', 2, 2, 2, '1720514658_a9dd8f07537747c9eb5a.pdf');

-- --------------------------------------------------------

--
-- Struktur dari tabel `ajuan_ijin_jamkerja`
--

CREATE TABLE `ajuan_ijin_jamkerja` (
  `id_ajuan` int(11) NOT NULL,
  `id_ptk` int(11) DEFAULT NULL,
  `tgl_ajuan` date DEFAULT NULL,
  `jam1` time DEFAULT NULL,
  `jam2` time DEFAULT NULL,
  `sts_approve` int(11) DEFAULT NULL,
  `sts_approve_line` int(11) DEFAULT NULL,
  `alasan` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `ajuan_ijin_jamkerja`
--

INSERT INTO `ajuan_ijin_jamkerja` (`id_ajuan`, `id_ptk`, `tgl_ajuan`, `jam1`, `jam2`, `sts_approve`, `sts_approve_line`, `alasan`) VALUES
(1, 2, '2024-07-10', '09:00:00', '10:00:00', 2, 2, 'Keluarga');

-- --------------------------------------------------------

--
-- Struktur dari tabel `ajuan_lembur`
--

CREATE TABLE `ajuan_lembur` (
  `id_ajuan` int(11) NOT NULL,
  `id_ptk` int(11) NOT NULL,
  `tgl_pengajuan` date NOT NULL,
  `jam1` time DEFAULT NULL,
  `jam2` time DEFAULT NULL,
  `tgl_approve` datetime DEFAULT NULL,
  `tgl_approve_line` datetime DEFAULT NULL,
  `alasan` longtext NOT NULL,
  `sts_ajuan` int(11) DEFAULT NULL,
  `sts_approve_manajer` int(11) DEFAULT NULL,
  `id_user` int(11) DEFAULT NULL,
  `id_user_line` int(11) DEFAULT NULL,
  `file` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `ajuan_lembur`
--

INSERT INTO `ajuan_lembur` (`id_ajuan`, `id_ptk`, `tgl_pengajuan`, `jam1`, `jam2`, `tgl_approve`, `tgl_approve_line`, `alasan`, `sts_ajuan`, `sts_approve_manajer`, `id_user`, `id_user_line`, `file`) VALUES
(14, 2, '2024-05-21', '18:00:00', '21:00:00', '2024-05-21 16:33:35', '2024-05-21 16:30:39', 'MEngerjakan tugas', 2, 2, 1, 1, NULL),
(16, 1, '2024-08-10', '16:00:00', '20:00:00', '2024-08-09 16:21:57', '2024-08-09 16:14:52', 'Lembur ok', 2, 2, 1, NULL, '1723194688_631842afcb3a767441f1.png');

-- --------------------------------------------------------

--
-- Struktur dari tabel `cuti`
--

CREATE TABLE `cuti` (
  `id_cuti` int(11) NOT NULL,
  `id_ptk` int(11) DEFAULT NULL,
  `tgl_cuti` date DEFAULT NULL,
  `tgl_akhircuti` date DEFAULT NULL,
  `jml_cuti` int(11) DEFAULT NULL,
  `sts_approve` int(11) DEFAULT NULL,
  `sts_approve_manajer` int(11) DEFAULT NULL,
  `id_user` int(11) DEFAULT NULL,
  `id_user_line` int(11) DEFAULT NULL,
  `alasan` longtext DEFAULT NULL,
  `tgl_entri` date DEFAULT NULL,
  `tgl_approve` datetime DEFAULT NULL,
  `tgl_approve_line` datetime DEFAULT NULL,
  `sts_khusus` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `cuti`
--

INSERT INTO `cuti` (`id_cuti`, `id_ptk`, `tgl_cuti`, `tgl_akhircuti`, `jml_cuti`, `sts_approve`, `sts_approve_manajer`, `id_user`, `id_user_line`, `alasan`, `tgl_entri`, `tgl_approve`, `tgl_approve_line`, `sts_khusus`) VALUES
(29, 2, '2024-05-28', '2024-05-29', 2, 2, 2, 1, 1, 'holiday', '2024-05-21', '2024-05-23 14:02:50', '2024-05-21 16:40:42', NULL),
(32, 358, '2024-07-16', '2024-07-19', 4, 2, 2, NULL, NULL, 'Melahirkan', '2024-07-09', NULL, NULL, 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `gaji`
--

CREATE TABLE `gaji` (
  `id_gaji` int(11) NOT NULL,
  `id_ptk` int(11) NOT NULL,
  `id_kat_gaji` int(11) NOT NULL,
  `nominal` bigint(20) NOT NULL,
  `bln` int(11) NOT NULL,
  `thn` int(11) NOT NULL,
  `tgl_entri` date NOT NULL,
  `id_user` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `gaji`
--

INSERT INTO `gaji` (`id_gaji`, `id_ptk`, `id_kat_gaji`, `nominal`, `bln`, `thn`, `tgl_entri`, `id_user`) VALUES
(75, 2, 2, 3000000, 5, 2024, '2024-05-21', 1),
(76, 2, 3, 1000000, 5, 2024, '2024-05-21', 1),
(77, 2, 4, 500000, 5, 2024, '2024-05-21', 1),
(78, 1, 2, 8000000, 5, 2024, '2024-05-22', 1),
(79, 1, 3, 2000000, 5, 2024, '2024-05-22', 1),
(80, 1, 4, 1000000, 5, 2024, '2024-05-22', 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `gaji_approve`
--

CREATE TABLE `gaji_approve` (
  `id_approve` int(11) NOT NULL,
  `id_ptk` int(11) NOT NULL,
  `bln` int(11) NOT NULL,
  `thn` int(11) NOT NULL,
  `tgl_approve` date NOT NULL,
  `id_user` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `gaji_approve`
--

INSERT INTO `gaji_approve` (`id_approve`, `id_ptk`, `bln`, `thn`, `tgl_approve`, `id_user`) VALUES
(8, 1, 9, 2023, '2023-09-25', 1),
(9, 3, 9, 2023, '2023-09-25', 1),
(10, 2, 9, 2023, '2023-09-25', 1),
(11, 4, 9, 2023, '2023-09-25', 1),
(12, 5, 9, 2023, '2023-09-25', 1),
(13, 1, 10, 2023, '2023-12-09', 1),
(14, 3, 10, 2023, '2023-12-09', 1),
(15, 2, 10, 2023, '2023-12-09', 1),
(16, 4, 10, 2023, '2023-12-09', 1),
(17, 5, 10, 2023, '2023-12-09', 1),
(18, 6, 10, 2023, '2023-12-09', 1),
(19, 7, 10, 2023, '2023-12-09', 1),
(20, 1, 11, 2023, '2023-12-09', 1),
(21, 3, 11, 2023, '2023-12-09', 1),
(22, 2, 11, 2023, '2023-12-09', 1),
(23, 4, 11, 2023, '2023-12-09', 1),
(24, 5, 11, 2023, '2023-12-09', 1),
(25, 6, 11, 2023, '2023-12-09', 1),
(26, 7, 11, 2023, '2023-12-09', 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `jadwal_absen`
--

CREATE TABLE `jadwal_absen` (
  `id_jadwal` int(11) NOT NULL,
  `id_ptk` int(11) DEFAULT NULL,
  `tgl_jadwal` date DEFAULT NULL,
  `id_shift` int(11) DEFAULT NULL,
  `bulan` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `jadwal_absen`
--

INSERT INTO `jadwal_absen` (`id_jadwal`, `id_ptk`, `tgl_jadwal`, `id_shift`, `bulan`) VALUES
(733, 337, '2024-08-01', 1, 8),
(734, 202, '2024-08-02', 1, 8),
(735, 337, '2024-09-01', 99, 9),
(736, 337, '2024-09-02', 1, 9),
(737, 337, '2024-09-03', 1, 9),
(738, 337, '2024-09-04', 5, 9),
(739, 337, '2024-09-05', 0, 9),
(740, 337, '2024-09-06', 0, 9),
(741, 337, '2024-09-07', 0, 9),
(742, 337, '2024-09-08', 0, 9),
(743, 337, '2024-09-09', 0, 9),
(744, 337, '2024-09-10', 0, 9),
(745, 337, '2024-09-11', 0, 9),
(746, 337, '2024-09-12', 0, 9),
(747, 337, '2024-09-13', 0, 9),
(748, 337, '2024-09-14', 0, 9),
(749, 337, '2024-09-15', 0, 9),
(750, 337, '2024-09-16', 0, 9),
(751, 337, '2024-09-17', 0, 9),
(752, 337, '2024-09-18', 0, 9),
(753, 337, '2024-09-19', 0, 9),
(754, 337, '2024-09-20', 0, 9),
(755, 337, '2024-09-21', 0, 9),
(756, 337, '2024-09-22', 0, 9),
(757, 337, '2024-09-23', 0, 9),
(758, 337, '2024-09-24', 0, 9),
(759, 337, '2024-09-25', 0, 9),
(760, 337, '2024-09-26', 0, 9),
(761, 337, '2024-09-27', 0, 9),
(762, 337, '2024-09-28', 0, 9),
(763, 337, '2024-09-29', 0, 9),
(764, 337, '2024-09-30', 0, 9),
(766, 2, '2024-09-10', 1, 9);

-- --------------------------------------------------------

--
-- Struktur dari tabel `kontrak`
--

CREATE TABLE `kontrak` (
  `id_kontrak` int(11) NOT NULL,
  `id_ptk` int(11) NOT NULL,
  `sts_kontrak` int(11) NOT NULL,
  `mulai_kontrak` date NOT NULL,
  `akhir_kontrak` date NOT NULL,
  `salary` varchar(100) NOT NULL,
  `rapelan` varchar(100) NOT NULL,
  `kontrak_ke` int(11) DEFAULT NULL,
  `sts_aktif` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `kontrak`
--

INSERT INTO `kontrak` (`id_kontrak`, `id_ptk`, `sts_kontrak`, `mulai_kontrak`, `akhir_kontrak`, `salary`, `rapelan`, `kontrak_ke`, `sts_aktif`) VALUES
(9, 1, 2, '2023-12-01', '2023-12-29', '5000000', '1000000', 1, 0),
(10, 1, 2, '2023-12-30', '2024-02-29', '6000000', '1000000', 2, 1),
(12, 2, 2, '2023-12-07', '2023-12-27', '5000000', '500000', 1, 1),
(13, 4, 2, '2023-12-28', '2024-02-22', '5000000', '1000000', 1, 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `libur`
--

CREATE TABLE `libur` (
  `id_libur` int(11) NOT NULL,
  `id_ptk` int(11) NOT NULL,
  `Senin` int(11) DEFAULT NULL,
  `Selasa` int(11) DEFAULT NULL,
  `Rabu` int(11) DEFAULT NULL,
  `Kamis` int(11) DEFAULT NULL,
  `Jumat` int(11) DEFAULT NULL,
  `Sabtu` int(11) DEFAULT NULL,
  `Minggu` int(11) DEFAULT NULL,
  `tgl_entri` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `libur`
--

INSERT INTO `libur` (`id_libur`, `id_ptk`, `Senin`, `Selasa`, `Rabu`, `Kamis`, `Jumat`, `Sabtu`, `Minggu`, `tgl_entri`) VALUES
(1, 1, NULL, NULL, 1, NULL, 1, 1, 1, '2023-10-11'),
(3, 4, 1, NULL, NULL, NULL, NULL, 1, 1, '2023-10-11'),
(4, 5, NULL, NULL, 1, NULL, NULL, 1, 1, '2023-10-11'),
(5, 2, 1, NULL, NULL, NULL, 1, 1, 1, '2023-10-11');

-- --------------------------------------------------------

--
-- Struktur dari tabel `libur_besar`
--

CREATE TABLE `libur_besar` (
  `id_liburbesar` int(11) NOT NULL,
  `keterangan` varchar(100) DEFAULT NULL,
  `tgl_libur` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `libur_besar`
--

INSERT INTO `libur_besar` (`id_liburbesar`, `keterangan`, `tgl_libur`) VALUES
(5, 'Natal', '2024-03-04'),
(6, 'Natal', '2024-03-05'),
(7, 'Natal', '2024-03-01'),
(8, 'Libur Hari raya', '2024-04-04'),
(9, 'Libur Hari raya', '2024-05-18'),
(10, 'Libur Hari raya', '2024-04-06');

-- --------------------------------------------------------

--
-- Struktur dari tabel `manajer`
--

CREATE TABLE `manajer` (
  `id_manajer` int(11) NOT NULL,
  `id_ptk` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `manajer`
--

INSERT INTO `manajer` (`id_manajer`, `id_ptk`) VALUES
(4, 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `manajer_line`
--

CREATE TABLE `manajer_line` (
  `id_line` int(11) NOT NULL,
  `id_manajer` int(11) DEFAULT NULL,
  `id_ptk` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `manajer_line`
--

INSERT INTO `manajer_line` (`id_line`, `id_manajer`, `id_ptk`) VALUES
(16, 4, 2),
(21, 4, 3);

-- --------------------------------------------------------

--
-- Struktur dari tabel `r_divisi`
--

CREATE TABLE `r_divisi` (
  `id_divisi` int(11) NOT NULL,
  `nm_divisi` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `r_divisi`
--

INSERT INTO `r_divisi` (`id_divisi`, `nm_divisi`) VALUES
(1, 'HRD'),
(3, 'Finance');

-- --------------------------------------------------------

--
-- Struktur dari tabel `r_hari`
--

CREATE TABLE `r_hari` (
  `id_hari` int(11) NOT NULL,
  `nm_hari` varchar(20) NOT NULL,
  `sts_hari` int(11) NOT NULL,
  `jammasuk` time DEFAULT NULL,
  `jampulang` time DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `r_hari`
--

INSERT INTO `r_hari` (`id_hari`, `nm_hari`, `sts_hari`, `jammasuk`, `jampulang`) VALUES
(1, 'Senin', 1, '07:00:00', '16:00:00'),
(2, 'Selasa', 1, '07:00:00', '16:00:00'),
(3, 'Rabu', 1, '07:00:00', '16:00:00'),
(4, 'Kamis', 1, '07:00:00', '16:00:00'),
(5, 'Jumat', 1, '07:00:00', '13:00:00'),
(6, 'Sabtu', 1, '07:00:00', '12:00:00'),
(7, 'Minggu', 2, '00:00:00', '00:00:00');

-- --------------------------------------------------------

--
-- Struktur dari tabel `r_jenis_kontrak`
--

CREATE TABLE `r_jenis_kontrak` (
  `id_jenis_kontrak` int(11) NOT NULL,
  `nm_jenis_kontrak` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `r_jenis_kontrak`
--

INSERT INTO `r_jenis_kontrak` (`id_jenis_kontrak`, `nm_jenis_kontrak`) VALUES
(2, 'Tetap'),
(3, 'Kontrak');

-- --------------------------------------------------------

--
-- Struktur dari tabel `r_jenis_ptk`
--

CREATE TABLE `r_jenis_ptk` (
  `id_jenis_ptk` tinyint(4) NOT NULL,
  `nama_jenis_ptk` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci ROW_FORMAT=COMPACT;

--
-- Dumping data untuk tabel `r_jenis_ptk`
--

INSERT INTO `r_jenis_ptk` (`id_jenis_ptk`, `nama_jenis_ptk`) VALUES
(1, 'Dosen'),
(2, 'Karyawan');

-- --------------------------------------------------------

--
-- Struktur dari tabel `r_kat_gaji`
--

CREATE TABLE `r_kat_gaji` (
  `id_kat_gaji` int(11) NOT NULL,
  `nm_kat_gaji` varchar(100) NOT NULL,
  `id_jenis_ptk` int(11) DEFAULT NULL,
  `sts_kat_gaji` int(11) NOT NULL,
  `jns_gaji` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `r_kat_gaji`
--

INSERT INTO `r_kat_gaji` (`id_kat_gaji`, `nm_kat_gaji`, `id_jenis_ptk`, `sts_kat_gaji`, `jns_gaji`) VALUES
(2, 'Gaji Pokok', NULL, 1, 1),
(3, 'Tunjangan', NULL, 1, 1),
(4, 'Struktural', NULL, 1, 1),
(6, 'Kasbon', NULL, 1, 2),
(7, 'Pajak', NULL, 1, 2),
(8, 'Infaq', NULL, 1, 2);

-- --------------------------------------------------------

--
-- Struktur dari tabel `r_kondisi`
--

CREATE TABLE `r_kondisi` (
  `id_kondisi` int(11) NOT NULL,
  `nm_kondisi` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `r_kondisi`
--

INSERT INTO `r_kondisi` (`id_kondisi`, `nm_kondisi`) VALUES
(1, 'Baik'),
(2, 'Kurang Baik'),
(3, 'Rusak');

-- --------------------------------------------------------

--
-- Struktur dari tabel `r_lokasi`
--

CREATE TABLE `r_lokasi` (
  `id_lokasi` int(11) NOT NULL,
  `nm_lokasi` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `r_lokasi`
--

INSERT INTO `r_lokasi` (`id_lokasi`, `nm_lokasi`) VALUES
(1, 'Tempat 1'),
(3, 'Tempat 2'),
(4, 'Tempat 3');

-- --------------------------------------------------------

--
-- Struktur dari tabel `r_shift`
--

CREATE TABLE `r_shift` (
  `id_shift` int(11) NOT NULL,
  `nm_shift` varchar(20) NOT NULL,
  `jam_masuk` time NOT NULL,
  `jam_pulang` time NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `r_shift`
--

INSERT INTO `r_shift` (`id_shift`, `nm_shift`, `jam_masuk`, `jam_pulang`) VALUES
(1, 'Shift 1', '08:00:00', '14:30:00'),
(5, 'Shift 2', '14:00:00', '21:00:00');

-- --------------------------------------------------------

--
-- Struktur dari tabel `r_tapel`
--

CREATE TABLE `r_tapel` (
  `id_tapel` int(11) NOT NULL,
  `nm_tapel` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `r_tapel`
--

INSERT INTO `r_tapel` (`id_tapel`, `nm_tapel`) VALUES
(1, '2023/2024'),
(2, '2024/2025');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tweb_command_adms`
--

CREATE TABLE `tweb_command_adms` (
  `id` int(11) NOT NULL,
  `isi_command` text DEFAULT NULL,
  `status_command` varchar(50) DEFAULT NULL,
  `id_user` varchar(50) DEFAULT NULL,
  `ip_mesin` varchar(50) DEFAULT NULL,
  `tanggal_input` datetime DEFAULT NULL,
  `tanggal_return` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci ROW_FORMAT=COMPACT;

--
-- Dumping data untuk tabel `tweb_command_adms`
--

INSERT INTO `tweb_command_adms` (`id`, `isi_command`, `status_command`, `id_user`, `ip_mesin`, `tanggal_input`, `tanggal_return`) VALUES
(30, 'DATA UPDATE USERINFO PIN=601	Name=AHSAN	Password=123456789\n', NULL, '1', '192.168.0.1', '2023-09-12 11:09:29', NULL),
(31, 'DATA UPDATE USERINFO PIN=603	Name=ICA	Password=123456789\n', NULL, '1', '192.168.0.1', '2023-09-12 11:09:29', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `tweb_log_command_adms`
--

CREATE TABLE `tweb_log_command_adms` (
  `id` int(11) NOT NULL,
  `url` text DEFAULT NULL,
  `isi_command` text DEFAULT NULL,
  `return` varchar(50) DEFAULT NULL,
  `cmd` varchar(50) DEFAULT NULL,
  `serial_number` varchar(50) DEFAULT NULL,
  `tanggal_akses` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci ROW_FORMAT=COMPACT;

--
-- Dumping data untuk tabel `tweb_log_command_adms`
--

INSERT INTO `tweb_log_command_adms` (`id`, `url`, `isi_command`, `return`, `cmd`, `serial_number`, `tanggal_akses`) VALUES
(1, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360447&options=all&language=73&pushver=2.4.1&PushOptionsFlag=1', '', '', '', 'CLX8204360447', '2023-08-14 16:28:55'),
(2, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 17:44:38'),
(3, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360447&table=OPERLOG&OpStamp=9999', 'OPLOG 0	0	2023-08-14 17:43:26	0	0	0	0\nOPLOG 3	0	2023-08-14 17:43:30	55	0	0	0\n', '', '', 'CLX8204360447', '2023-08-14 17:44:38'),
(4, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 17:44:40'),
(5, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 17:44:55'),
(6, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 17:44:56'),
(7, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 17:45:11'),
(8, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 17:45:15'),
(9, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 17:45:29'),
(10, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 17:45:36'),
(11, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 17:45:48'),
(12, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 17:45:58'),
(13, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 17:46:09'),
(14, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 17:46:22'),
(15, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 17:46:31'),
(16, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 17:46:47'),
(17, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 17:46:55'),
(18, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 17:47:14'),
(19, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 17:47:20'),
(20, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 17:47:42'),
(21, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 17:47:47'),
(22, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 17:48:12'),
(23, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 17:48:15'),
(24, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 17:48:42'),
(25, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 17:48:45'),
(26, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 17:49:12'),
(27, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 17:49:15'),
(28, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 17:49:42'),
(29, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 17:49:45'),
(30, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 17:50:12'),
(31, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 17:50:15'),
(32, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 17:50:42'),
(33, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 17:50:45'),
(34, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 17:51:12'),
(35, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 17:51:15'),
(36, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 17:51:42'),
(37, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 17:51:45'),
(38, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 17:52:12'),
(39, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 17:52:15'),
(40, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 17:52:42'),
(41, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 17:52:45'),
(42, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 17:53:12'),
(43, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 17:53:15'),
(44, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 17:53:42'),
(45, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 17:53:45'),
(46, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 17:54:12'),
(47, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 17:54:15'),
(48, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 17:54:42'),
(49, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 17:54:45'),
(50, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 17:55:12'),
(51, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 17:55:15'),
(52, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 17:55:42'),
(53, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 17:55:45'),
(54, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 17:56:12'),
(55, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 17:56:15'),
(56, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 17:56:42'),
(57, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 17:56:45'),
(58, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 17:57:12'),
(59, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 17:57:15'),
(60, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 17:57:42'),
(61, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 17:57:45'),
(62, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 17:58:12'),
(63, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 17:58:16'),
(64, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 17:58:42'),
(65, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 17:58:45'),
(66, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 17:59:12'),
(67, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 17:59:15'),
(68, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 17:59:42'),
(69, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 17:59:45'),
(70, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360447&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-08-14 17:59:56	3	0	0	0\n', '', '', 'CLX8204360447', '2023-08-14 18:00:02'),
(71, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:00:12'),
(72, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:00:15'),
(73, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360463&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-08-14 18:00:14	21010001	0	0	0\n', '', '', 'CLX8204360463', '2023-08-14 18:00:19'),
(74, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:00:42'),
(75, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:00:45'),
(76, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:01:12'),
(77, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:01:16'),
(78, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:01:42'),
(79, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:01:46'),
(80, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:02:12'),
(81, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:02:16'),
(82, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:02:42'),
(83, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:02:46'),
(84, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:03:12'),
(85, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:03:16'),
(86, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:03:42'),
(87, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:03:46'),
(88, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:04:12'),
(89, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:04:16'),
(90, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:04:42'),
(91, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:04:46'),
(92, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:05:12'),
(93, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:05:16'),
(94, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:05:42'),
(95, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:05:46'),
(96, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:06:12'),
(97, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:06:16'),
(98, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:06:42'),
(99, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:06:46'),
(100, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:07:12'),
(101, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:07:16'),
(102, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:07:42'),
(103, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:07:46'),
(104, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:08:12'),
(105, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:08:16'),
(106, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:08:42'),
(107, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:08:46'),
(108, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:09:12'),
(109, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:09:16'),
(110, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:09:42'),
(111, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:09:46'),
(112, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:10:12'),
(113, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:10:16'),
(114, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360447&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-08-14 18:10:10	3	0	0	0\n', '', '', 'CLX8204360447', '2023-08-14 18:10:16'),
(115, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360463&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-08-14 18:10:20	21010001	0	0	0\n', '', '', 'CLX8204360463', '2023-08-14 18:10:24'),
(116, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:10:42'),
(117, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:10:46'),
(118, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:11:12'),
(119, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:11:16'),
(120, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:11:42'),
(121, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:11:46'),
(122, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:12:12'),
(123, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:12:15'),
(124, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:12:42'),
(125, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:12:45'),
(126, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:13:12'),
(127, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:13:16'),
(128, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:13:42'),
(129, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:13:46'),
(130, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:14:13'),
(131, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:14:16'),
(132, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:14:42'),
(133, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:14:46'),
(134, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:15:12'),
(135, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:15:16'),
(136, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:15:42'),
(137, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:15:46'),
(138, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:16:12'),
(139, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:16:15'),
(140, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:16:42'),
(141, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:16:45'),
(142, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360447&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-08-14 18:16:40	3	0	0	0\n', '', '', 'CLX8204360447', '2023-08-14 18:16:46'),
(143, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360447&table=OPERLOG&OpStamp=9999', 'OPLOG 70	0	2023-08-14 18:17:05	666	0	0	0\n', '', '', 'CLX8204360447', '2023-08-14 18:17:11'),
(144, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:17:12'),
(145, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:17:15'),
(146, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360447&table=OPERLOG&OpStamp=9999', 'USER PIN=666	Name=Test	Pri=0	Passwd=	Card=	Grp=1	TZ=0000000100000000	Verify=0	ViceCard=	StartDatetime=0	EndDatetime=0\n', '', '', 'CLX8204360447', '2023-08-14 18:17:38'),
(147, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360447&table=OPERLOG&OpStamp=9999', 'OPLOG 30	0	2023-08-14 18:17:32	666	0	0	0\nOPLOG 6	0	2023-08-14 18:17:34	666	0	0	0\n', '', '', 'CLX8204360447', '2023-08-14 18:17:42'),
(148, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:17:42'),
(149, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360447&table=OPERLOG&OpStamp=9999', 'FP PIN=666	FID=8	Size=1572	Valid=1	TMP=TdlTUzIxAAAEmpsECAUHCc7QAAAcm2kBAAAAhEcxk5okAH4PpgCaAIWVwABgAKQNDQBomqkObwBxADYPnpp2ABIP1AC9ALWU6gCHACcPAgCNmisPgQCLAJkPYpqMAFIPOgBLAEiVwACUAKEPRgChmv8PmQC+AOoNIZrBAEcPqgACADyU+QDLALIPWgDJmrcOhQDSAPIPR5riADsPtgAuADWUnQDuALYOUQD5mjgNOQAAAfkPvpoHAUAPgADNAbKXMAAOAcAPWgAKm70L4QAPAXUN9JoVAcMNtQDZAb6WjAAhAboLUgAimzULzwAoAYkOrZo1AcoMkADyAbeXrAA6AUYMtwA7my8NQwBAAXYPippBAToNngCEAbqWewBPAawMowBWmyYNQwBUAeEOgZpXAbAMzgCdAdWVqwBaAcsPtQBbm6YNO/8r34ZvUekA3w7ZCfyYJwZuhAT5+BmDHKOyApfjQZPWuDMjdZIoiemP8Xsf/coRrYsxeRmHpGOllc9oLfv9Y4tWMmWGBiNbtHt/8a5gQKem0CKuRHhhY7D7XwwL/qoPsB3cCX4Ki4/aBzsZtYN9iEWDhIMtkW+BlgDr9FJ8yeWI8/Z+IXwAhw5mHIRxfbWGXHwWmn6LiYr9E3CHseT4/9L8lYRWhPOXbIURit0HGOwu/ltyTRQqeo6GleRcAxnz2IvECqGZ4X+dgWluAJcKBqMK4IYVDJSaEODo9J2B5H5siMUNgIWpClX3yJHmFM6EEIpJfFCOQR6weKH07P9EgSmfgIBVfTH62HFeZ2Z8aAdBCmR6KpNPj3OEZQ+/hLJngICx/cn68vD/DViMACA5AccpH/YFAJcRiaDAAJeCgsLAxQsAVyGHDMBvWw0Ak+19xuZ5eMITAML+k8daiIvAwsHARVMRmrtFl8SAiDqEc/qKAwDJSj0FEQQuUZrEksHBB2l07QsA2FY9fZ/9xIgBolyMxMJNdcfLasIEAKph0zwSmrxhmpHDwgXDxWXCwcLB/8AHwMT2BACiYoDBB8IKmnJy98D//uL/VagLAGt0ZIhAfgCanHQJJxQAUHZ5EsKWdHfAwTp/AJqcew8kBwAUfiDI+sIPAH2Km5OP5nLAAwDuiuzBDprJjStd/8E7wMSJATmRTGfBO3bGW8HBgj4QAKaRVxpwaWc4CwABmCPOwUpbDQCFZen9YSr+wf9dDMWHomD7/TL9kP/NAIUyUcNpbwQAVaxaX8IFAJG0RgfD+p4Bl8E6w/3AACVZSHMOACfEg2t8WsDD/nYDAcLIR1gEAKfLN8A+xgearMsp/QUAR9Y+W1QDAIjWNAUJBNrmQH50wwvFRuOnw8Bzw/89zgC+dCrBwPhD/pgFFKwCQ4kJEDzGPcb+wlceEHwFdUBFZf77+f78/vvATlr//v3/wMA6BRQkBi36LSMQKhDCXf/Ac3DBwlDAwV/BgHh0wWDzAxQ6E0D/CBD91jomWj0HEPAZTIc+A4r3GUP9/8D5BxRAH0zB///COAUUVS9M/08FEcQzV1g0BBCnOExAAxQDWsDCAxCQgT3FnhACREw1UocAD9kAAAALRVI=\n', '', '', 'CLX8204360447', '2023-08-14 18:17:43'),
(150, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447&INFO=Ver%208.0.4.2-20200918,9,4,15,192.168.8.102,10,7,12,2,111', '', '', '', 'CLX8204360447', '2023-08-14 18:17:47'),
(151, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360447&table=ATTLOG&Stamp=9999', '666	2023-08-14 18:17:40	0	1		0	0			\n', '', '', 'CLX8204360447', '2023-08-14 18:17:47'),
(152, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:18:12'),
(153, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:18:16'),
(154, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:18:42'),
(155, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:18:46'),
(156, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:19:12'),
(157, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:19:16'),
(158, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:19:42'),
(159, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:19:45'),
(160, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:20:12'),
(161, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:20:15'),
(162, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:20:42'),
(163, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:20:45'),
(164, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:21:12'),
(165, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:21:16'),
(166, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:21:42'),
(167, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:21:46'),
(168, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:22:12'),
(169, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:22:16'),
(170, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:22:42'),
(171, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:22:46'),
(172, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:23:12'),
(173, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:23:16'),
(174, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:23:42'),
(175, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:23:45'),
(176, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:24:12'),
(177, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:24:15'),
(178, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:24:42'),
(179, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:24:45'),
(180, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:25:12'),
(181, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:25:15'),
(182, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:25:42'),
(183, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:25:45'),
(184, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:26:12'),
(185, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:26:15'),
(186, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:26:42'),
(187, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:26:46'),
(188, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:27:12'),
(189, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:27:16'),
(190, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:27:42'),
(191, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:27:46'),
(192, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:28:12'),
(193, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:28:16'),
(194, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:28:42'),
(195, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:28:45'),
(196, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:29:12'),
(197, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:29:15'),
(198, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:29:42'),
(199, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:29:45'),
(200, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:30:12'),
(201, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:30:15'),
(202, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:30:42'),
(203, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:30:45'),
(204, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:31:12'),
(205, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:31:15'),
(206, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:31:42'),
(207, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:31:45'),
(208, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:32:12'),
(209, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:32:15'),
(210, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:32:42'),
(211, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:32:45'),
(212, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:33:12'),
(213, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:33:16'),
(214, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:33:42'),
(215, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:33:46'),
(216, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:34:12'),
(217, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447&INFO=Ver%208.0.4.2-20200918,9,4,16,192.168.8.102,10,7,12,2,111', '', '', '', 'CLX8204360447', '2023-08-14 18:34:16'),
(218, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360447&table=ATTLOG&Stamp=9999', '666	2023-08-14 18:34:09	0	1		0	0			\n', '', '', 'CLX8204360447', '2023-08-14 18:34:16'),
(219, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:34:42'),
(220, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:34:45'),
(221, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:35:12'),
(222, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:35:15'),
(223, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:35:42'),
(224, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:35:45'),
(225, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360447&table=ATTLOG&Stamp=9999', '666	2023-08-14 18:36:00	0	1		0	0			\n', '', '', 'CLX8204360447', '2023-08-14 18:36:06'),
(226, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:36:12'),
(227, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447&INFO=Ver%208.0.4.2-20200918,9,4,17,192.168.8.102,10,7,12,2,111', '', '', '', 'CLX8204360447', '2023-08-14 18:36:16'),
(228, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:36:42'),
(229, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:36:45'),
(230, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:37:12'),
(231, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:37:15'),
(232, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:37:42'),
(233, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:37:45'),
(234, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360447&table=ATTLOG&Stamp=9999', '666	2023-08-14 18:37:49	0	1		0	0			\n', '', '', 'CLX8204360447', '2023-08-14 18:37:55'),
(235, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:38:12'),
(236, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447&INFO=Ver%208.0.4.2-20200918,9,4,18,192.168.8.102,10,7,12,2,111', '', '', '', 'CLX8204360447', '2023-08-14 18:38:16'),
(237, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:38:42'),
(238, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:38:45'),
(239, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:39:12'),
(240, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:39:15'),
(241, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:39:42'),
(242, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:39:45'),
(243, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:40:12'),
(244, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:40:15'),
(245, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:40:42'),
(246, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:40:45'),
(247, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:41:12'),
(248, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:41:15'),
(249, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:41:42'),
(250, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:41:45'),
(251, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:42:12'),
(252, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:42:15'),
(253, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:42:42'),
(254, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:42:45'),
(255, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:43:12'),
(256, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:43:15'),
(257, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:43:42'),
(258, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:43:45'),
(259, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360447&table=ATTLOG&Stamp=9999', '666	2023-08-14 18:43:52	0	1		0	0			\n', '', '', 'CLX8204360447', '2023-08-14 18:43:58'),
(260, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:44:12'),
(261, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447&INFO=Ver%208.0.4.2-20200918,9,4,19,192.168.8.102,10,7,12,2,111', '', '', '', 'CLX8204360447', '2023-08-14 18:44:16'),
(262, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:44:42'),
(263, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:44:45'),
(264, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:45:12'),
(265, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:45:15'),
(266, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:45:42'),
(267, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:45:45'),
(268, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:46:12'),
(269, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:46:15'),
(270, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:46:42'),
(271, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:46:45'),
(272, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:47:12'),
(273, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:47:15'),
(274, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:47:42'),
(275, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:47:45'),
(276, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:48:12'),
(277, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:48:15'),
(278, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:48:42'),
(279, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:48:45'),
(280, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360447&table=ATTLOG&Stamp=9999', '666	2023-08-14 18:48:55	0	1		0	0			\n', '', '', 'CLX8204360447', '2023-08-14 18:49:01'),
(281, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:49:12'),
(282, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447&INFO=Ver%208.0.4.2-20200918,9,4,20,192.168.8.102,10,7,12,2,111', '', '', '', 'CLX8204360447', '2023-08-14 18:49:16'),
(283, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:49:42'),
(284, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:49:45'),
(285, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:50:12'),
(286, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:50:15'),
(287, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:50:42'),
(288, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:50:45'),
(289, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:51:12'),
(290, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:51:15'),
(291, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:51:42'),
(292, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:51:45'),
(293, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:52:12'),
(294, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:52:15'),
(295, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:52:42'),
(296, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:52:45'),
(297, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:53:12'),
(298, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:53:15'),
(299, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:53:42'),
(300, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:53:45'),
(301, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:54:12'),
(302, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:54:15'),
(303, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360447&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-08-14 18:54:31	3	0	0	0\n', '', '', 'CLX8204360447', '2023-08-14 18:54:37'),
(304, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:54:42'),
(305, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:54:45'),
(306, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360463&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-08-14 18:55:07	21010001	0	0	0\n', '', '', 'CLX8204360463', '2023-08-14 18:55:11'),
(307, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:55:12'),
(308, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:55:15'),
(309, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:55:42'),
(310, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:55:45'),
(311, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:56:12'),
(312, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:56:15'),
(313, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:56:42'),
(314, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:56:45'),
(315, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:57:12'),
(316, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:57:15'),
(317, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:57:42'),
(318, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:57:45'),
(319, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:58:12'),
(320, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:58:15'),
(321, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:58:42'),
(322, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:58:45'),
(323, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:59:12'),
(324, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:59:15'),
(325, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 18:59:42'),
(326, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 18:59:45'),
(327, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:00:12'),
(328, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:00:15'),
(329, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360447&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-08-14 19:00:23	3	0	0	0\n', '', '', 'CLX8204360447', '2023-08-14 19:00:29'),
(330, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:00:42'),
(331, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:00:46'),
(332, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360463&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-08-14 19:00:46	21010001	0	0	0\n', '', '', 'CLX8204360463', '2023-08-14 19:00:50'),
(333, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:01:12'),
(334, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:01:16'),
(335, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:01:42'),
(336, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:01:46'),
(337, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:02:12'),
(338, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:02:16'),
(339, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:02:42'),
(340, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:02:46');
INSERT INTO `tweb_log_command_adms` (`id`, `url`, `isi_command`, `return`, `cmd`, `serial_number`, `tanggal_akses`) VALUES
(341, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:03:12'),
(342, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:03:16'),
(343, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:03:42'),
(344, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:03:46'),
(345, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:04:12'),
(346, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:04:16'),
(347, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:04:42'),
(348, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:04:46'),
(349, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:05:12'),
(350, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:05:16'),
(351, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:05:42'),
(352, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:05:46'),
(353, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:06:12'),
(354, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:06:16'),
(355, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:06:42'),
(356, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:06:46'),
(357, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:07:12'),
(358, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:07:16'),
(359, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:07:42'),
(360, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:07:46'),
(361, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:08:12'),
(362, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:08:16'),
(363, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:08:42'),
(364, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:08:46'),
(365, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:09:12'),
(366, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:09:16'),
(367, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:09:42'),
(368, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:09:46'),
(369, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:10:12'),
(370, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:10:16'),
(371, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:10:42'),
(372, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:10:46'),
(373, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:11:12'),
(374, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:11:16'),
(375, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:11:42'),
(376, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:11:46'),
(377, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:12:12'),
(378, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:12:16'),
(379, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:12:42'),
(380, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:12:46'),
(381, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:13:12'),
(382, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:13:18'),
(383, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:13:42'),
(384, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:13:47'),
(385, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:14:12'),
(386, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:14:17'),
(387, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:14:42'),
(388, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:14:47'),
(389, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:15:12'),
(390, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:15:17'),
(391, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:15:42'),
(392, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:15:47'),
(393, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:16:12'),
(394, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:16:17'),
(395, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:16:42'),
(396, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:16:47'),
(397, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:17:12'),
(398, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:17:17'),
(399, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:17:42'),
(400, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:17:47'),
(401, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:18:12'),
(402, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:18:17'),
(403, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:18:42'),
(404, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:18:47'),
(405, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:19:12'),
(406, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:19:17'),
(407, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:19:42'),
(408, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:19:47'),
(409, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:20:12'),
(410, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:20:17'),
(411, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:20:42'),
(412, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:20:47'),
(413, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:21:12'),
(414, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:21:17'),
(415, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:21:42'),
(416, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:21:47'),
(417, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:22:12'),
(418, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:22:17'),
(419, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:22:42'),
(420, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:22:47'),
(421, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:23:12'),
(422, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:23:17'),
(423, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:23:42'),
(424, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:23:48'),
(425, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:24:12'),
(426, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:24:17'),
(427, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:24:42'),
(428, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:24:47'),
(429, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:25:12'),
(430, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:25:17'),
(431, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:25:42'),
(432, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:25:47'),
(433, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:26:12'),
(434, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:26:17'),
(435, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:26:42'),
(436, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:26:47'),
(437, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:27:12'),
(438, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:27:17'),
(439, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:27:42'),
(440, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:27:47'),
(441, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:28:12'),
(442, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:28:17'),
(443, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:28:42'),
(444, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:28:47'),
(445, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:29:12'),
(446, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:29:17'),
(447, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-14 19:29:42'),
(448, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:29:47'),
(449, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:30:17'),
(450, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360447&options=all&language=73&pushver=2.4.1&PushOptionsFlag=1', '', '', '', 'CLX8204360447', '2023-08-14 19:31:17'),
(451, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360447&table=options', '~DeviceName=X609,MAC=00:17:61:11:6a:97,TransactionCount=20,~MaxAttLogCount=5,UserCount=9,~MaxUserCount=10,PhotoFunOn=1,~MaxUserPhotoCount=200,FingerFunOn=1,FPVersion=10,~MaxFingerCount=5,FPCount=4,FaceFunOn=1,FaceVersion=7,~MaxFaceCount=500,FaceCount=2,FvFunOn=0,FvVersion=3,~MaxFvCount=10,FvCount=0,PvFunOn=,PvVersion=,~MaxPvCount=,PvCount=0,Language=73,IPAddress=192.168.8.102,~Platform=ZLM60_TFT,~OEMVendor=solution,FWVersion=Ver 8.0.4.2-20200918,PushVersion=Ver 2.0.32S-20200714,RegDeviceType=,VisilightFun=,MultiBioDataSupport=,MultiBioPhotoSupport=,IRTempDetectionFunOn=0\r\n\n,MaskDetectionFunOn=,UserPicURLFunOn=,VisualIntercomFunOn=,VideoTID=,SubcontractingUpgradeFunOn=1', '', '', 'CLX8204360447', '2023-08-14 19:31:18'),
(452, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447&INFO=Ver%208.0.4.2-20200918,9,4,20,192.168.8.102,10,7,12,2,111', '', '', '', 'CLX8204360447', '2023-08-14 19:31:19'),
(453, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:31:19'),
(454, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:31:23'),
(455, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:31:30'),
(456, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:31:40'),
(457, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:31:53'),
(458, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:32:09'),
(459, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360447&table=OPERLOG&OpStamp=9999', 'OPLOG 0	0	2023-08-14 19:31:07	0	0	0	0\nOPLOG 3	0	2023-08-14 19:31:08	55	0	0	0\n', '', '', 'CLX8204360447', '2023-08-14 19:32:18'),
(460, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:32:28'),
(461, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360447&table=ATTLOG&Stamp=9999', '666	2023-08-14 19:32:23	0	1		0	0			\n', '', '', 'CLX8204360447', '2023-08-14 19:32:29'),
(462, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360447&table=ATTLOG&Stamp=9999', '3	2023-08-14 19:32:32	0	1		0	0			\n', '', '', 'CLX8204360447', '2023-08-14 19:32:38'),
(463, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360447&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-08-14 19:32:36	3	0	0	0\n', '', '', 'CLX8204360447', '2023-08-14 19:32:42'),
(464, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447&INFO=Ver%208.0.4.2-20200918,9,4,22,192.168.8.102,10,7,12,2,111', '', '', '', 'CLX8204360447', '2023-08-14 19:32:50'),
(465, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:33:15'),
(466, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:33:43'),
(467, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:34:14'),
(468, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:34:48'),
(469, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:35:25'),
(470, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:36:05'),
(471, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:36:48'),
(472, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:37:35'),
(473, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:38:24'),
(474, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:39:15'),
(475, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:40:10'),
(476, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:41:09'),
(477, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:42:08'),
(478, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:43:08'),
(479, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:44:08'),
(480, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:45:08'),
(481, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:46:08'),
(482, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:47:08'),
(483, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:48:08'),
(484, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:49:08'),
(485, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:50:08'),
(486, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:51:08'),
(487, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:52:08'),
(488, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:53:08'),
(489, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:54:08'),
(490, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:55:08'),
(491, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:56:08'),
(492, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:57:08'),
(493, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:58:08'),
(494, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 19:59:08'),
(495, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:00:08'),
(496, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:01:08'),
(497, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:02:08'),
(498, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:03:08'),
(499, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:04:08'),
(500, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:05:08'),
(501, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:06:08'),
(502, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:07:08'),
(503, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:08:08'),
(504, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:09:08'),
(505, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:10:08'),
(506, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:11:08'),
(507, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:12:08'),
(508, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:13:08'),
(509, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:14:08'),
(510, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:15:08'),
(511, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:16:08'),
(512, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:17:08'),
(513, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:18:07'),
(514, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:19:08'),
(515, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:20:08'),
(516, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:21:08'),
(517, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:22:08'),
(518, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:23:08'),
(519, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:24:08'),
(520, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:25:08'),
(521, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:26:08'),
(522, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:27:07'),
(523, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:28:08'),
(524, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:29:08'),
(525, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:30:08'),
(526, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:31:08'),
(527, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:32:08'),
(528, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:33:08'),
(529, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:34:08'),
(530, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:35:07'),
(531, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:36:08'),
(532, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:37:07'),
(533, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:38:08'),
(534, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:39:08'),
(535, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:40:07'),
(536, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:41:08'),
(537, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:42:07'),
(538, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:43:08'),
(539, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:44:07'),
(540, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:45:07'),
(541, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:46:08'),
(542, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:47:07'),
(543, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:48:08'),
(544, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:49:07'),
(545, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:50:08'),
(546, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:51:08'),
(547, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:52:07'),
(548, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:53:08'),
(549, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:54:07'),
(550, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:55:07'),
(551, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:56:08'),
(552, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:57:07'),
(553, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:58:07'),
(554, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 20:59:07'),
(555, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:00:07'),
(556, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:01:09'),
(557, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:02:09'),
(558, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:03:09'),
(559, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:04:09'),
(560, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:05:09'),
(561, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:06:08'),
(562, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:07:09'),
(563, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:08:09'),
(564, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:09:09'),
(565, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:10:08'),
(566, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:11:08'),
(567, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:12:09'),
(568, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:13:09'),
(569, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:14:08'),
(570, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:15:09'),
(571, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:16:08'),
(572, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:17:09'),
(573, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:18:09'),
(574, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:19:08'),
(575, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:20:09'),
(576, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:21:08'),
(577, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:22:09'),
(578, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:23:09'),
(579, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:24:08'),
(580, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:25:09'),
(581, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:26:08'),
(582, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:27:09'),
(583, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:28:08'),
(584, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:29:08'),
(585, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:30:09'),
(586, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:31:08'),
(587, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:32:09'),
(588, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:33:08'),
(589, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:34:08'),
(590, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:35:08'),
(591, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:36:08'),
(592, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:37:08'),
(593, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:38:08'),
(594, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:39:08'),
(595, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:40:08'),
(596, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:41:08'),
(597, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:42:08'),
(598, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:43:08'),
(599, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:44:08'),
(600, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:45:09'),
(601, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:46:08'),
(602, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:47:08'),
(603, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:48:08'),
(604, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:49:08'),
(605, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:50:09'),
(606, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:51:09'),
(607, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:52:08'),
(608, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:53:08'),
(609, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:54:08'),
(610, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:55:08'),
(611, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:56:08'),
(612, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:57:08'),
(613, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:58:08'),
(614, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 21:59:08'),
(615, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:00:08'),
(616, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:01:09'),
(617, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:02:09'),
(618, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:03:09'),
(619, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:04:09'),
(620, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:05:09'),
(621, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:06:09'),
(622, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:07:08'),
(623, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:08:09'),
(624, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:09:09'),
(625, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:10:08'),
(626, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:11:09'),
(627, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:12:08'),
(628, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:13:09'),
(629, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:14:08'),
(630, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:15:09'),
(631, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:16:09'),
(632, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:17:08'),
(633, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:18:09'),
(634, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:19:08'),
(635, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:20:09'),
(636, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:21:08'),
(637, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:22:09'),
(638, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:23:08'),
(639, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:24:09'),
(640, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:25:09'),
(641, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:26:08'),
(642, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:27:09'),
(643, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:28:08'),
(644, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:29:09'),
(645, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:30:08'),
(646, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:31:09'),
(647, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:32:08'),
(648, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:33:08'),
(649, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:34:08'),
(650, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:35:08'),
(651, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:36:08'),
(652, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:37:08'),
(653, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:38:09'),
(654, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:39:08'),
(655, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:40:08'),
(656, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:41:08'),
(657, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:42:08'),
(658, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:43:08'),
(659, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:44:08'),
(660, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:45:08'),
(661, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:46:08'),
(662, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:47:08'),
(663, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:48:08'),
(664, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:49:08'),
(665, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:50:08'),
(666, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:51:08'),
(667, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:52:08'),
(668, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:53:08'),
(669, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:54:08'),
(670, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:55:08'),
(671, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:56:08'),
(672, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:57:08'),
(673, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:58:08'),
(674, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 22:59:08'),
(675, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:00:08'),
(676, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:01:09'),
(677, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:02:09'),
(678, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:03:09'),
(679, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:04:09'),
(680, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:05:08'),
(681, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:06:09'),
(682, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:07:09'),
(683, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:08:09'),
(684, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:09:09'),
(685, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:10:09'),
(686, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:11:09'),
(687, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:12:09'),
(688, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:13:09'),
(689, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:14:09'),
(690, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:15:09'),
(691, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:16:09'),
(692, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:17:09'),
(693, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:18:09'),
(694, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:19:09'),
(695, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:20:09');
INSERT INTO `tweb_log_command_adms` (`id`, `url`, `isi_command`, `return`, `cmd`, `serial_number`, `tanggal_akses`) VALUES
(696, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:21:09'),
(697, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:22:09'),
(698, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:23:09'),
(699, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:24:09'),
(700, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:25:09'),
(701, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:26:09'),
(702, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:27:08'),
(703, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:28:09'),
(704, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:29:08'),
(705, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:30:09'),
(706, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:31:09'),
(707, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:32:09'),
(708, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:33:09'),
(709, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:34:08'),
(710, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:35:09'),
(711, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:36:08'),
(712, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:37:09'),
(713, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:38:08'),
(714, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:39:09'),
(715, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:40:09'),
(716, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:41:08'),
(717, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:42:09'),
(718, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:43:08'),
(719, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:44:09'),
(720, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:45:08'),
(721, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:46:08'),
(722, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:47:08'),
(723, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:48:08'),
(724, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:49:08'),
(725, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:50:08'),
(726, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:51:09'),
(727, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:52:08'),
(728, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:53:09'),
(729, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:54:08'),
(730, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:55:09'),
(731, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:56:08'),
(732, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:57:08'),
(733, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:58:08'),
(734, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-14 23:59:08'),
(735, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:00:08'),
(736, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:01:09'),
(737, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:02:09'),
(738, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:03:09'),
(739, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:04:09'),
(740, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:05:09'),
(741, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:06:09'),
(742, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:07:09'),
(743, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:08:09'),
(744, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:09:09'),
(745, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:10:09'),
(746, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:11:09'),
(747, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:12:09'),
(748, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:13:09'),
(749, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:14:09'),
(750, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:15:09'),
(751, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:16:09'),
(752, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:17:09'),
(753, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:18:09'),
(754, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:19:09'),
(755, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:20:09'),
(756, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:21:09'),
(757, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:22:09'),
(758, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:23:09'),
(759, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:24:09'),
(760, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:25:09'),
(761, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:26:08'),
(762, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:27:09'),
(763, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:28:09'),
(764, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:29:09'),
(765, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:30:09'),
(766, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:31:08'),
(767, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:32:09'),
(768, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:33:08'),
(769, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:34:09'),
(770, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:35:09'),
(771, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:36:09'),
(772, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:37:09'),
(773, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:38:08'),
(774, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:39:09'),
(775, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:40:08'),
(776, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:41:09'),
(777, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:42:08'),
(778, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:43:09'),
(779, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:44:08'),
(780, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:45:09'),
(781, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:46:08'),
(782, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:47:09'),
(783, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:48:08'),
(784, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:49:09'),
(785, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:50:08'),
(786, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:51:09'),
(787, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:52:08'),
(788, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:53:08'),
(789, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:54:08'),
(790, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:55:08'),
(791, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:56:08'),
(792, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:57:08'),
(793, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:58:09'),
(794, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 00:59:08'),
(795, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:00:09'),
(796, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:01:09'),
(797, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:02:09'),
(798, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:03:09'),
(799, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:04:09'),
(800, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:05:09'),
(801, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:06:09'),
(802, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:07:09'),
(803, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:08:09'),
(804, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:09:09'),
(805, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:10:09'),
(806, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:11:09'),
(807, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:12:09'),
(808, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:13:09'),
(809, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:14:09'),
(810, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:15:09'),
(811, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:16:09'),
(812, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:17:09'),
(813, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:18:09'),
(814, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:19:09'),
(815, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:20:09'),
(816, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:21:09'),
(817, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:22:09'),
(818, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:23:09'),
(819, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:24:09'),
(820, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:25:09'),
(821, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:26:08'),
(822, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:27:09'),
(823, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:28:09'),
(824, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:29:09'),
(825, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:30:09'),
(826, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:31:09'),
(827, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:32:09'),
(828, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:33:08'),
(829, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:34:09'),
(830, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:35:08'),
(831, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:36:09'),
(832, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:37:08'),
(833, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:38:09'),
(834, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:39:08'),
(835, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:40:09'),
(836, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:41:09'),
(837, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:42:08'),
(838, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:43:09'),
(839, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:44:08'),
(840, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:45:08'),
(841, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:46:08'),
(842, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:47:08'),
(843, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:48:09'),
(844, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:49:08'),
(845, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:50:09'),
(846, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:51:08'),
(847, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:52:08'),
(848, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:53:08'),
(849, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:54:08'),
(850, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:55:08'),
(851, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:56:08'),
(852, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:57:08'),
(853, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:58:08'),
(854, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 01:59:08'),
(855, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:00:08'),
(856, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:01:09'),
(857, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:02:08'),
(858, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:03:08'),
(859, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:04:08'),
(860, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:05:08'),
(861, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:06:08'),
(862, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:07:08'),
(863, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:08:09'),
(864, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:09:08'),
(865, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:10:08'),
(866, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:11:08'),
(867, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:12:08'),
(868, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:13:08'),
(869, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:14:08'),
(870, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:15:08'),
(871, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:16:08'),
(872, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:17:08'),
(873, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:18:08'),
(874, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:19:08'),
(875, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:20:08'),
(876, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:21:08'),
(877, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:22:08'),
(878, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:23:08'),
(879, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:24:08'),
(880, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:25:08'),
(881, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:26:08'),
(882, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:27:08'),
(883, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:28:08'),
(884, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:29:08'),
(885, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:30:08'),
(886, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:31:08'),
(887, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:32:08'),
(888, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:33:08'),
(889, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:34:08'),
(890, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:35:08'),
(891, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:36:08'),
(892, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:37:08'),
(893, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:38:08'),
(894, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:39:08'),
(895, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:40:08'),
(896, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:41:08'),
(897, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:42:09'),
(898, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:43:08'),
(899, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:44:08'),
(900, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:45:08'),
(901, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:46:08'),
(902, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:47:08'),
(903, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:48:08'),
(904, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:49:08'),
(905, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:50:08'),
(906, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:51:08'),
(907, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:52:08'),
(908, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:53:07'),
(909, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:54:07'),
(910, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:55:07'),
(911, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:56:08'),
(912, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:57:08'),
(913, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:58:08'),
(914, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 02:59:08'),
(915, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:00:08'),
(916, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:01:09'),
(917, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:02:09'),
(918, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:03:09'),
(919, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:04:09'),
(920, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:05:08'),
(921, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:06:09'),
(922, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:07:08'),
(923, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:08:09'),
(924, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:09:08'),
(925, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:10:08'),
(926, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:11:09'),
(927, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:12:08'),
(928, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:13:09'),
(929, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:14:08'),
(930, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:15:09'),
(931, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:16:08'),
(932, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:17:08'),
(933, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:18:08'),
(934, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:19:08'),
(935, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:20:08'),
(936, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:21:08'),
(937, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:22:09'),
(938, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:23:08'),
(939, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:24:09'),
(940, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:25:08'),
(941, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:26:09'),
(942, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:27:08'),
(943, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:28:08'),
(944, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:29:08'),
(945, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:30:08'),
(946, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:31:08'),
(947, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:32:08'),
(948, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:33:08'),
(949, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:34:08'),
(950, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:35:08'),
(951, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:36:08'),
(952, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:37:08'),
(953, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:38:08'),
(954, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:39:08'),
(955, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:40:08'),
(956, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:41:08'),
(957, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:42:08'),
(958, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:43:08'),
(959, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:44:08'),
(960, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:45:08'),
(961, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:46:08'),
(962, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:47:08'),
(963, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:48:08'),
(964, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:49:08'),
(965, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:50:08'),
(966, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:51:08'),
(967, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:52:08'),
(968, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:53:08'),
(969, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:54:08'),
(970, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:55:08'),
(971, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:56:08'),
(972, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:57:08'),
(973, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:58:08'),
(974, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 03:59:08'),
(975, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:00:08'),
(976, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:01:08'),
(977, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:02:09'),
(978, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:03:08'),
(979, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:04:09'),
(980, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:05:09'),
(981, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:06:09'),
(982, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:07:09'),
(983, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:08:08'),
(984, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:09:09'),
(985, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:10:08'),
(986, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:11:09'),
(987, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:12:08'),
(988, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:13:09'),
(989, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:14:08'),
(990, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:15:09'),
(991, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:16:08'),
(992, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:17:08'),
(993, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:18:09'),
(994, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:19:08'),
(995, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:20:08'),
(996, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:21:08'),
(997, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:22:09'),
(998, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:23:08'),
(999, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:24:08'),
(1000, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:25:08'),
(1001, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:26:08'),
(1002, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:27:09'),
(1003, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:28:08'),
(1004, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:29:09'),
(1005, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:30:08'),
(1006, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:31:08'),
(1007, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:32:08'),
(1008, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:33:08'),
(1009, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:34:08'),
(1010, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:35:08'),
(1011, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:36:08'),
(1012, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:37:08'),
(1013, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:38:08'),
(1014, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:39:08'),
(1015, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:40:08'),
(1016, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:41:08'),
(1017, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:42:08'),
(1018, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:43:08'),
(1019, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:44:08'),
(1020, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:45:08'),
(1021, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:46:08'),
(1022, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:47:08'),
(1023, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:48:08'),
(1024, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:49:08'),
(1025, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:50:08'),
(1026, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:51:08'),
(1027, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:52:08'),
(1028, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:53:08'),
(1029, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:54:08'),
(1030, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:55:08'),
(1031, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:56:08'),
(1032, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:57:08'),
(1033, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:58:08'),
(1034, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 04:59:08'),
(1035, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:00:08'),
(1036, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:01:09'),
(1037, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:02:09'),
(1038, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:03:09'),
(1039, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:04:09'),
(1040, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:05:09'),
(1041, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:06:09'),
(1042, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:07:09'),
(1043, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:08:09'),
(1044, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:09:09'),
(1045, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:10:09'),
(1046, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:11:09'),
(1047, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:12:09'),
(1048, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:13:09'),
(1049, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:14:09'),
(1050, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:15:09'),
(1051, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:16:09'),
(1052, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:17:09'),
(1053, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:18:09'),
(1054, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:19:09'),
(1055, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:20:09'),
(1056, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:21:09'),
(1057, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:22:09'),
(1058, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:23:09');
INSERT INTO `tweb_log_command_adms` (`id`, `url`, `isi_command`, `return`, `cmd`, `serial_number`, `tanggal_akses`) VALUES
(1059, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:24:09'),
(1060, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:25:09'),
(1061, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:26:09'),
(1062, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:27:09'),
(1063, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:28:09'),
(1064, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:29:09'),
(1065, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:30:09'),
(1066, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:31:09'),
(1067, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:32:08'),
(1068, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:33:09'),
(1069, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:34:09'),
(1070, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:35:09'),
(1071, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:36:09'),
(1072, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:37:08'),
(1073, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:38:09'),
(1074, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:39:08'),
(1075, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:40:09'),
(1076, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:41:08'),
(1077, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:42:09'),
(1078, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:43:08'),
(1079, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:44:09'),
(1080, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:45:09'),
(1081, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:46:08'),
(1082, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:47:09'),
(1083, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:48:08'),
(1084, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:49:09'),
(1085, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:50:08'),
(1086, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:51:09'),
(1087, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:52:08'),
(1088, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:53:08'),
(1089, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:54:09'),
(1090, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:55:08'),
(1091, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:56:08'),
(1092, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:57:09'),
(1093, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:58:08'),
(1094, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 05:59:09'),
(1095, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:00:08'),
(1096, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:01:09'),
(1097, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:02:09'),
(1098, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:03:09'),
(1099, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:04:09'),
(1100, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:05:09'),
(1101, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:06:09'),
(1102, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:07:09'),
(1103, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:08:09'),
(1104, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:09:09'),
(1105, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:10:09'),
(1106, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:11:09'),
(1107, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:12:09'),
(1108, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:13:09'),
(1109, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:14:09'),
(1110, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:15:09'),
(1111, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:16:09'),
(1112, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:17:09'),
(1113, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:18:09'),
(1114, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:19:09'),
(1115, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:20:09'),
(1116, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:21:09'),
(1117, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:22:09'),
(1118, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:23:09'),
(1119, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:24:09'),
(1120, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:25:09'),
(1121, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:26:09'),
(1122, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:27:09'),
(1123, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:28:09'),
(1124, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:29:09'),
(1125, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:30:09'),
(1126, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:31:09'),
(1127, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:32:09'),
(1128, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:33:09'),
(1129, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:34:09'),
(1130, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:35:09'),
(1131, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:36:08'),
(1132, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:37:09'),
(1133, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:38:09'),
(1134, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:39:09'),
(1135, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:40:09'),
(1136, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:41:09'),
(1137, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:42:09'),
(1138, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:43:08'),
(1139, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:44:09'),
(1140, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:45:08'),
(1141, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:46:09'),
(1142, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:47:08'),
(1143, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:48:08'),
(1144, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:49:09'),
(1145, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:50:08'),
(1146, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:51:09'),
(1147, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:52:08'),
(1148, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:53:09'),
(1149, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:54:08'),
(1150, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:55:09'),
(1151, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:56:08'),
(1152, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:57:08'),
(1153, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:58:08'),
(1154, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 06:59:08'),
(1155, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:00:09'),
(1156, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:01:09'),
(1157, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:02:09'),
(1158, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:03:09'),
(1159, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:04:09'),
(1160, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:05:09'),
(1161, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:06:09'),
(1162, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:07:09'),
(1163, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:08:09'),
(1164, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:09:09'),
(1165, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:10:09'),
(1166, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:11:09'),
(1167, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:12:09'),
(1168, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:13:09'),
(1169, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:14:09'),
(1170, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:15:09'),
(1171, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:16:09'),
(1172, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:17:09'),
(1173, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:18:09'),
(1174, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:19:09'),
(1175, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:20:08'),
(1176, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:21:09'),
(1177, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:22:09'),
(1178, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:23:09'),
(1179, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:24:09'),
(1180, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:25:09'),
(1181, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:26:09'),
(1182, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:27:09'),
(1183, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:28:09'),
(1184, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:29:09'),
(1185, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:30:09'),
(1186, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:31:09'),
(1187, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:32:09'),
(1188, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:33:09'),
(1189, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:34:09'),
(1190, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:35:09'),
(1191, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:36:09'),
(1192, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:37:09'),
(1193, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:38:08'),
(1194, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:39:09'),
(1195, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:40:09'),
(1196, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:41:09'),
(1197, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:42:09'),
(1198, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:43:09'),
(1199, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:44:09'),
(1200, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:45:08'),
(1201, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:46:09'),
(1202, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:47:08'),
(1203, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:48:09'),
(1204, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:49:08'),
(1205, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:50:09'),
(1206, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:51:08'),
(1207, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:52:09'),
(1208, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:53:09'),
(1209, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:54:08'),
(1210, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:55:09'),
(1211, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 07:56:08'),
(1212, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360447&options=all&language=73&pushver=2.4.1&PushOptionsFlag=1', '', '', '', 'CLX8204360447', '2023-08-15 08:02:43'),
(1213, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447&INFO=Ver%208.0.4.2-20200918,9,4,22,192.168.8.102,10,7,12,2,111', '', '', '', 'CLX8204360447', '2023-08-15 08:02:45'),
(1214, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:02:51'),
(1215, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:03:00'),
(1216, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:03:12'),
(1217, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:03:27'),
(1218, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:03:45'),
(1219, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:04:06'),
(1220, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:04:30'),
(1221, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:04:57'),
(1222, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:05:27'),
(1223, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:06:01'),
(1224, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:06:37'),
(1225, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:07:16'),
(1226, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:07:58'),
(1227, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:08:43'),
(1228, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:09:31'),
(1229, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:10:22'),
(1230, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:11:16'),
(1231, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:12:13'),
(1232, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:13:13'),
(1233, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:14:13'),
(1234, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:15:13'),
(1235, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360447&options=all&language=73&pushver=2.4.1&PushOptionsFlag=1', '', '', '', 'CLX8204360447', '2023-08-15 08:17:28'),
(1236, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447&INFO=Ver%208.0.4.2-20200918,9,4,22,192.168.8.102,10,7,12,2,111', '', '', '', 'CLX8204360447', '2023-08-15 08:17:31'),
(1237, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:17:37'),
(1238, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:17:46'),
(1239, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:17:58'),
(1240, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:18:13'),
(1241, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:18:31'),
(1242, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:18:52'),
(1243, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:19:16'),
(1244, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:19:43'),
(1245, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:20:13'),
(1246, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:20:47'),
(1247, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:21:23'),
(1248, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:22:02'),
(1249, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:22:44'),
(1250, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:23:29'),
(1251, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:24:17'),
(1252, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:25:08'),
(1253, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:26:02'),
(1254, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:26:59'),
(1255, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:27:59'),
(1256, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:28:59'),
(1257, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:29:59'),
(1258, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:30:59'),
(1259, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:31:59'),
(1260, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:32:59'),
(1261, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:33:59'),
(1262, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:34:59'),
(1263, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:35:59'),
(1264, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:36:59'),
(1265, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:37:59'),
(1266, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:38:59'),
(1267, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:39:59'),
(1268, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:40:59'),
(1269, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:41:59'),
(1270, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:42:59'),
(1271, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:43:59'),
(1272, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:44:59'),
(1273, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:45:59'),
(1274, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:46:59'),
(1275, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:47:59'),
(1276, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:48:59'),
(1277, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:49:59'),
(1278, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:50:59'),
(1279, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:51:59'),
(1280, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:52:59'),
(1281, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:53:59'),
(1282, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:54:59'),
(1283, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:55:59'),
(1284, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:56:59'),
(1285, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:57:59'),
(1286, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:58:59'),
(1287, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 08:59:59'),
(1288, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:00:59'),
(1289, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:01:59'),
(1290, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:02:59'),
(1291, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:03:59'),
(1292, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:04:59'),
(1293, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:05:59'),
(1294, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:06:59'),
(1295, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:07:59'),
(1296, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:08:59'),
(1297, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:09:59'),
(1298, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:10:59'),
(1299, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:11:59'),
(1300, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:12:59'),
(1301, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:13:59'),
(1302, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:14:59'),
(1303, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:16:07'),
(1304, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:17:07'),
(1305, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:18:06'),
(1306, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:19:06'),
(1307, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:20:06'),
(1308, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:21:05'),
(1309, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:22:06'),
(1310, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:23:06'),
(1311, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:24:06'),
(1312, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:25:06'),
(1313, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:26:06'),
(1314, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:27:06'),
(1315, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:28:06'),
(1316, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:29:06'),
(1317, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:30:06'),
(1318, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:31:06'),
(1319, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:32:06'),
(1320, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:33:06'),
(1321, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:34:06'),
(1322, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:35:06'),
(1323, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:36:06'),
(1324, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:37:06'),
(1325, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:38:06'),
(1326, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:39:06'),
(1327, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:40:06'),
(1328, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:41:06'),
(1329, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:42:06'),
(1330, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:43:06'),
(1331, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:44:06'),
(1332, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:45:06'),
(1333, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:46:06'),
(1334, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360463&options=all&language=73&pushver=2.4.1', '', '', '', 'CLX8204360463', '2023-08-15 09:47:06'),
(1335, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:47:06'),
(1336, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463&INFO=Ver%208.0.4.2-20200918,7,6,36,192.168.8.101,10,7,12,6,111', '', '', '', 'CLX8204360463', '2023-08-15 09:47:06'),
(1337, 'https://prayogiacademy.com/adms/index.php/iclock/devicecmd?SN=CLX8204360463', 'ID=4&Return=0&CMD=DATA\n', '0', 'DATA', 'CLX8204360463', '2023-08-15 09:47:07'),
(1338, 'https://prayogiacademy.com/adms/index.php/iclock/devicecmd?SN=CLX8204360463', 'ID=4&Return=0&CMD=DATA\n', '', '', 'CLX8204360463', '2023-08-15 09:47:07'),
(1339, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463&INFO=Ver%208.0.4.2-20200918,8,6,36,192.168.8.101,10,7,12,6,111', '', '', '', 'CLX8204360463', '2023-08-15 09:47:07'),
(1340, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 09:47:10'),
(1341, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360463&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-08-15 09:47:10	21010001	0	0	0\n', '', '', 'CLX8204360463', '2023-08-15 09:47:16'),
(1342, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 09:47:17'),
(1343, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 09:47:27'),
(1344, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 09:47:40'),
(1345, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 09:47:56'),
(1346, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:48:05'),
(1347, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360463&table=ATTLOG&Stamp=9999', '0	2023-08-14 18:48:32	201	1		0	0			\n221010033	2023-08-15 06:09:22	0	15		0	0			\n220080663	2023-08-15 06:12:37	0	15		0	0			\n221010033	2023-08-15 06:14:04	0	15		0	0			\n221090656	2023-08-15 06:14:38	0	15		0	0			\n213030194	2023-08-15 09:31:16	0	15		0	0			\n', '', '', 'CLX8204360463', '2023-08-15 09:48:07'),
(1348, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360463&table=OPERLOG&OpStamp=9999', 'OPLOG 0	0	2023-08-14 19:31:41	0	0	0	0\nOPLOG 3	0	2023-08-14 19:31:46	55	0	0	0\nOPLOG 0	0	2023-08-15 09:46:56	0	0	0	0\nOPLOG 3	0	2023-08-15 09:47:00	55	0	0	0\n', '', '', 'CLX8204360463', '2023-08-15 09:48:07'),
(1349, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 09:48:15'),
(1350, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 09:48:37'),
(1351, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 09:49:02'),
(1352, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:49:05'),
(1353, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 09:49:30'),
(1354, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 09:50:01'),
(1355, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:50:05'),
(1356, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 09:50:35'),
(1357, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:51:05'),
(1358, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 09:51:12'),
(1359, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 09:51:52'),
(1360, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:52:05'),
(1361, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 09:52:35'),
(1362, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:53:05'),
(1363, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 09:53:21'),
(1364, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:54:06'),
(1365, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 09:54:10'),
(1366, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 09:55:02'),
(1367, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:55:05'),
(1368, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 09:55:58'),
(1369, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:56:05'),
(1370, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 09:56:56'),
(1371, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360463&table=ATTLOG&Stamp=9999', '221050345	2023-08-15 09:56:55	0	15		0	0			\n', '', '', 'CLX8204360463', '2023-08-15 09:57:01'),
(1372, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:57:05'),
(1373, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463&INFO=Ver%208.0.4.2-20200918,8,6,37,192.168.8.101,10,7,12,6,111', '', '', '', 'CLX8204360463', '2023-08-15 09:57:55'),
(1374, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:58:05'),
(1375, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 09:58:56'),
(1376, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 09:59:05'),
(1377, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 09:59:55'),
(1378, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:00:05'),
(1379, 'https://prayogiacademy.com/adms/index.php/iclock/devicecmd?SN=CLX8204360447', 'ID=8&Return=0&CMD=DATA\n', '0', 'DATA', 'CLX8204360447', '2023-08-15 10:00:06'),
(1380, 'https://prayogiacademy.com/adms/index.php/iclock/devicecmd?SN=CLX8204360447', 'ID=8&Return=0&CMD=DATA\n', '', '', 'CLX8204360447', '2023-08-15 10:00:06'),
(1381, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447&INFO=Ver%208.0.4.2-20200918,9,4,22,192.168.8.102,10,7,12,2,111', '', '', '', 'CLX8204360447', '2023-08-15 10:00:06'),
(1382, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:00:08'),
(1383, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360447&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-08-15 10:00:05	3	0	0	0\n', '', '', 'CLX8204360447', '2023-08-15 10:00:12'),
(1384, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:00:14'),
(1385, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:00:23'),
(1386, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360463&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-08-15 10:00:27	21010001	0	0	0\n', '', '', 'CLX8204360463', '2023-08-15 10:00:33'),
(1387, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:00:35'),
(1388, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:00:50'),
(1389, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:00:54'),
(1390, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:01:08'),
(1391, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:01:29'),
(1392, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:01:53'),
(1393, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:01:54'),
(1394, 'https://prayogiacademy.com/adms/index.php/iclock/devicecmd?SN=CLX8204360463', 'ID=9&Return=0&CMD=DATA\n', '0', 'DATA', 'CLX8204360463', '2023-08-15 10:01:55'),
(1395, 'https://prayogiacademy.com/adms/index.php/iclock/devicecmd?SN=CLX8204360463', 'ID=9&Return=0&CMD=DATA\n', '', '', 'CLX8204360463', '2023-08-15 10:01:55'),
(1396, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463&INFO=Ver%208.0.4.2-20200918,8,6,37,192.168.8.101,10,7,12,6,111', '', '', '', 'CLX8204360463', '2023-08-15 10:01:55'),
(1397, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:01:57'),
(1398, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:02:03'),
(1399, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:02:12'),
(1400, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:02:20'),
(1401, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:02:24'),
(1402, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:02:39'),
(1403, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:02:50'),
(1404, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:02:57'),
(1405, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:03:18'),
(1406, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:03:23'),
(1407, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:03:42'),
(1408, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:03:59');
INSERT INTO `tweb_log_command_adms` (`id`, `url`, `isi_command`, `return`, `cmd`, `serial_number`, `tanggal_akses`) VALUES
(1409, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:04:09'),
(1410, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:04:38'),
(1411, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:04:39'),
(1412, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:05:12'),
(1413, 'https://prayogiacademy.com/adms/index.php/iclock/devicecmd?SN=CLX8204360463', 'ID=12&Return=0&CMD=DATA\nID=13&Return=0&CMD=DATA\n', '0', 'DATA', 'CLX8204360463', '2023-08-15 10:05:13'),
(1414, 'https://prayogiacademy.com/adms/index.php/iclock/devicecmd?SN=CLX8204360463', 'ID=12&Return=0&CMD=DATA\nID=13&Return=0&CMD=DATA\n', '0', 'DATA', 'CLX8204360463', '2023-08-15 10:05:13'),
(1415, 'https://prayogiacademy.com/adms/index.php/iclock/devicecmd?SN=CLX8204360463', 'ID=12&Return=0&CMD=DATA\nID=13&Return=0&CMD=DATA\n', '', '', 'CLX8204360463', '2023-08-15 10:05:13'),
(1416, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463&INFO=Ver%208.0.4.2-20200918,9,6,37,192.168.8.101,10,7,12,6,111', '', '', '', 'CLX8204360463', '2023-08-15 10:05:14'),
(1417, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:05:15'),
(1418, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:05:20'),
(1419, 'https://prayogiacademy.com/adms/index.php/iclock/devicecmd?SN=CLX8204360447', 'ID=10&Return=0&CMD=DATA\nID=11&Return=0&CMD=DATA\n', '0', 'DATA', 'CLX8204360447', '2023-08-15 10:05:21'),
(1420, 'https://prayogiacademy.com/adms/index.php/iclock/devicecmd?SN=CLX8204360447', 'ID=10&Return=0&CMD=DATA\nID=11&Return=0&CMD=DATA\n', '0', 'DATA', 'CLX8204360447', '2023-08-15 10:05:21'),
(1421, 'https://prayogiacademy.com/adms/index.php/iclock/devicecmd?SN=CLX8204360447', 'ID=10&Return=0&CMD=DATA\nID=11&Return=0&CMD=DATA\n', '', '', 'CLX8204360447', '2023-08-15 10:05:21'),
(1422, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:05:21'),
(1423, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447&INFO=Ver%208.0.4.2-20200918,10,4,22,192.168.8.102,10,7,12,2,111', '', '', '', 'CLX8204360447', '2023-08-15 10:05:22'),
(1424, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:05:23'),
(1425, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:05:29'),
(1426, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:05:30'),
(1427, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:05:38'),
(1428, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:05:42'),
(1429, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360447&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-08-15 10:05:35	3	0	0	0\n', '', '', 'CLX8204360447', '2023-08-15 10:05:42'),
(1430, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:05:50'),
(1431, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:05:57'),
(1432, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360463&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-08-15 10:05:59	21010001	0	0	0\n', '', '', 'CLX8204360463', '2023-08-15 10:06:04'),
(1433, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:06:05'),
(1434, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:06:15'),
(1435, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:06:23'),
(1436, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:06:36'),
(1437, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:06:44'),
(1438, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:07:00'),
(1439, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:07:08'),
(1440, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:07:27'),
(1441, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:07:35'),
(1442, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:07:57'),
(1443, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:08:05'),
(1444, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:08:30'),
(1445, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:08:38'),
(1446, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:09:06'),
(1447, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:09:14'),
(1448, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:09:45'),
(1449, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:09:53'),
(1450, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:10:28'),
(1451, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:10:35'),
(1452, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:11:13'),
(1453, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:11:20'),
(1454, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:12:01'),
(1455, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:12:08'),
(1456, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:12:52'),
(1457, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:12:59'),
(1458, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:13:46'),
(1459, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:13:53'),
(1460, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:14:43'),
(1461, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:14:50'),
(1462, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:15:43'),
(1463, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:15:50'),
(1464, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:16:42'),
(1465, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:16:50'),
(1466, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:17:43'),
(1467, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:17:50'),
(1468, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:18:43'),
(1469, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:18:50'),
(1470, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:19:43'),
(1471, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:19:50'),
(1472, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:20:42'),
(1473, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:20:50'),
(1474, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:21:43'),
(1475, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:21:50'),
(1476, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:22:43'),
(1477, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:22:50'),
(1478, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:23:43'),
(1479, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:23:50'),
(1480, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:24:43'),
(1481, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:24:50'),
(1482, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:25:43'),
(1483, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:25:50'),
(1484, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:26:42'),
(1485, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:26:50'),
(1486, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:27:42'),
(1487, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:27:50'),
(1488, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:28:42'),
(1489, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:28:50'),
(1490, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:29:42'),
(1491, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:29:50'),
(1492, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:30:43'),
(1493, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:30:50'),
(1494, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:31:43'),
(1495, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:31:50'),
(1496, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:32:42'),
(1497, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:32:50'),
(1498, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:33:43'),
(1499, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:33:50'),
(1500, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:34:43'),
(1501, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:34:50'),
(1502, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:35:42'),
(1503, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:35:50'),
(1504, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:36:43'),
(1505, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:36:50'),
(1506, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:37:42'),
(1507, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:37:50'),
(1508, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:38:43'),
(1509, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:38:50'),
(1510, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:39:42'),
(1511, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:39:50'),
(1512, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:40:42'),
(1513, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:40:50'),
(1514, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:41:42'),
(1515, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:41:50'),
(1516, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:42:43'),
(1517, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:42:50'),
(1518, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:43:43'),
(1519, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:43:50'),
(1520, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:44:43'),
(1521, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:44:50'),
(1522, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:45:42'),
(1523, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:45:50'),
(1524, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:46:42'),
(1525, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:46:50'),
(1526, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:47:42'),
(1527, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:47:50'),
(1528, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:48:42'),
(1529, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:48:50'),
(1530, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:49:42'),
(1531, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:49:51'),
(1532, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:50:42'),
(1533, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:50:50'),
(1534, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:51:42'),
(1535, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:51:50'),
(1536, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:52:42'),
(1537, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:52:50'),
(1538, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:53:43'),
(1539, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:53:50'),
(1540, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:54:43'),
(1541, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:54:50'),
(1542, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:55:43'),
(1543, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:55:50'),
(1544, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:56:43'),
(1545, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:56:50'),
(1546, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:57:43'),
(1547, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:57:50'),
(1548, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:58:43'),
(1549, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:58:50'),
(1550, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 10:59:42'),
(1551, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 10:59:50'),
(1552, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360447&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-08-15 10:59:48	3	0	0	0\n', '', '', 'CLX8204360447', '2023-08-15 10:59:55'),
(1553, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360463&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-08-15 11:00:08	213030194	0	0	0\n', '', '', 'CLX8204360463', '2023-08-15 11:00:12'),
(1554, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:00:42'),
(1555, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:00:50'),
(1556, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360447&table=OPERLOG&OpStamp=9999', 'OPLOG 71	0	2023-08-15 11:01:07	999	0	0	0\n', '', '', 'CLX8204360447', '2023-08-15 11:01:15'),
(1557, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360447&table=OPERLOG&OpStamp=9999', 'USER PIN=999	Name=Cinta	Pri=2	Passwd=	Card=	Grp=1	TZ=0000000100000000	Verify=-1	ViceCard=	StartDatetime=0	EndDatetime=0\n', '', '', 'CLX8204360447', '2023-08-15 11:01:30'),
(1558, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360447&table=OPERLOG&OpStamp=9999', 'OPLOG 36	0	2023-08-15 11:01:23	999	0	0	0\n', '', '', 'CLX8204360447', '2023-08-15 11:01:33'),
(1559, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360447&table=OPERLOG&OpStamp=9999', 'FP PIN=999	FID=9	Size=1688	Valid=1	TMP=TbFTUzIxAAAE8vEECAUHCc7QAAAc82kBAAAAhB8/m/IaAEQNqQDgADv/kAAmAEkNRAAu8k4MuwAtAHgNa/IwAE0OhgD0AE3+vAA6ALoNdgA/8kANmABEAAcOhvJEAMkNpgCAADr8agBGAEoNGQBM8kENxQBSAP4Ny/JVAMANjQCZAMH/nQBcAEENDQBv8roL1ABxAIUL5fJzAMML1AC6ADv+agCCADwPJwCB8jgM0ACSAAUNovKZADMN2wBeAL38eQCkALoOUACv8jwO5ACuAH0Pu/K0AK0OvQAOAKr8zwDPALwOMgDQ8k0OmgDYAPMOovLbADUOswAlADb8aQDhACwOPwD18skP2QDyAPYNZfL2AC8NbQAyAC/+vwD+ALINHQD78rUNngABAWkLsvIAATgLqADMAa359QAMAcINTAAV8yULtwARAXwLm/IZAZcL3ADYAY78igAeASMLSwAu8yAN1AAuAU8N3vI4AWgNkgD/AU3/4gA/AVYNCwBH81ENuQBEAZkNv/JRAWAN9gCVAdj/6QBUAeINmASlD1eI4fxVhQT6nfKs/B0FWArsCKX3/QcZfFWB4AF59zQG3P4ZAESBQImB//mCPIvQhKH2wIQ9+vmCRIGx+DSCxXwp/FD++Q80gh4BoYF0BtZ7TX81/oGCjYelcwwGvYRp/kgHxY74ghEG2H80fpUMRX/Uh4EAhYcZd/yNAQBRCOR9cncieWcD2fzAeamI3AiJgamKaPp2eEt3Zfj1AVCC1o57gb+IIQ4LhEpheAFy+UIO3AL6As/23fSVAuB+SeJzEC6McYd/kpLpUQNZBz6JFQNZ9jSL4fwhhhj/ifCg/k/5AQuwfz5mkYO+gE5slQcZ9GoM1P8NArMKRIwc+T0KkIOIBw7e8QcVFtV2/YqBcrSQdP/BcCjwjQ0kO1IQlAOsjpH0hIBdEJUJBPBZh6juSQE5JxjLkPUZA1GNFANQ2Dl8ISfJAUE+9RfAEXwY7SjtK8O1wAGkCWF2Feh09S0PXf8lDRr1HQcN4Av6GfxBiod1kfpUjk58F+iGdG5RPAkgOgEBHRMc+QGXBFc9xQTC+oAQAI4Ga8AGwIczbFyGAwBxyWfA+gGrDTFQ/qUUBHkPYsDC/5AHZXybwvwFAJAakoYB8sgbOkIFAAccPg/C/wMAmx2DwgHyoB5DWAMAHiREMgUA1CVDXM4AidtIwP/EQmzPAHvZUYv+wcRZywBqxlHAaWvC/0YDBGY0Q8IFALP7QMRqCwDqSUA9AsD/swIA5UpMxMEA/b5BPBIAa02JwHqGbsP/wsFlwQD1v0E9DQB+VoyFxjKFwP3ABQAVWDnIBADcXUzG/wQEtV9DUQwAmJtGhgzBwsLAwv/CAKGsO8DDZQYASGBHi/8GAJ5gPQWJAPKsZDdtCgCthUQwZ8CJCQBuQD2BisADAOOINzoJBDqOMMH9/sAFnQDy+KBA/MQMxZmqxpL/+8HAyF8DBGC4N8UGAMB8N8fEBADh0zrC/wQEbt06aAMAqhk0xPQAB+ZDwv5ECARX3z3CwMHEA8AA8u/iNzUGAKnlIHf+BADI7DRuBRScBjHEMQYQaBgYNsB6BRCjG9L/wDAFEI8fDEPBEJbYDsH/BBDy9VNS8RH7M1DAA9XjPZvHBRDUOm0Dw/nxEZY+Q/0F1AdDpftuUkIAC4YBBPIKRVIA\n', '', '', 'CLX8204360447', '2023-08-15 11:01:34'),
(1560, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360447&table=OPERLOG&OpStamp=9999', 'OPLOG 6	0	2023-08-15 11:01:25	999	0	0	0\n', '', '', 'CLX8204360447', '2023-08-15 11:01:35'),
(1561, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360447&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-08-15 11:01:34	999	0	0	0\n', '', '', 'CLX8204360447', '2023-08-15 11:01:41'),
(1562, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:01:42'),
(1563, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447&INFO=Ver%208.0.4.2-20200918,10,5,22,192.168.8.102,10,7,12,2,111', '', '', '', 'CLX8204360447', '2023-08-15 11:01:51'),
(1564, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:02:43'),
(1565, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:02:50'),
(1566, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:03:43'),
(1567, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:03:50'),
(1568, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:04:43'),
(1569, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:04:50'),
(1570, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:05:43'),
(1571, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:05:50'),
(1572, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:06:43'),
(1573, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:06:50'),
(1574, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:07:43'),
(1575, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:07:50'),
(1576, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:08:43'),
(1577, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:08:50'),
(1578, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:09:43'),
(1579, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:09:50'),
(1580, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:10:43'),
(1581, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:10:50'),
(1582, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:11:43'),
(1583, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:11:50'),
(1584, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:12:43'),
(1585, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:12:50'),
(1586, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:13:43'),
(1587, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:13:50'),
(1588, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:14:43'),
(1589, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:14:50'),
(1590, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:15:43'),
(1591, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:15:50'),
(1592, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:16:43'),
(1593, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:16:50'),
(1594, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:17:43'),
(1595, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:17:50'),
(1596, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:18:43'),
(1597, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:18:50'),
(1598, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:19:43'),
(1599, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:19:50'),
(1600, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:20:43'),
(1601, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:20:50'),
(1602, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:21:43'),
(1603, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:21:50'),
(1604, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:22:43'),
(1605, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:22:50'),
(1606, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:23:43'),
(1607, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:23:50'),
(1608, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:24:43'),
(1609, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:24:50'),
(1610, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:25:43'),
(1611, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:25:50'),
(1612, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:26:43'),
(1613, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:26:50'),
(1614, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:27:43'),
(1615, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:27:50'),
(1616, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:28:43'),
(1617, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:28:50'),
(1618, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:29:43'),
(1619, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:29:50'),
(1620, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:30:42'),
(1621, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:30:50'),
(1622, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:31:43'),
(1623, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:31:50'),
(1624, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:32:43'),
(1625, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:32:50'),
(1626, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:33:43'),
(1627, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:33:50'),
(1628, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:34:43'),
(1629, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:34:50'),
(1630, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:35:43'),
(1631, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:35:50'),
(1632, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:36:43'),
(1633, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:36:50'),
(1634, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:37:43'),
(1635, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:37:50'),
(1636, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:38:43'),
(1637, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:38:50'),
(1638, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:39:43'),
(1639, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:39:50'),
(1640, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:40:43'),
(1641, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:40:50'),
(1642, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:41:43'),
(1643, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:41:50'),
(1644, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:42:43'),
(1645, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:42:50'),
(1646, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:43:43'),
(1647, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:43:50'),
(1648, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:44:43'),
(1649, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:44:50'),
(1650, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:45:43'),
(1651, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:45:51'),
(1652, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:46:44'),
(1653, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:46:50'),
(1654, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:47:43'),
(1655, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:47:51'),
(1656, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:48:43'),
(1657, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:48:50'),
(1658, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:49:51'),
(1659, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360463&options=all&language=73&pushver=2.4.1', '', '', '', 'CLX8204360463', '2023-08-15 11:49:58'),
(1660, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463&INFO=Ver%208.0.4.2-20200918,9,6,37,192.168.8.101,10,7,12,6,111', '', '', '', 'CLX8204360463', '2023-08-15 11:50:02'),
(1661, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:50:07'),
(1662, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:50:16'),
(1663, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:50:28'),
(1664, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:50:43'),
(1665, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:50:50'),
(1666, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:51:01'),
(1667, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:51:22'),
(1668, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:51:46'),
(1669, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:51:50'),
(1670, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:52:13'),
(1671, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:52:43'),
(1672, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:52:50'),
(1673, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:53:16'),
(1674, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:53:51'),
(1675, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:53:52'),
(1676, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:54:32'),
(1677, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:54:50'),
(1678, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:55:13'),
(1679, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:55:51'),
(1680, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:55:58'),
(1681, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:56:47'),
(1682, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:56:50'),
(1683, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:57:38'),
(1684, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:57:50'),
(1685, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:58:32'),
(1686, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:58:50'),
(1687, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 11:59:29'),
(1688, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 11:59:50'),
(1689, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:00:29'),
(1690, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:00:50'),
(1691, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:01:29'),
(1692, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:01:51'),
(1693, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:02:28'),
(1694, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:02:50'),
(1695, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:03:29'),
(1696, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:03:50'),
(1697, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:04:29'),
(1698, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:04:50'),
(1699, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:05:29'),
(1700, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:05:50'),
(1701, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:06:29'),
(1702, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:06:50'),
(1703, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:07:29'),
(1704, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:07:50'),
(1705, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:08:29'),
(1706, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:08:50'),
(1707, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:09:29'),
(1708, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:09:50'),
(1709, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:10:29'),
(1710, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:10:50'),
(1711, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:11:29'),
(1712, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:11:50'),
(1713, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:12:29'),
(1714, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:12:50'),
(1715, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:13:29'),
(1716, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:13:50'),
(1717, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:14:29'),
(1718, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:14:50'),
(1719, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:15:29'),
(1720, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:15:50'),
(1721, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:16:29'),
(1722, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:16:50'),
(1723, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:17:29'),
(1724, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:17:50'),
(1725, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:18:29'),
(1726, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:18:50'),
(1727, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:19:29'),
(1728, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:19:50'),
(1729, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:20:29'),
(1730, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:20:50'),
(1731, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:21:28'),
(1732, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:21:50'),
(1733, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:22:29'),
(1734, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:22:50'),
(1735, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:23:29'),
(1736, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:23:50'),
(1737, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:24:29'),
(1738, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:24:50'),
(1739, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:25:29'),
(1740, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:25:50'),
(1741, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:26:29'),
(1742, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:26:50'),
(1743, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:27:29'),
(1744, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:27:50'),
(1745, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:28:29'),
(1746, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:28:50'),
(1747, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:29:29');
INSERT INTO `tweb_log_command_adms` (`id`, `url`, `isi_command`, `return`, `cmd`, `serial_number`, `tanggal_akses`) VALUES
(1748, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:29:50'),
(1749, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:30:29'),
(1750, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:30:50'),
(1751, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:31:29'),
(1752, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:31:50'),
(1753, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:32:29'),
(1754, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:32:50'),
(1755, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:33:29'),
(1756, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:33:50'),
(1757, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:34:29'),
(1758, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:34:50'),
(1759, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:35:29'),
(1760, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:35:50'),
(1761, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:36:29'),
(1762, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:36:50'),
(1763, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:37:29'),
(1764, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:37:50'),
(1765, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360463&table=ATTLOG&Stamp=9999', '220110940	2023-08-15 12:37:48	0	15		0	0			\n', '', '', 'CLX8204360463', '2023-08-15 12:37:54'),
(1766, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463&INFO=Ver%208.0.4.2-20200918,9,6,38,192.168.8.101,10,7,12,6,111', '', '', '', 'CLX8204360463', '2023-08-15 12:38:29'),
(1767, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:38:50'),
(1768, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:39:29'),
(1769, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:39:50'),
(1770, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:40:29'),
(1771, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:40:50'),
(1772, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:41:29'),
(1773, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:41:50'),
(1774, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:42:29'),
(1775, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:42:50'),
(1776, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:43:29'),
(1777, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:43:50'),
(1778, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:44:29'),
(1779, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:44:50'),
(1780, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:45:29'),
(1781, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:45:50'),
(1782, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:46:29'),
(1783, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:46:50'),
(1784, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:47:29'),
(1785, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:47:50'),
(1786, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:48:29'),
(1787, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:48:50'),
(1788, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:49:29'),
(1789, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:49:50'),
(1790, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:50:29'),
(1791, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:50:50'),
(1792, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:51:29'),
(1793, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:51:50'),
(1794, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:52:29'),
(1795, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:52:50'),
(1796, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:53:29'),
(1797, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:53:50'),
(1798, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:54:29'),
(1799, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:54:50'),
(1800, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:55:29'),
(1801, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:55:52'),
(1802, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:56:29'),
(1803, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:56:50'),
(1804, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:57:29'),
(1805, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:57:50'),
(1806, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:58:29'),
(1807, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:58:50'),
(1808, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 12:59:29'),
(1809, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 12:59:50'),
(1810, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:00:29'),
(1811, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:00:50'),
(1812, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:01:29'),
(1813, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:01:50'),
(1814, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:02:29'),
(1815, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:02:50'),
(1816, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:03:29'),
(1817, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:03:50'),
(1818, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:04:29'),
(1819, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:04:50'),
(1820, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:05:29'),
(1821, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:05:50'),
(1822, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:06:29'),
(1823, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:06:50'),
(1824, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:07:30'),
(1825, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:07:50'),
(1826, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:08:28'),
(1827, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:08:50'),
(1828, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:09:29'),
(1829, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:09:50'),
(1830, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:10:29'),
(1831, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:10:50'),
(1832, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:11:29'),
(1833, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:11:51'),
(1834, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360447&options=all&language=73&pushver=2.4.1&PushOptionsFlag=1', '', '', '', 'CLX8204360447', '2023-08-15 13:13:07'),
(1835, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447&INFO=Ver%208.0.4.2-20200918,10,5,22,192.168.8.102,10,7,12,2,111', '', '', '', 'CLX8204360447', '2023-08-15 13:13:10'),
(1836, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:13:16'),
(1837, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:13:25'),
(1838, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:13:28'),
(1839, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:13:37'),
(1840, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:13:52'),
(1841, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:14:10'),
(1842, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:14:28'),
(1843, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:14:31'),
(1844, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:14:56'),
(1845, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:15:22'),
(1846, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:15:28'),
(1847, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:15:52'),
(1848, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:16:25'),
(1849, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:16:28'),
(1850, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:17:02'),
(1851, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:17:28'),
(1852, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:17:41'),
(1853, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:18:23'),
(1854, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:18:28'),
(1855, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:19:08'),
(1856, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:21:29'),
(1857, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:21:37'),
(1858, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:22:29'),
(1859, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:22:32'),
(1860, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:23:28'),
(1861, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:23:30'),
(1862, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:24:29'),
(1863, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:24:30'),
(1864, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:25:29'),
(1865, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:25:30'),
(1866, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:26:29'),
(1867, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:26:30'),
(1868, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:27:29'),
(1869, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:27:30'),
(1870, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:28:29'),
(1871, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:28:30'),
(1872, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:29:29'),
(1873, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:29:30'),
(1874, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:30:29'),
(1875, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:30:30'),
(1876, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:31:29'),
(1877, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:31:30'),
(1878, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:32:29'),
(1879, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:32:30'),
(1880, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:33:29'),
(1881, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:33:30'),
(1882, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:34:29'),
(1883, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:34:30'),
(1884, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:35:29'),
(1885, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:35:30'),
(1886, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:36:29'),
(1887, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:36:30'),
(1888, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:37:29'),
(1889, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:37:30'),
(1890, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:38:29'),
(1891, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:38:30'),
(1892, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:39:29'),
(1893, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:39:30'),
(1894, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:40:29'),
(1895, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:40:30'),
(1896, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:41:29'),
(1897, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:41:30'),
(1898, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:42:29'),
(1899, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:42:30'),
(1900, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:43:29'),
(1901, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:43:30'),
(1902, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:44:29'),
(1903, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:44:30'),
(1904, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:45:29'),
(1905, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:45:30'),
(1906, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:46:29'),
(1907, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:46:30'),
(1908, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:47:29'),
(1909, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:47:30'),
(1910, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:48:29'),
(1911, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:48:30'),
(1912, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:49:29'),
(1913, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:49:30'),
(1914, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:50:29'),
(1915, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:50:30'),
(1916, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:51:29'),
(1917, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:51:30'),
(1918, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:52:28'),
(1919, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:52:30'),
(1920, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:53:29'),
(1921, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:53:30'),
(1922, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:54:29'),
(1923, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:54:30'),
(1924, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:55:29'),
(1925, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:55:30'),
(1926, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:56:29'),
(1927, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:56:30'),
(1928, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:57:29'),
(1929, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:57:30'),
(1930, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:58:29'),
(1931, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:58:30'),
(1932, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 13:59:29'),
(1933, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 13:59:30'),
(1934, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:00:29'),
(1935, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:00:30'),
(1936, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:01:29'),
(1937, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:01:30'),
(1938, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:02:29'),
(1939, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:02:30'),
(1940, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:03:29'),
(1941, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:03:30'),
(1942, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:04:29'),
(1943, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:04:30'),
(1944, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:05:29'),
(1945, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:05:30'),
(1946, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:06:29'),
(1947, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:06:30'),
(1948, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:07:29'),
(1949, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:07:30'),
(1950, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:08:29'),
(1951, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:08:30'),
(1952, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:09:29'),
(1953, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:09:30'),
(1954, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:10:29'),
(1955, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:10:30'),
(1956, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:11:29'),
(1957, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:11:30'),
(1958, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:12:29'),
(1959, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:12:30'),
(1960, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:13:29'),
(1961, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:13:30'),
(1962, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:14:29'),
(1963, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:14:30'),
(1964, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:15:29'),
(1965, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:15:30'),
(1966, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:16:29'),
(1967, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:16:30'),
(1968, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:17:29'),
(1969, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:17:30'),
(1970, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:18:29'),
(1971, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:18:30'),
(1972, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:19:28'),
(1973, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:19:30'),
(1974, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:20:28'),
(1975, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:20:30'),
(1976, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:21:29'),
(1977, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:21:30'),
(1978, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360447&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-08-15 14:22:06	3	0	0	0\n', '', '', 'CLX8204360447', '2023-08-15 14:22:14'),
(1979, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:22:28'),
(1980, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360463&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-08-15 14:22:25	21010001	0	0	0\n', '', '', 'CLX8204360463', '2023-08-15 14:22:30'),
(1981, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:22:30'),
(1982, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:23:28'),
(1983, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:23:30'),
(1984, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:24:28'),
(1985, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:24:30'),
(1986, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:25:29'),
(1987, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:25:30'),
(1988, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:26:29'),
(1989, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:26:30'),
(1990, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:27:29'),
(1991, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:27:30'),
(1992, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:28:29'),
(1993, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:28:30'),
(1994, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:29:29'),
(1995, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:29:30'),
(1996, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:30:29'),
(1997, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:30:30'),
(1998, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:31:29'),
(1999, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:31:30'),
(2000, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360463&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-08-15 14:32:01	21010001	0	0	0\n', '', '', 'CLX8204360463', '2023-08-15 14:32:06'),
(2001, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360463&table=OPERLOG&OpStamp=9999', 'USER PIN=999	Name=Cinta	Pri=0	Passwd=	Card=	Grp=1	TZ=0000000100000000	Verify=-1	ViceCard=	StartDatetime=0	EndDatetime=0\n', '', '', 'CLX8204360463', '2023-08-15 14:32:27'),
(2002, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360463&table=OPERLOG&OpStamp=9999', 'OPLOG 36	0	2023-08-15 14:32:23	999	0	0	0\nOPLOG 6	0	2023-08-15 14:32:23	999	0	0	0\n', '', '', 'CLX8204360463', '2023-08-15 14:32:28'),
(2003, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463&INFO=Ver%208.0.4.2-20200918,9,7,38,192.168.8.101,10,7,12,6,111', '', '', '', 'CLX8204360463', '2023-08-15 14:32:29'),
(2004, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360463&table=OPERLOG&OpStamp=9999', 'FP PIN=999	FID=3	Size=1680	Valid=1	TMP=TalTUzIxAAAE6usECAUHCc7QAAAc62kBAAAAhBc2cOpRAGUPWQCmAODlxwBwAIQPSABw6vcPPQCAAJgPYOqDAOMPwABCAB3k6gCOAJQPmQCW6lcPfgCTAJgPMOqbAFgPhQBiAO7lTwCyANQP/gC+6kkPMQC7ABcP4urJACoPPgAUANflygDSACQPmADe6tIPNADgAAEPtOriAFMPKwApAMnl+ADtAK4PGADr6j0PtADwAIwPSuryAEMOWQA/ANfkUgABAUMOKwAB6z0PXQAMAQMOLeoOAc8OVgDUAT3kvAAYAUkPUwAd60ANYQAaAQEPLeofATAO6ADhAU3lbQAoAcwPZAAu68kM7gA2AfsOuOo2AckORgD8AbfkHAA7AbkNUwA660ANiQBDAQ4NJ+pGASoNHACPATDmYwBKATMPbABO68UMoQBNAfsNS+pPAbIOGwCTAT7mKwBYAaoNHQBf60oNhoBGc66F1uqHgP6KSW7e8H9435n+FzKTtAc+4yd+8Y22iJcANXxvh/cmdn9OEDeF/HUu+X6FkHW6lqcJ9f9iEKuITWcqlDsJHY3nBAbrtXspdXV2aY/d6aMAyQui8kN/AftojlkDTf8D0IIDBJP2ADoA3PiRG9eAYQwaMP4YieKP/PYBJXeUd4ZtaANBk+4ZKPgWzHMCVHNxANBzCHhFk+UNHHI0AGWWFJPpA4705Y717lyE8aB2BWOPKJxkdAH4eoBngL7gaHmCAUL6nIx16uD5EWCieLd+aecDDMYDWQmnCFJ+YIkNis4AMPWeHQYEGQdKAL+A+ejngD6K9JPMhAlpsHhlBVl+bIzBZb8IxPoEc2jwOOSR/xF8xYEjgB6DLYpVhp3/8X7tF9R3xYF9AoMKDOFMkB0QXXBMgX2TDw/fhMeJV8NVjl3KGSA6Acc9HfwGAHQsa8MFwF3jAbEwYvrBOsX7ZgsAkTR9wQDAxbfAEAC8Q4NCxH+Zw2wDAFVmm8AP6thrmv/ExQXDbSsEAMJuhsIHwQ/q1nKQ/KzFOmQR6vJ+p3vCxQfBxSjAwcLB/sAGwPsoBQA+hFc/wwDAYhbCwCkRAC+InnzDwIL/wsIE/3TjAeeOkP/Ev4UP6sWRmseJxTuAAupZk17CxPwGDASTkmKA/8BWowUEVpKAwocPALuXXhXDXEX/wcUBwAzqw5gJOykExTKYsMHFBwAqsYP/xyoiAwA5vEkHBATavkl/DgDiAZySLsPCjMBaA8Xqzc3+AwDmzCs6BwQl1SIzMgUA+9VL3QkAtOIa/T/+xdsTAQHjsMIEgMcqwpPDc8EGxazhvcHB/8QGAHfnVLjEBwC47TA+L8b+AAfesMJ8BsH6Q8HCwcHD/qkEBBbwMMD9CgAY8j6r/sD/MQUAcPVIKmcGAE/3TDjEneIRUwhQw8Q6wGTtEe4IOsBnBAgU9Ao9c8ZMBNUVCNBlBBBVFjeeFRSOFtD+a//+Ov7/Kv3+KMH/OsEQuPdNPAcQLR7owIUWBxBhHjBVBRcUhiPPwf1b/gX8+Rb+/P7//8E4wfuQBxDkJ0Y7BQQUACZA/f8VELo01y4owMD7+vo4+zEq/GEFEA81hcH7FgUQgzw6ctIQctW7/f3C/V4E+/kQ/f/6wf7AO//7KgUQNUMiJcYQ6K9B/QMQ8kXx/Qf6fUY9wlJCxQtH6wEAC0VSAA==\n', '', '', 'CLX8204360463', '2023-08-15 14:32:29'),
(2005, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:32:30'),
(2006, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360463&table=ATTLOG&Stamp=9999', '999	2023-08-15 14:32:37	0	1		0	0			\n', '', '', 'CLX8204360463', '2023-08-15 14:32:42'),
(2007, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463&INFO=Ver%208.0.4.2-20200918,9,7,42,192.168.8.101,10,7,12,6,111', '', '', '', 'CLX8204360463', '2023-08-15 14:33:29'),
(2008, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:33:30'),
(2009, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:34:28'),
(2010, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:34:30'),
(2011, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:35:29'),
(2012, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:35:30'),
(2013, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:36:28'),
(2014, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:36:30'),
(2015, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:37:29'),
(2016, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:37:30'),
(2017, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:38:29'),
(2018, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:38:30'),
(2019, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:39:29'),
(2020, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:39:30'),
(2021, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:40:29'),
(2022, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:40:30'),
(2023, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:41:29'),
(2024, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:41:30'),
(2025, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:42:28'),
(2026, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:42:30'),
(2027, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:43:29'),
(2028, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:43:30'),
(2029, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:44:29'),
(2030, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:44:30'),
(2031, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:45:29'),
(2032, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:45:30'),
(2033, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:46:28'),
(2034, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:46:30'),
(2035, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:47:29'),
(2036, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:47:30'),
(2037, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:48:29'),
(2038, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:48:30'),
(2039, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:49:29'),
(2040, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:49:30'),
(2041, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:50:29'),
(2042, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:50:30'),
(2043, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:51:29'),
(2044, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:51:30'),
(2045, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:52:29'),
(2046, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:52:30'),
(2047, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:53:29'),
(2048, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:53:30'),
(2049, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:54:29'),
(2050, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:54:30'),
(2051, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:55:29'),
(2052, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:55:30'),
(2053, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:56:29'),
(2054, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:56:30'),
(2055, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:57:29'),
(2056, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:57:30'),
(2057, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:58:28'),
(2058, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:58:30'),
(2059, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 14:59:29'),
(2060, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 14:59:30'),
(2061, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:00:28'),
(2062, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:00:30'),
(2063, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:01:29'),
(2064, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:01:30'),
(2065, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:02:28'),
(2066, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:02:30'),
(2067, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:03:29'),
(2068, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:03:30'),
(2069, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:04:28'),
(2070, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:04:30'),
(2071, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:05:30'),
(2072, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:05:30'),
(2073, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:06:28'),
(2074, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:06:30'),
(2075, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:07:28'),
(2076, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:07:30'),
(2077, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:08:28'),
(2078, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:08:30'),
(2079, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:09:29'),
(2080, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:09:30'),
(2081, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:10:28'),
(2082, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:10:30'),
(2083, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:11:29'),
(2084, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:11:30'),
(2085, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360463&table=ATTLOG&Stamp=9999', '221010033	2023-08-15 15:11:30	0	15		0	0			\n', '', '', 'CLX8204360463', '2023-08-15 15:11:36'),
(2086, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463&INFO=Ver%208.0.4.2-20200918,9,7,43,192.168.8.101,10,7,12,6,111', '', '', '', 'CLX8204360463', '2023-08-15 15:12:29'),
(2087, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:12:30'),
(2088, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360463&table=ATTLOG&Stamp=9999', '221090656	2023-08-15 15:12:30	0	15		0	0			\n', '', '', 'CLX8204360463', '2023-08-15 15:12:37');
INSERT INTO `tweb_log_command_adms` (`id`, `url`, `isi_command`, `return`, `cmd`, `serial_number`, `tanggal_akses`) VALUES
(2089, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360463&table=ATTLOG&Stamp=9999', '220080663	2023-08-15 15:12:42	0	15		0	0			\n', '', '', 'CLX8204360463', '2023-08-15 15:12:48'),
(2090, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463&INFO=Ver%208.0.4.2-20200918,9,7,45,192.168.8.101,10,7,12,6,111', '', '', '', 'CLX8204360463', '2023-08-15 15:13:29'),
(2091, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:13:30'),
(2092, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:14:28'),
(2093, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:14:30'),
(2094, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:15:29'),
(2095, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:15:30'),
(2096, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:16:29'),
(2097, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:16:30'),
(2098, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:17:29'),
(2099, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:17:30'),
(2100, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:18:29'),
(2101, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:18:30'),
(2102, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:19:29'),
(2103, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:19:30'),
(2104, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:20:29'),
(2105, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:20:30'),
(2106, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:21:29'),
(2107, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:21:30'),
(2108, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:22:29'),
(2109, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:22:30'),
(2110, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:23:29'),
(2111, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:23:30'),
(2112, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:24:29'),
(2113, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:24:30'),
(2114, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:25:29'),
(2115, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:25:30'),
(2116, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:26:29'),
(2117, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:26:30'),
(2118, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:27:29'),
(2119, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:27:30'),
(2120, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:28:29'),
(2121, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:28:30'),
(2122, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:29:29'),
(2123, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:29:30'),
(2124, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:30:29'),
(2125, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:30:30'),
(2126, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:31:29'),
(2127, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:31:30'),
(2128, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:32:29'),
(2129, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:32:30'),
(2130, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:33:29'),
(2131, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:33:30'),
(2132, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:34:29'),
(2133, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:34:30'),
(2134, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:35:29'),
(2135, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:35:30'),
(2136, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:36:29'),
(2137, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:36:30'),
(2138, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:37:29'),
(2139, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:37:30'),
(2140, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:38:29'),
(2141, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:38:30'),
(2142, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:39:29'),
(2143, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:39:30'),
(2144, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:40:29'),
(2145, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:40:30'),
(2146, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:41:29'),
(2147, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:41:30'),
(2148, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:42:29'),
(2149, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:42:30'),
(2150, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:43:29'),
(2151, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:43:30'),
(2152, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:44:29'),
(2153, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:44:30'),
(2154, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:45:29'),
(2155, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:45:30'),
(2156, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:46:29'),
(2157, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:46:30'),
(2158, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:47:29'),
(2159, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:47:30'),
(2160, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:48:29'),
(2161, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:48:30'),
(2162, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:49:29'),
(2163, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:49:30'),
(2164, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:50:29'),
(2165, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:50:30'),
(2166, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:51:29'),
(2167, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:51:30'),
(2168, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:52:29'),
(2169, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:52:30'),
(2170, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:53:29'),
(2171, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:53:30'),
(2172, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:54:29'),
(2173, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:54:30'),
(2174, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:55:29'),
(2175, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:55:30'),
(2176, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:56:29'),
(2177, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:56:30'),
(2178, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:57:30'),
(2179, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:57:30'),
(2180, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:58:29'),
(2181, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:58:30'),
(2182, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 15:59:29'),
(2183, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 15:59:30'),
(2184, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:00:29'),
(2185, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:00:30'),
(2186, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:01:29'),
(2187, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:01:30'),
(2188, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:02:29'),
(2189, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:02:30'),
(2190, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:03:29'),
(2191, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:03:30'),
(2192, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:04:29'),
(2193, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:04:30'),
(2194, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:05:30'),
(2195, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:05:30'),
(2196, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:06:30'),
(2197, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:06:30'),
(2198, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:07:30'),
(2199, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:07:30'),
(2200, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:08:30'),
(2201, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:08:30'),
(2202, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:09:30'),
(2203, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:09:30'),
(2204, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:10:30'),
(2205, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:10:30'),
(2206, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:11:30'),
(2207, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:11:30'),
(2208, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:12:30'),
(2209, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:12:30'),
(2210, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:13:30'),
(2211, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:13:30'),
(2212, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:14:30'),
(2213, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:14:30'),
(2214, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:15:30'),
(2215, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:15:30'),
(2216, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:16:30'),
(2217, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:16:30'),
(2218, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:17:30'),
(2219, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:17:30'),
(2220, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:18:30'),
(2221, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:18:30'),
(2222, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:19:30'),
(2223, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:19:30'),
(2224, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:20:30'),
(2225, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:20:30'),
(2226, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:21:30'),
(2227, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:21:30'),
(2228, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:22:30'),
(2229, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:22:30'),
(2230, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:23:30'),
(2231, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:23:30'),
(2232, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:24:30'),
(2233, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:24:30'),
(2234, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:25:30'),
(2235, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:25:30'),
(2236, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:26:30'),
(2237, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:26:30'),
(2238, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:27:30'),
(2239, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:27:30'),
(2240, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:28:30'),
(2241, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:28:30'),
(2242, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:29:30'),
(2243, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:29:30'),
(2244, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:30:30'),
(2245, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:30:30'),
(2246, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:31:30'),
(2247, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:31:30'),
(2248, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:32:30'),
(2249, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:32:30'),
(2250, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:33:30'),
(2251, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:33:30'),
(2252, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:34:30'),
(2253, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:34:30'),
(2254, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:35:30'),
(2255, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:35:30'),
(2256, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:36:30'),
(2257, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:36:30'),
(2258, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:37:30'),
(2259, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:37:30'),
(2260, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:38:30'),
(2261, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:38:30'),
(2262, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:39:30'),
(2263, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:39:30'),
(2264, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:40:30'),
(2265, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:40:30'),
(2266, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:41:30'),
(2267, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:41:30'),
(2268, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:42:30'),
(2269, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:42:30'),
(2270, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:43:30'),
(2271, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:43:30'),
(2272, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:44:30'),
(2273, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:44:30'),
(2274, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:45:30'),
(2275, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:45:30'),
(2276, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:46:30'),
(2277, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:46:30'),
(2278, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:47:30'),
(2279, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:47:30'),
(2280, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:48:30'),
(2281, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:48:30'),
(2282, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:49:30'),
(2283, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:49:30'),
(2284, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:50:30'),
(2285, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:50:30'),
(2286, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:51:30'),
(2287, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:51:30'),
(2288, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:52:30'),
(2289, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:52:30'),
(2290, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:53:30'),
(2291, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:53:30'),
(2292, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:54:29'),
(2293, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:54:30'),
(2294, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:55:29'),
(2295, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:55:30'),
(2296, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:56:30'),
(2297, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:56:30'),
(2298, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:57:30'),
(2299, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:57:30'),
(2300, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:58:30'),
(2301, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:58:30'),
(2302, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 16:59:30'),
(2303, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 16:59:30'),
(2304, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:00:30'),
(2305, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 17:00:31'),
(2306, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:01:30'),
(2307, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 17:01:30'),
(2308, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:02:30'),
(2309, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 17:02:30'),
(2310, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:03:30'),
(2311, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 17:03:30'),
(2312, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:04:30'),
(2313, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 17:04:30'),
(2314, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:05:30'),
(2315, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 17:05:30'),
(2316, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:06:30'),
(2317, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 17:06:30'),
(2318, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:07:30'),
(2319, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 17:07:30'),
(2320, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:08:30'),
(2321, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 17:08:30'),
(2322, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:09:30'),
(2323, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 17:09:30'),
(2324, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:10:30'),
(2325, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 17:10:30'),
(2326, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:11:30'),
(2327, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 17:11:30'),
(2328, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:12:30'),
(2329, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 17:12:30'),
(2330, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:13:30'),
(2331, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 17:13:30'),
(2332, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:14:30'),
(2333, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 17:14:30'),
(2334, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:15:30'),
(2335, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 17:15:30'),
(2336, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:16:30'),
(2337, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 17:16:30'),
(2338, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:17:30'),
(2339, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 17:17:30'),
(2340, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:18:30'),
(2341, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 17:18:30'),
(2342, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:19:30'),
(2343, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 17:19:30'),
(2344, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:20:30'),
(2345, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 17:20:30'),
(2346, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:21:30'),
(2347, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 17:21:30'),
(2348, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:22:30'),
(2349, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 17:22:30'),
(2350, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:23:30'),
(2351, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 17:23:30'),
(2352, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:26:30'),
(2353, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 17:26:30'),
(2354, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:27:30'),
(2355, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 17:27:30'),
(2356, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:28:30'),
(2357, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 17:28:30'),
(2358, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:29:30'),
(2359, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 17:29:30'),
(2360, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:30:30'),
(2361, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 17:30:30'),
(2362, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:31:30'),
(2363, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 17:31:30'),
(2364, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:32:30'),
(2365, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 17:32:30'),
(2366, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:33:30'),
(2367, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 17:33:30'),
(2368, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:34:30'),
(2369, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 17:34:30'),
(2370, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:35:30'),
(2371, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 17:35:30'),
(2372, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:36:29'),
(2373, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 17:36:30'),
(2374, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:37:30'),
(2375, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 17:37:30'),
(2376, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:38:30'),
(2377, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 17:38:30'),
(2378, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360447&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-08-15 17:38:42	3	0	0	0\n', '', '', 'CLX8204360447', '2023-08-15 17:38:48'),
(2379, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:39:30'),
(2380, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 17:39:30'),
(2381, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:40:29'),
(2382, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360447', '', '', '', 'CLX8204360447', '2023-08-15 17:40:30'),
(2383, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:41:30'),
(2384, 'https://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CLX8204360463&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-08-15 17:42:00	21010001	0	0	0\n', '', '', 'CLX8204360463', '2023-08-15 17:42:05'),
(2385, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:42:29'),
(2386, 'https://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CLX8204360463', '', '', '', 'CLX8204360463', '2023-08-15 17:43:30'),
(2387, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&options=all&language=73&pushver=2.4.1&PushOptionsFlag=1', '', '', '', 'CKO9232060131', '2023-08-28 21:30:59'),
(2388, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=options', '~DeviceName=X802,MAC=00:17:61:13:1c:7a,TransactionCount=0,~MaxAttLogCount=10,UserCount=0,~MaxUserCount=100,PhotoFunOn=1,~MaxUserPhotoCount=1000,FingerFunOn=1,FPVersion=10,~MaxFingerCount=60,FPCount=0,FaceFunOn=1,FaceVersion=12,~MaxFaceCount=3000,FaceCount=0,FvFunOn=0,FvVersion=,~MaxFvCount=,FvCount=0,PvFunOn=1,PvVersion=12,~MaxPvCount=3000,PvCount=0,Language=73,IPAddress=192.168.35.9,~Platform=ZMM720_TFT,~OEMVendor=Solution,FWVersion=ZMM720-NF-Ver1.2.7,PushVersion=Ver 2.0.33S-20201204,RegDeviceType=,VisilightFun=0,MultiBioDataSupport=0:1:1:0:0:0:0:0:1:0,MultiBioPhotoSupport=0:0:0:0:0:0:0:0:0:0,IRTempDetectionFunOn=,MaskDetectionFunOn=,UserPicURLFunOn=,VisualIntercomFunOn=,VideoTID=,QRCodeDecryptFunList=,VideoProtocol=,SubcontractingUpgradeFunOn=1', '', '', 'CKO9232060131', '2023-08-28 21:31:01'),
(2389, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 0	0	2023-05-13 12:40:35	0	0	0	0\nOPLOG 3	0	2023-05-13 12:40:36	55	0	0	0\nOPLOG 4	0	2023-05-13 12:41:01	0	0	0	0\nOPLOG 0	0	2023-05-13 12:42:12	0	0	0	0\nOPLOG 3	0	2023-05-13 12:42:13	55	0	0	0\nOPLOG 4	0	2023-05-13 12:43:04	0	0	0	0\nOPLOG 4	0	2023-05-13 12:43:33	0	0	0	0\nOPLOG 0	0	2023-08-27 13:30:14	0	0	0	0\nOPLOG 3	0	2023-08-27 13:30:15	55	0	0	0\nOPLOG 4	0	2023-08-27 13:31:20	0	0	0	0\nOPLOG 4	0	2023-08-27 13:31:37	0	0	0	0\nOPLOG 4	0	2023-08-27 13:32:49	0	0	0	0\nOPLOG 4	0	2023-08-27 13:33:49	0	0	0	0\nOPLOG 3	0	2023-08-27 13:35:59	55	0	0	0\nOPLOG 3	0	2023-08-27 13:36:00	55	0	0	0\nOPLOG 4	0	2023-08-27 13:36:24	0	0	0	0\nOPLOG 0	0	2023-08-27 13:37:31	0	0	0	0\nOPLOG 3	0	2023-08-27 13:37:32	55	0	0	0\nOPLOG 4	0	2023-08-27 13:37:36	0	0	0	0\nOPLOG 4	0	2023-08-27 13:38:03	0	0	0	0\nOPLOG 0	0	2023-08-28 21:14:04	0	0	0	0\nOPLOG 3	0	2023-08-28 21:14:05	55	0	0	0\nOPLOG 4	0	2023-08-28 21:14:14	0	0	0	0\nOPLOG 83	0	2023-08-28 21:15:25	0	8081	0	0\nOPLOG 4	0	2023-08-28 21:17:51	0	0	0	0\nOPLOG 4	0	2023-08-28 21:25:13	0	0	0	0\nOPLOG 4	0	2023-08-28 21:27:21	0	3002	0	0\nOPLOG 4	0	2023-08-28 21:27:29	0	3006	0	0\nOPLOG 82	0	2023-08-28 21:30:55	http://prayogiacademy.c	0	0	0\n', '', '', 'CKO9232060131', '2023-08-28 21:31:01'),
(2390, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131&INFO=ZMM720-NF-Ver1.2.7,0,0,0,192.168.35.9,10,12,12,0,111,0,0,0', '', '', '', 'CKO9232060131', '2023-08-28 21:31:02'),
(2391, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-08-28 21:31:02'),
(2392, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-08-28 21:31:07'),
(2393, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-08-28 21:31:14'),
(2394, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-08-28 21:31:24'),
(2395, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-08-28 21:31:37'),
(2396, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-08-28 21:31:51	0	0	0	0\n', '', '', 'CKO9232060131', '2023-08-28 21:31:51'),
(2397, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-08-28 21:31:53'),
(2398, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-08-28 21:32:14'),
(2399, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-08-28 21:32:21	0	0	0	0\n', '', '', 'CKO9232060131', '2023-08-28 21:32:21'),
(2400, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-08-28 21:32:36'),
(2401, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-08-28 21:32:52	0	0	0	0\n', '', '', 'CKO9232060131', '2023-08-28 21:32:53'),
(2402, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-08-28 21:33:01'),
(2403, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-08-28 21:33:31'),
(2404, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-08-28 21:34:02'),
(2405, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-08-28 21:34:38'),
(2406, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-08-28 21:35:17'),
(2407, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-08-28 21:35:28	0	0	0	0\n', '', '', 'CKO9232060131', '2023-08-28 21:35:29'),
(2408, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 70	0	2023-08-28 21:35:48	1	0	0	0\n', '', '', 'CKO9232060131', '2023-08-28 21:35:48'),
(2409, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-08-28 21:35:56'),
(2410, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-08-28 21:36:42'),
(2411, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 70	0	2023-08-28 21:37:02	1	0	0	0\n', '', '', 'CKO9232060131', '2023-08-28 21:37:02'),
(2412, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'USER PIN=1	Name=tes	Pri=0	Passwd=	Card=	Grp=1	TZ=0000000100000000	Verify=-1	ViceCard=	StartDatetime=0	EndDatetime=0\n', '', '', 'CKO9232060131', '2023-08-28 21:37:25'),
(2413, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 30	0	2023-08-28 21:37:25	1	0	0	0\n', '', '', 'CKO9232060131', '2023-08-28 21:37:27');
INSERT INTO `tweb_log_command_adms` (`id`, `url`, `isi_command`, `return`, `cmd`, `serial_number`, `tanggal_akses`) VALUES
(2414, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=BIODATA&OpStamp=9999', 'BIODATA Pin=1	No=0	Index=0	Valid=1	Duress=0	Type=8	MajorVer=12	MinorVer=0	Format=0	Tmp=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\nBIODATA Pin=1	No=0	Index=1	Valid=1	Duress=0	Type=8	MajorVer=12	MinorVer=0	Format=0	Tmp=apUBEOAHr8QIAAwAAVQKAswdyJwkNdbX09ZTVcI9xRAQYeLj8ttvKfYZ8SSM7e7vph9jPaoF9znZ+fr7vDEmEX+ZSs0b/wYHQORy5nO8QOEPbxITROBq2gdr2PkTUx4fdJdO56NX5cGqJiorbbtK2TcO99W0ejY3+6VexzsC/9iAvkJDhdwrP09WiayLsk5PkUgbatJYlDDel1pbhUBmLr59pA3qq2ZnjXUaXvB1qMP89nJz+Gsa72YFtBeimn5/ik5BDL5pnEh4aYqLhkIHQKJxiFxkFZaXkiYTVcJthFDAoaKj9ms3YdZRoGSNra6v8HxiVcssvHmjQ7q79HRWc7/yyC3bO8bHhD+WB9OrDKHXH9LTkWOaA9+nGRVekt7fIXfnFePZIykopurrL3ErG/PuMzQVGvb3OWQ7w/7iPTr27gID1RjPPo4EyY5gww4PwQ2LYsIJ0BtU3xobvSFm7r4Z7p+opiYnrBUGkitR8FPIdjIzPvqw/BvFKPxL3T4/So7OiEe9VIi/SUpLVvLn1A6lQJw3UVZXS/bLjSKhRpAB52JjQ6jnsRZwYqR/s25vVbo7rQpO/blrh3p7ueMzo4/nQc0HWoaHTR9XHYthS8ESXpKTVQMbIZ8lX1V81p6fIz1n06a5Z3pZ5qqrLTFvl7Kucy5Iera3KSUrg1ugfCK8DsLDV9le9D/VnMegB87PY21qolPpgWuk3trbWGFCZmcdvJ8cu+bn0Cb+AO9R/DmvtfLzzBp6TPqF6j2je/7/EK6/uRb5VsBHjwoLH6KftWLdStTd2xYXO5YLjXuUBtT55yIjIa4juScyqeW/8y4vv69/rbvL93n75jo7sYOzjUe9hx2HnkZHyd3HeUvxixOxilJT1cnVZ1/F3wakFl5f4PzyG2j64rqUNmpr/PD+V99sZO4IanZ36M3iSIPhICNs2oKDN3kSNmdVpm/0w46PBG0GqltJyOvgxZqbpDHCo6A9knWrc6ankIeyEazx9nn/N7KzjJuKDbrl4m3zOr6/037V8fdZngwFBsrL30bN9fNMixgNG9bX2VLN8d9EnxEzNeLjY0vpzet1K6WvMO7vf0/9wfNJM7u5IPr7e0HxiQe9x1/E3gYHiZSBewuQiFL8WhITgoiHLxyGnMbwQh4ftryymzq5OPrEJioruri6vC+tLG7IbDY3CMQOyCPEEkq4J0JD5Pnw/pO1FDc0AU5PaO0KD3TxLslHn1pbZGNmh0AdOr078mZnUIdamV8RNrG94nJzZooQhWvlI6Cx7n5/kVrg8Zca11xBRoqLDQYNdZEI01tXYZaXGRENsZ+BX1PhUaKjLym5zS8Vb+ftba6vPz25RbtMc+v4ebq7OWT1S8U4RJ6ArcbHXhBbe9jWSBI8nNLTQgjCZdzE1AYk0N7fdnTUcPvp+LoQoerr3SDcFKvJ4R6K8fb33mHMACPF0KF4TQIDdLn+m2hlUrUSig4PaC/qi3dpTovGmhobDPMurTPder/4tiYnONcO2T+xd7b9AjIzBewTxyume+Lxhj4/wYjTu0fahp6MuUpLxYTbpVtsFo8QpVZX09XNs9diGIMkoWJj673po3OSrLdorW5v/aj9l22O8Lo8sXp74qRzyQDSlF7gSIaHDhCdMAyMmFLoXZKTEgigrBachMblVZ6fZy3EjDu0/zLZ7aqryjWI4E+AjO2M6ba3yAcCI/lBZiN+wsLDtft/X481klMwzs7PgadjQcc5j08kytrbzWv3DfFNO1op1ubn2VSnE+9RK1Y4yPLz0ExjD/pGPiI87P7/JKSXaWi4Yt/ICQoLqqkbxfy1VMtUlRYXtuGzx0L++NcgqCIjKX2r+9ZIrGIsIi4vvWk//cRmAH4Ytjo7s2F1sOwAVA50y0ZHhxUAUNBIXBNhsVJTn1kcWMhZKXc7sV5fLi1sJJp8XTlZnWprDdPW1j8Nu+vMdnZ3OsfCwnOht+d4goKD19MXNotVTxNhjo6PgSYBgpU5Uy91upqbmSKSxqePZxttNKan7Rz28+uKShNxMbKz0hK63dae3kN9PL6/hmPOKTjEoi8ISMrLCi1kEwaSNDpU3tbXlyFRB4KcaLZAruLjqZ3leRSo2IPM4u7vvg25bUi0xZ/Ipvr7tjG0JPhNET83dAYHgn8BVJxpPxNxKRITflkUSOAYAXdvJR4fYz/Si2tZ77yQKior7hO6hH/t/6iMNjY3+q6uCHch+6SsQkJDQ/LVPAR1j+GwRE5PF+ZJCBBqE/mhkVpbG/oCFSReB8+VpWZnL84mAQpqCovRsHJzO5c6FYx4lpucrH5/T2OM5ViG6GdodoqLy30sSY2QxPN0SpaXz2n5DY3drPdA/qKj4lngFRhpkNOcsq6v+tf1AERZjBtLgrq7Ndu77VsNWQ03/MbH863ZEywptyMjbNLTm9sS+6dnUUjD3t7fK3Z2jK9RaWx86urrp7p6wD/hd3gA/vb3/+pr0DLrO1DxLQIDQx4VnMQ2Ry394Q4Pd5YHyXgqWzGp+Bobe9tT1UAtXkWVxCYnf+tmSVgrwE3TwDIzMtdyUwQ7dNn+wj4/BqMXJ3jFHKUqtkpLCr/9PVXRaLNsqlZXHq396x2dYIMYfmJjAoFB8imBUMeUVm5vybfB5XWRl7n9Anp7TblFt8Bl/298+IaH459d1+ezBYiFEpKT36IA5demFRSJlp6f\nBIODATA Pin=1	No=0	Index=2	Valid=1	Duress=0	Type=8	MajorVer=12	MinorVer=0	Format=0	Tmp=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\nBIODATA Pin=1	No=0	Index=3	Valid=1	Duress=0	Type=8	MajorVer=12	MinorVer=0	Format=0	Tmp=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\nBIODATA Pin=1	No=0	Index=4	Valid=1	Duress=0	Type=8	MajorVer=12	MinorVer=0	Format=0	Tmp=apUBEFwDCM4IAAwAAYzzBU+xTbGmTphoukpEF9QGtApTpb5Cb32QkudaAXEWdrhqcJOQLn+Nlk57bYG2ekgYm0BjiP6dfVJGi5kdapSRtQCTfBJ8ieerfI0flmiWhwV8oLGBgJ8Yo5qdcafYkSua0bCzoFSMnb2NS/l5y8U5pceBPZ2vvMfEubjpy/82SSYzeE1h/01CleCo07WrpN1bpyPa7kCcb54jO5qiWVbry9dQ6w6RD3Oi7ap7jngnAj/nAz/O4ZzD40S/xH6I98eMFNPUn4BP0S6cC9fE0J/4lfhj3Z9g37IhyCvl+qRHyTDsI71b32UxedOLFCnWNfnl2FPdEcBOQUPDUkUph+h5tatNiZC6P6ksq0JVYavgTeqtPH3aqmCh4Z1lg+eYdwZqG9ModC/PsY4CO4mWaHdhgopjcml/P4aTw7tDf0eHVWy3k5V1Tr6e6XBqkWdXhx9JWZNFYXq8rZ1sULoZWAyh01K1vd5dnrktVKy5qakCpmqjY6U6kv9T/LG41dg49O3V9TMyQBEvT1Ds60bR4KTd3KAgu9PjH24dnBtrqJWXdqzUkOmtlwyWc4kKeud1LPanOyPyuUc9h2M/+MLHdVXFClTzCvWDzxwzj2mXFwuE3vlcY71aM9czIi3zpZcod6smJTPpbehLkT2RxwU2BD/5OlhjvXK0X4FxhLSttg+6iEG7U61Orl+xkbBLnXGswDkbu+Bcpr6+QZ6Da4GwhhehKpdRudGQdn6FjGtz+YdHmbGEw7/BhI+xip+bBZaXNwl6u2N3rpOPz+pQrxWQl8cZ+psjHV5fT1tGv7ur3mWXWFtYY2yfXw8yY3HLR0hwp73EdT34AUAM6D06w9S/Fab7NCxUyDHw0J0di1K6GSnX7OSosM1gKHiEfdzoqeljJ5LqxPPKaJDN8fGICJJ7yIXxCoSjAzyIfwXEPDkBRX/0Tot9LA0fjyvVbcMqEVGvZZ1b4+DaH+1GOBEUB+Bdsx8tCaN0rSsz7v5R8cvttj9P1Dp/j7kOOx7BTk9biAWOt8lOG7/0Tgant1I0i5VajEeVKZDno0YdX5tr+luiZgaXiKuIc5FJtIuOBZZLioCQJ+ZEvyOYwZ+fTQN1foZ5eMWRd3Bwlkp/zxZRaJsddGo=\n', '', '', 'CKO9232060131', '2023-08-28 21:37:28'),
(2415, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131&INFO=ZMM720-NF-Ver1.2.7,1,0,0,192.168.35.9,10,12,12,0,111,0,0,0', '', '', '', 'CKO9232060131', '2023-08-28 21:37:31'),
(2416, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=ATTLOG&Stamp=9999', '1	2023-08-28 21:37:34	0	25	0	0	0	0	0	0	\n', '', '', 'CKO9232060131', '2023-08-28 21:37:35'),
(2417, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131&INFO=ZMM720-NF-Ver1.2.7,1,0,1,192.168.35.9,10,12,12,0,111,0,0,0', '', '', '', 'CKO9232060131', '2023-08-28 21:38:24'),
(2418, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=ATTLOG&Stamp=9999', '1	2023-08-28 21:38:35	0	25	0	0	0	0	0	0	\n', '', '', 'CKO9232060131', '2023-08-28 21:38:35'),
(2419, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-08-28 21:38:42	0	0	0	0\n', '', '', 'CKO9232060131', '2023-08-28 21:38:43'),
(2420, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131&INFO=ZMM720-NF-Ver1.2.7,1,0,2,192.168.35.9,10,12,12,0,111,0,0,0', '', '', '', 'CKO9232060131', '2023-08-28 21:39:19'),
(2421, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-08-28 21:40:16'),
(2422, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'USERPIC PIN=1	FileName=1.jpg	Size=10628	Content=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\n', '', '', 'CKO9232060131', '2023-08-28 21:40:21'),
(2423, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 69	0	2023-08-28 21:40:20	1	0	0	0\n', '', '', 'CKO9232060131', '2023-08-28 21:40:22'),
(2424, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'USER PIN=1	Name=tes	Pri=0	Passwd=	Card=	Grp=1	TZ=0000000100000000	Verify=-1	ViceCard=	StartDatetime=0	EndDatetime=0\n', '', '', 'CKO9232060131', '2023-08-28 21:40:25'),
(2425, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 36	0	2023-08-28 21:40:22	1	0	0	0\n', '', '', 'CKO9232060131', '2023-08-28 21:40:26');
INSERT INTO `tweb_log_command_adms` (`id`, `url`, `isi_command`, `return`, `cmd`, `serial_number`, `tanggal_akses`) VALUES
(2426, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=BIODATA&OpStamp=9999', 'BIODATA Pin=1	No=0	Index=0	Valid=1	Duress=0	Type=2	MajorVer=12	MinorVer=0	Format=0	Tmp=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\nBIODATA Pin=1	No=0	Index=1	Valid=1	Duress=0	Type=2	MajorVer=12	MinorVer=0	Format=0	Tmp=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\nBIODATA Pin=1	No=0	Index=2	Valid=1	Duress=0	Type=2	MajorVer=12	MinorVer=0	Format=0	Tmp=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\nBIODATA Pin=1	No=0	Index=3	Valid=1	Duress=0	Type=2	MajorVer=12	MinorVer=0	Format=0	Tmp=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\nBIODATA Pin=1	No=0	Index=4	Valid=1	Duress=0	Type=2	MajorVer=12	MinorVer=0	Format=0	Tmp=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\nBIODATA Pin=1	No=0	Index=5	Valid=1	Duress=0	Type=2	MajorVer=12	MinorVer=0	Format=0	Tmp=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\nBIODATA Pin=1	No=0	Index=6	Valid=1	Duress=0	Type=2	MajorVer=12	MinorVer=0	Format=0	Tmp=apUBEOAHeUwCAAwAAV20By8sJLxIttBOUaglJCG7Vv8fhtsUwjibgJ50yjzBGhGYB2zwAZsHiQBnIHj7LnWOIBj83S0IdQiHAHr19PN6YX3vM2PkaWOLZe/ElWttMod5uCjf9UYID9HX9BqtriUG+U/OvTO41VSlMMjFzMvLWS2NUzWcJn3JZ8iwwttqZLGo2NkjhDt4XoBhpnbEcTxzjRe+ARC9BxWQ53CNub67bO34gwSkWOgEqAqmE+kbQBmijBnzXHasCod7Ef1UWuR54GbsTYsK90HoTmQD8gH/DPY2fLrEJKWfwFs0ooJboMxQPinN3GKY1L5oxEXcPNxJlhbsHc5WpxDuGuRT4tHjXOcGONqg9DLGGLgEKlW7Kiiij3jty8p3FCrg0TeCDN0YGAecD97W03BnDpRnIpP1ftefiIpwKPOP9WcBLNYlmzd5be4/inuHP+DLGXMLfoVtyFLe0S4GvaC3ANb15uqlvB3vsaJMS6Ovxf4QXeRPokfJTWhgmiuab5FhJELbJdQv2TGskFPUzbDFdYCMVc5V3H+38XQOou1uBr4QR5zuRIEN7BIfpVmKfrVAFvMJge0J8eBM++VdFfH4ZwF4hxylWI9CmRS6Rue7Z/5kRZu0akG9xnw7dNsrNoHeNLrcXjQxgcKMTb+2x2FgStBpsr6dbM1WvFw+VuwxGMiowulRpBjS/q4Nsd34QL6vJgn5vbpIv5YcPe8mx3SADnBzwprjfsf2eGqOZpruGJpx4xxqnJNmjiH91Qxni3d/9tuLJPvR/WbOj5tjE45hfoSHEp6VDjMOqLtKJrwvDyq5s82upa4HtqHg5bgl6VWl6+jpFMrhyWmW1M2zydaxJdZGZs5F3mm/WYMyWMVfxauqdiuhXYdtt20RFLkXuQF+nh0cVZqxuVCmgPWH6KGhGqZ2c/J17ElPAXF0Ca0f8Hf2R6uB7R6vR+Zt9Jn3Bp8I76fsZWpBaJZ30sSUWnHRX3YkIyOlfMg2uUHMa9JvSLdpRdhrSiMiSbMdpRMaz0/x7xftTMWjsL02SvxcFyUIuw9T0+HbCFeC7BUcO/UR2D7ENckxgjgi8JwllG2C+yqenmKZdN+Hgm/2C4WE52d6Z5/TC5yPBgYwjeXM+zzEm+p25WyRdI43JkLV1L3SPtgEL7r5BPpB0B3mOrHHPR/EVebnM749Fr8p2L+0RN3e3pqfbKKbzc7WzcewocmCXqAlR4zJIYIxqB2e9HWX/Q+QBZbkY/JtQ/1dbK0RpVqvuFimGnmjEIOAjxn19BlyH3Blofx88VpTee/u5GX3COdg72YVmxOd+EmNKSrRdppRSJF+VWzegDh/0EZNZJJYJic+q81MkUojzb82tTTtEz+wPz7HSwPNHM9SUbKkpiL5CKGvB1vaD/NGyJcVnJvbEffFmzWUwZI5MAHX4gSd3WRqih7aLZUPZv/CMy2Ta2jZdtfbevTsJd4iiDnljst8wToAfpxqYXrIwlIvKtRVQw76X/5JJyz/Jra4IR+6PBypF+VP58w0PewzwGORkStoMDp3j9hXOyBosj2HwKQmOH6OP4bY29qsd8ZIeV2U6U2PR5XvCp1kBF5CeOEQ5Q2CWZpRC4znH+JXgu32VBvmiKZa5X4Ei0p8oxa5GQrkDLVJ/oUP+r2E+xf8iT3AL9tzjyiBsdxUwXuHfN3G1CvXOdZoxU40s2ul2SLpR1q0G+M/MOBRM+ZR4MZB2EEhvPkiVt+4S6gs9StTX2IzzHONd5YQNx/n4zN9mGLgd5OMI4zQKp4ulWZj1fJ/Yp+KK9li8dhq3oNp0SDY0nbDb+RkeoieOst3zDPihocC8w+xC6xE2Cb/2FahDVjyWaw0WklSwapfxvXJUVvo4iaTO9U3Isbear41lDqCxtZyw3/Lo7xWhXHAjCzMLymADZxusXkDELiFGUe5ERoI8v15A3wGg1DuCI4NthqrduYGEapaAq0G7v5WGKISrRymsEyU6oxyZGiQCRe79Wroso2vUXzHcoBawcYiM8o7gnZROcJMQ9qrwd8nRcZq32fNp1xS6twDVsnAWcKqpRu44tjRpQyjA/S6tStSyytL+DaJb5Cce5YRkR8W45Rxy37BwiwBnNkSfv/aYMgElQojkgLwDIvzlx9ohNvnE9ub/GLjh+NsFIdv4D7IivbTP/kPRrEqWlQKWVhOufmr20JD0hLmTUzmHPs3GMtF5ANS57Jic2+QllggkSGWnUZKPCnRM4PKKlk3qYp1yVKsoz+DxkjzHUwWA+7vSJ8dtAoC9vcSV1/jq1WBgOBb8nPkH4mI/2aKo43nWViBAaLppetcFpih/xX28x4fsW73RP6TBg/Dd8s+yac0zoh+M9vRWizelmMvxZnHwUg0uUPMldvMIknBMhy3shFPUa/iFqpLRkegpv8OtqIpINYO0kK6D9ctFxcPM8rtH29o6zN7wS2eki/z4iyDAgH6YT/aBoprYHZwDGT8KXNr19//hNLBb2MwxzMfw2QbPzqKf5ebM3BzcrYpG9TzVksOGPZLXNuj3QLnIUVMHFxH4V7r9ztfUMEiTMHbQSYnazg3NrWUumE5ICcmrayCeIFfOi+txmIywyIGB+qak2wHAEq7lxTk5EydfPF6c6UGWVFVSYUUqw8TcqnmdXwb41uP6O789JTiU+b29pJaS7UL9bEA/bKB6kH5\nBIODATA Pin=1	No=0	Index=7	Valid=1	Duress=0	Type=2	MajorVer=12	MinorVer=0	Format=0	Tmp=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\nBIODATA Pin=1	No=0	Index=8	Valid=1	Duress=0	Type=2	MajorVer=12	MinorVer=0	Format=0	Tmp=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\nBIODATA Pin=1	No=0	Index=9	Valid=1	Duress=0	Type=2	MajorVer=12	MinorVer=0	Format=0	Tmp=apUBEOAHldACAAwAAVDsCiH3T/6mCvROKvRK+wqwSFZyiM6Oeyx0EHeEx8Zk5cwYLdnbmiaKkCBlloWUdN2Yd9luz2Pz+gYP2sTYLfN62QJibuV8x53E6n94HHKUHTbo3ymiA9fSC/X1RAdEICXDJ+Mc31PDWr9X7/DITMswrFAmaD881DSRrsoovUObP5i4h1nCIIuCdoBVK2UtbMI5x5FPn2WTSAmQt0kaFB66HwJ4caISEuqBHo//qFaaZOiIVndU7ggFtFganxXs/FLsUpy3bZ5iSPAOVbtoZJxq6ALTN1POw3NQ2t9+XcbDoaxSZmMuytQ9lGoqMbKSTkrYYs3pNU42OqBfRas9FBPl4R/csPukTbKl2q/2u13EsqggwujKa5OawDrlgGPr7h7GNo3cz5zWKpTvDwaYJAt/l3nSmCJuDIlk8YQhJWJ/0GjwjXJ/03ZoccBlNjeXOuQyj91MX9xD+k8n98rb1AGrJ6YQxh/lU6rHxFcr1zteoAzIL2efISbYIJE5JpNNanRh37dZiywymF8lhzirJC9QztJiaZ9vkpiRmKcatwIakpiQp1erFFb4VqDgG+N7WlSR91AHmuzirIb0B5H99Oxbg6L3ThsbYphhukoR4+RrsGhAMqnR3DaIlHqkWiSDLsSsNt0zurvCaLSulS/NRJ5AwUBdQ8KqzM2kGju2zOKzOrgSovyg/vnFsE7aANLyD9XcRu3hy44WGuT+hc+VFMPtZmfQJt4EnXP+hpcvm/vcKoMgwpEq1WbyYfjfn2ibavppdm/OZOw7h5Z3Zc5t5Do0yWYPsbtU0/i2DgW5IlkO8ADAGeMfFRTIWcjHL1c9GsJRTj2+P7xpzc8lxbs1tEIv00fSiC0kK5rOqFTZcy0/gHaglx6NYQa4S24fBJdtCrQDRn1Yq4xa/f8FdRmDhHJV4435bhvxqaieeH9+h+3lcvyyRmZvVfZKsL4YmWcV+gSz9q2tOn4irY9QxcDdVKVahs1PZ9sxWWd1lUhvk4lvhUmQwFmr5fTosOrAWaNNLqzspr3Z8kECA/4uJa6tDPVLWNeNZ3phhHd4bsBpw20ae5wwkm7Sa/j9gGr4adorA938xo+RYHX72ib+9X5tZCyV448AzjLEOZWPH2rGfcwxHW7oAvhA9U1S0Rpe9E27S1L5XsfmXewZFaBV5+tVzBoFoU8t2W3Ro81eMTWeuTnEzS7BOaaNdXyiMUqvVcLdP6K4Nr+8W7RJZeYE9ZsVnOpFuUnpUesV8lzmWeFUgxz0HE6QifZdoaxy4R777hcL63r58E+ZgmRblZ73BerlbOPwSfnTLFPMycg70F5UXcylpYZwskxN1d1K3y+eISczy0rRSA/J8jQCRe81Vbi9PMGvQ10C/P3hqbPvQeqmBflU3fdAwjz7jOwTyziHcIs8GxuDHD35kCQiJ58hZYiNLfQebhYogyvjbdMOB2GP45lsn3PgeY86HXs3e+p/hHrswz8X7e8pRPT74w6xsdpMvfrvPgK5odUaKuMQWqDOzVZD6vjvaD69tDW6kU9hPtfDLmCZMD+D21NZNMAoh8srrCo7d4hG+b9OE6MPuE75txwT8w6wX16tBAQKke4VDudzHlCoUu1DG05r7ATuV1vz/P7781jgZkSaY7u7SO4GbWTrUuxgrYlV3MaYQD7Rxjej2tJZ2F+RKtzTnDaXZU7HzMvKc7/AScIytjIbsT82vRTjG7c4D6MlDhnV+wGo9FTTq6IjLT8I6pQTzJ+RNR6VHJqaY295aIQMg5IrdcEknCTaf8cp9zxlCgnXL/F/ZGhi89tn+d/IMuTGg2FhxehtzNMt0Tcg0K9T00q/yCAhE9ysDSb2Qswb7LnHuwdP5FfMzbtNyM/YIJGbkiTH0LgsnCqQPDDGKI0sMswgqlDZwizSxVxWE/4VFEQasW8alpVjThK5AoKs+vtSXOQKruFqjH79TpCg/B9upgv0WgqJExKh8ogW5/5N7v3iQL/v5EWy/7BIslJ8OlPSyDTOfnCS3J5iPqKYOMt8kiUkntkgV6OaSihCorg9vMy3Gd6+5BdCu8NGvy8cWqOyuASxRQDnrLpNA7jZ74M+xmV/64HJxnLKf2c8AoYFKpJnCyCOhmfjG3X2jc8JmiuCjPUh9f43ZG6bB5kewwCeNoXrgTWLMsYyz+eZCf4q80u5X/BF9vU5z7Xc2d+hOh+mPeQR76lX1Oo1NheWI2970iiLJd5vIyxAutdtWId7oTmHgXt1jzotpd0sKI/5hWv8bbRnuGFcDJtkEwmiXIUE+ASphXqk6BkN8u59ohwUg/ZYG6HvVPikrnJRqWJMQBqylQ+aCkAMZEu1aQKAJzpROcJxPs8kOl01gTwn0mxktcTSIIfeRGWzTr0m0KZYUkqyulvvyhBatBrFvqDwWeukVPxQHljZu1NUrwHml541Y/wTOZWOFnfjG+P+iZZsattmCnDV0GDHBGoU/tYsiND0lgyEZoWJmNmO/dFpKe7EwSLiyXFx5gaN65WOaU+8qwOkLfQBBSAH3CG9Bz/HzsVE2TXrFe/ETF21T+FdcD41tDS6m4EqlGjLu8WduSaM3GPcVYRh1lEnrNE0ziyXno1B7QX2T78bFQ2Rm/JvcP8LBIWCqRUPrhj3/P2tCHcciosLjVThBIH9/Pp6lxD5t0vuthm/Cm+/A2ySTbO3\nBIODATA Pin=1	No=0	Index=10	Valid=1	Duress=0	Type=2	MajorVer=12	MinorVer=0	Format=0	Tmp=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\nBIODATA Pin=1	No=0	Index=11	Valid=1	Duress=0	Type=2	MajorVer=12	MinorVer=0	Format=0	Tmp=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\nBIODATA Pin=1	No=0	Index=12	Valid=1	Duress=0	Type=2	MajorVer=12	MinorVer=0	Format=0	Tmp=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\nBIODATA Pin=1	No=0	Index=13	Valid=1	Duress=0	Type=2	MajorVer=12	MinorVer=0	Format=0	Tmp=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\nBIODATA Pin=1	No=0	Index=14	Valid=1	Duress=0	Type=2	MajorVer=12	MinorVer=0	Format=0	Tmp=apUBEOwDV9ICAAwAAetUD6MAKbnJJ3LNbOwQOIg+3ObsnDhmlyOQjtknfocfa5wmnHMNgI4h9SGcbNd4BW+SCwzw/HBp9pob5syA6HjOl3KezRKXR7NbVKj3K17nu90GX6tfUMfmG8QSrKYaNOvNE1rgo163M7Q8IpK7at4/lcJun7EyXXePW3aHa3ovdsOmes9XJu+wBLwH/GsRERYdtkr0kUGCBoWuXKeJun4brOJcr4GioqcKC6QXdFr+hhIS6g+GVhmzC2Trcx63QbttROMTF705x9B+LNWLwYHPfDKFa9cg0dYwK9VjwSraNjIj3iOcZh+jXMriElq+Vc9KMu4fU7zZN6AM2NUvIfEuLEYh2y5QgxY0auwX1DqPf2JynnKMMoaHj96DAvhuLvvzkhpv04YNDfMuhoVv8CH++GaCBX+Sd8fkHpznMMpvj4zSb5Js4M1TLU5T+lm4+1/HQt6gLiciFxsewshJwBfPVxK+vfevr5PLKsTVa7C/z7lmm9s9MI/RyqFY1cTIi4+NdSuqqFLylk8MA5KZamj/DUZOG7FmF1y9mhZX7woXVOeIWv/2Du1y7fWoHI73W1vt7KF+cVlCQ/2+vedpGqaP9xL9v0liiYxvM8aHNirLhDM5iiEmf53A1dSZ0qtAT07VzNFqlklfNq3srf051eA/NULlrucJ8K4PW/QTt0q31ENLvkP8Ds8SFe7Cd2+UNzt4loNvF5lpB4WcGfcL8fj/GJJ1/+dxd3bdCpwDZthu/pODfoIs0j7nb3zrc4vOe5vqNhT/l48ICaQqDKe/r08AIlrLr/7wx0bNPjw3RMhPP6MSzrMcwDmWUsXUNruYYZ+9R0Qvw88wycQuuYdf37dpVYKu26+gvwOfepL6EBifZbpDumUYGHBx7gsVfHCLf3F/cnh4hXOGdnt9hIR5e4B3jY2EdImJbmmWkGOdnWxldJmZYZ+LlliiXFhdo1ugqrhXqlpUrFq5tku2TLBLsbK7qEdBQb1BOMI7wTvHMck0Ps8+zDg4Pios0yTS0tQpJyIo0yYk39kf5eIe4RDgGunqB+LqE+4T/vLi8QsCAvTx8f0L/QcA+wfxBvn2BfwM9wX0/gwN+gjs7e8TEA34FxHu5OLj5Rzl3dkh1Nsn3NooKCvVJtLS0T3JNjQ8N8gxP8XCxsU/LDa0sk2/QUZKvEGzublNT7mzq1aqrqmqVahQpaCuo1pZoWFxYWRhn5Vsk2hrkYKabW1wiY17jXZ1hYpzfYJ8eYN+f4SKgIOFhnyZfomCc42Oj7aRkpPAlZaX6Zmam8idnp/voaKjNKWmp52pqqsZra6v2LGyswa1trc=\n', '', '', 'CKO9232060131', '2023-08-28 21:40:27'),
(2427, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=ATTLOG&Stamp=9999', '1	2023-08-28 21:40:28	0	15	0	0	0	0	0	0	\n', '', '', 'CKO9232060131', '2023-08-28 21:40:29'),
(2428, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-08-28 21:40:54	0	0	0	0\n', '', '', 'CKO9232060131', '2023-08-28 21:40:55'),
(2429, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131&INFO=ZMM720-NF-Ver1.2.7,1,0,3,192.168.35.9,10,12,12,1,111,0,1,0', '', '', '', 'CKO9232060131', '2023-08-28 21:41:16'),
(2430, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'USER PIN=1	Name=tes	Pri=0	Passwd=	Card=	Grp=1	TZ=0000000100000000	Verify=-1	ViceCard=	StartDatetime=0	EndDatetime=0\n', '', '', 'CKO9232060131', '2023-08-28 21:42:13'),
(2431, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 36	0	2023-08-28 21:42:11	1	0	0	0\nOPLOG 6	0	2023-08-28 21:42:11	1	0	0	0\n', '', '', 'CKO9232060131', '2023-08-28 21:42:14'),
(2432, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'FP PIN=1	FID=6	Size=848	Valid=1	TMP=SzlTUzIxAAACenkECAUHCc7QAADqeukAAAAAgqcTj3o/AIQPsgCAABd1fABIAHwP/gBYelwOTQBcADMOqnpnABUPhACqAHx0JABzAN0OvwB3enIO1QB5AFMPd3qIAGYPRgBbAN91fwCoAFsPkQC1eksPfwDCAI0PY3rIANEPSwAXAMl0qgDVABgOYwDbem8PZQkGcuJwuHv3kuuZ7fn7AkhxKGmCgBvj1Jn1YqKFOgHimdKQbnVbGPppgoBK6Ml4+fdZDdL7uoCV+XIb5fXy6JcM0+3ODZN5ZRcf9IT1XHqFg+FvPO+wAscDVYohCmOIp4SEg3PxzK4+0AnF+VqqK7sXSAUHWiUBAXUR7cAAqVMSUwgAPzAyTEZ9AZwuDEw7zwCIQ4H/g4zBCMWRPHP//sH/VgrFiUL6c8KDwgUAvEV/AwQAtUcTwPoKAvtJAP41wErNAGo3dsGZcw0AlVr1u/9B//8+wNQAJTHjLsBA/0U6/jx9AVldcMN4BwoCJVz0/jXAwOgMAh5j9/1BVMAF/gt6Y2N3xMGESQYC0GYQQ/8LAEVuge3DwsF4CwCzdH++wJdywggAUXcEh0dZBQBve7HDl3YBjH6AkcMFwsC7aQgAlH4JOz5NcwFxiHCXgwQKAgOJ9/0zVP/CAHD3aJaLFADkW57DHXD+w5eMwqsGAgCoYMPBgw7FYse2//36wP3+OMD9hcHAEQDfvWXBwrj+wo2bwsSGBALe1InLwxEAGsegAnjBw8Knw/IHArrcno3JxQrFf+G8/v34+/79gw4Cmt6iwf+FxQSuwbsMANrlosAFgMG+xMOXUkIA10MDewAAlgDSIMUAED9TAA==\n', '', '', 'CKO9232060131', '2023-08-28 21:42:15'),
(2433, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131&INFO=ZMM720-NF-Ver1.2.7,1,1,3,192.168.35.9,10,12,12,1,111,0,1,0', '', '', '', 'CKO9232060131', '2023-08-28 21:42:19'),
(2434, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=ATTLOG&Stamp=9999', '1	2023-08-28 21:42:18	0	1	0	0	0	0	0	0	\n', '', '', 'CKO9232060131', '2023-08-28 21:42:19'),
(2435, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-08-28 21:43:04	0	0	0	0\n', '', '', 'CKO9232060131', '2023-08-28 21:43:06'),
(2436, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-08-28 21:43:21'),
(2437, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 13	0	2023-08-28 21:44:01	0	0	0	0\n', '', '', 'CKO9232060131', '2023-08-28 21:44:04'),
(2438, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131&INFO=ZMM720-NF-Ver1.2.7,0,0,0,192.168.35.9,10,12,12,0,111,0,0,0', '', '', '', 'CKO9232060131', '2023-08-28 21:44:24'),
(2439, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-08-28 21:44:30	0	3002	0	0\n', '', '', 'CKO9232060131', '2023-08-28 21:44:31'),
(2440, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-08-28 21:44:35	0	3006	0	0\n', '', '', 'CKO9232060131', '2023-08-28 21:44:36'),
(2441, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-08-28 21:44:51	0	0	0	0\n', '', '', 'CKO9232060131', '2023-08-28 21:44:52'),
(2442, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 70	0	2023-08-28 21:45:03	1	0	0	0\n', '', '', 'CKO9232060131', '2023-08-28 21:45:05'),
(2443, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-08-28 21:45:25'),
(2444, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-08-28 21:46:28'),
(2445, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-08-28 21:47:30'),
(2446, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-08-28 21:48:32'),
(2447, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-08-28 21:49:34'),
(2448, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-08-28 21:49:46	0	0	0	0\n', '', '', 'CKO9232060131', '2023-08-28 21:49:48'),
(2449, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-08-28 21:50:36'),
(2450, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 70	0	2023-08-28 21:50:52	1	0	0	0\n', '', '', 'CKO9232060131', '2023-08-28 21:50:53'),
(2451, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'USER PIN=1	Name=tes	Pri=0	Passwd=1	Card=	Grp=1	TZ=0000000100000000	Verify=-1	ViceCard=	StartDatetime=0	EndDatetime=0\n', '', '', 'CKO9232060131', '2023-08-28 21:51:02'),
(2452, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 7	0	2023-08-28 21:51:00	1	0	0	0\nOPLOG 30	0	2023-08-28 21:51:00	1	0	0	0\n', '', '', 'CKO9232060131', '2023-08-28 21:51:03'),
(2453, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=ATTLOG&Stamp=9999', '1	2023-08-28 21:51:14	0	3	0	0	0	0	0	0	\n', '', '', 'CKO9232060131', '2023-08-28 21:51:16'),
(2454, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-08-28 21:51:23	0	0	0	0\n', '', '', 'CKO9232060131', '2023-08-28 21:51:25'),
(2455, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-08-28 21:51:28	0	0	0	0\n', '', '', 'CKO9232060131', '2023-08-28 21:51:31'),
(2456, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131&INFO=ZMM720-NF-Ver1.2.7,1,0,1,192.168.35.9,10,12,12,0,111,0,0,0', '', '', '', 'CKO9232060131', '2023-08-28 21:51:39'),
(2457, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-08-28 21:52:40'),
(2458, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-08-28 21:53:43'),
(2459, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 71	0	2023-08-28 21:53:57	1	0	0	0\n', '', '', 'CKO9232060131', '2023-08-28 21:53:58'),
(2460, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'USER PIN=1	Name=tes	Pri=14	Passwd=1	Card=	Grp=1	TZ=0000000100000000	Verify=-1	ViceCard=	StartDatetime=0	EndDatetime=0\n', '', '', 'CKO9232060131', '2023-08-28 21:54:05'),
(2461, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 36	0	2023-08-28 21:54:03	1	0	0	0\n', '', '', 'CKO9232060131', '2023-08-28 21:54:06'),
(2462, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 70	0	2023-08-28 21:54:33	2	0	0	0\n', '', '', 'CKO9232060131', '2023-08-28 21:54:34'),
(2463, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 70	0	2023-08-28 21:54:38	2	0	0	0\n', '', '', 'CKO9232060131', '2023-08-28 21:54:41'),
(2464, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131&INFO=ZMM720-NF-Ver1.2.7,1,0,1,192.168.35.9,10,12,12,0,111,0,0,0', '', '', '', 'CKO9232060131', '2023-08-28 21:54:46'),
(2465, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 71	0	2023-08-28 21:54:45	2	0	0	0\n', '', '', 'CKO9232060131', '2023-08-28 21:54:46'),
(2466, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 4	1	2023-08-28 21:55:04	1	0	0	0\n', '', '', 'CKO9232060131', '2023-08-28 21:55:05'),
(2467, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 4	1	2023-08-28 21:55:21	1	0	0	0\n', '', '', 'CKO9232060131', '2023-08-28 21:55:21'),
(2468, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-08-28 21:55:47'),
(2469, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 70	1	2023-08-28 21:56:29	2	0	0	0\n', '', '', 'CKO9232060131', '2023-08-28 21:56:30'),
(2470, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 71	1	2023-08-28 21:56:31	2	0	0	0\n', '', '', 'CKO9232060131', '2023-08-28 21:56:32');
INSERT INTO `tweb_log_command_adms` (`id`, `url`, `isi_command`, `return`, `cmd`, `serial_number`, `tanggal_akses`) VALUES
(2471, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 71	1	2023-08-28 21:56:33	2	0	0	0\n', '', '', 'CKO9232060131', '2023-08-28 21:56:33'),
(2472, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'USER PIN=2	Name=asd	Pri=0	Passwd=2	Card=	Grp=1	TZ=0000000100000000	Verify=-1	ViceCard=	StartDatetime=0	EndDatetime=0\n', '', '', 'CKO9232060131', '2023-08-28 21:56:44'),
(2473, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 7	1	2023-08-28 21:56:44	2	0	0	0\nOPLOG 30	1	2023-08-28 21:56:44	2	0	0	0\n', '', '', 'CKO9232060131', '2023-08-28 21:56:46'),
(2474, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131&INFO=ZMM720-NF-Ver1.2.7,2,0,1,192.168.35.9,10,12,12,0,111,0,0,0', '', '', '', 'CKO9232060131', '2023-08-28 21:56:49'),
(2475, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 4	1	2023-08-28 21:57:11	1	0	0	0\n', '', '', 'CKO9232060131', '2023-08-28 21:57:12'),
(2476, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 13	1	2023-08-28 21:57:31	0	0	0	0\n', '', '', 'CKO9232060131', '2023-08-28 21:57:32'),
(2477, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131&INFO=ZMM720-NF-Ver1.2.7,0,0,0,192.168.35.9,10,12,12,0,111,0,0,0', '', '', '', 'CKO9232060131', '2023-08-28 21:57:52'),
(2478, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-08-28 21:58:53'),
(2479, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&options=all&language=73&pushver=2.4.1&PushOptionsFlag=1', '', '', '', 'CKO9232060131', '2023-09-02 09:27:41'),
(2480, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=options', '~DeviceName=X802,MAC=00:17:61:13:1c:7a,TransactionCount=7,~MaxAttLogCount=10,UserCount=2,~MaxUserCount=100,PhotoFunOn=1,~MaxUserPhotoCount=1000,FingerFunOn=1,FPVersion=10,~MaxFingerCount=60,FPCount=0,FaceFunOn=1,FaceVersion=12,~MaxFaceCount=3000,FaceCount=0,FvFunOn=0,FvVersion=,~MaxFvCount=,FvCount=0,PvFunOn=1,PvVersion=12,~MaxPvCount=3000,PvCount=0,Language=73,IPAddress=192.168.35.9,~Platform=ZMM720_TFT,~OEMVendor=Solution,FWVersion=ZMM720-NF-Ver1.2.7,PushVersion=Ver 2.0.33S-20201204,RegDeviceType=,VisilightFun=0,MultiBioDataSupport=0:1:1:0:0:0:0:0:1:0,MultiBioPhotoSupport=0:0:0:0:0:0:0:0:0:0,IRTempDetectionFunOn=,MaskDetectionFunOn=,UserPicURLFunOn=,VisualIntercomFunOn=,VideoTID=,QRCodeDecryptFunList=,VideoProtocol=,SubcontractingUpgradeFunOn=1', '', '', 'CKO9232060131', '2023-09-02 09:27:42'),
(2481, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131&INFO=ZMM720-NF-Ver1.2.7,2,0,7,192.168.35.9,10,12,12,0,111,2,0,0', '', '', '', 'CKO9232060131', '2023-09-02 09:27:43'),
(2482, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 09:27:43'),
(2483, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 09:27:46'),
(2484, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 09:27:54'),
(2485, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'USER PIN=1	Name=tes	Pri=0	Passwd=	Card=9665657	Grp=1	TZ=0000000100000000	Verify=-1	ViceCard=	StartDatetime=0	EndDatetime=0\nUSER PIN=2	Name=tes 2	Pri=0	Passwd=	Card=9674629	Grp=1	TZ=0000000100000000	Verify=-1	ViceCard=	StartDatetime=0	EndDatetime=0\n', '', '', 'CKO9232060131', '2023-09-02 09:27:57'),
(2486, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=ATTLOG&Stamp=9999', '1	2023-08-31 20:23:48	0	4	0	0	0	0	0	0	\n1	2023-08-31 20:26:00	0	4	0	0	0	0	0	0	\n1	2023-08-31 20:28:38	0	4	0	0	0	0	0	0	\n1	2023-08-31 20:35:59	0	4	0	0	0	0	0	0	\n2	2023-08-31 20:36:01	0	4	0	0	0	0	0	0	\n1	2023-08-31 20:37:04	0	4	0	0	0	0	0	0	\n2	2023-08-31 20:37:07	0	4	0	0	0	0	0	0	\n', '', '', 'CKO9232060131', '2023-09-02 09:27:58'),
(2487, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 0	0	2023-08-31 20:22:42	0	0	0	0\nOPLOG 3	0	2023-08-31 20:22:43	55	0	0	0\nOPLOG 4	0	2023-08-31 20:22:46	0	0	0	0\nOPLOG 70	0	2023-08-31 20:23:01	1	0	0	0\nOPLOG 8	0	2023-08-31 20:23:40	1	0	0	0\nOPLOG 30	0	2023-08-31 20:23:40	1	0	0	0\nOPLOG 4	0	2023-08-31 20:35:20	0	0	0	0\nOPLOG 70	0	2023-08-31 20:35:33	2	0	0	0\nOPLOG 8	0	2023-08-31 20:35:48	2	0	0	0\nOPLOG 30	0	2023-08-31 20:35:48	2	0	0	0\nOPLOG 4	0	2023-08-31 20:38:17	0	0	0	0\nOPLOG 3	0	2023-08-31 20:40:27	55	0	0	0\nOPLOG 3	0	2023-08-31 20:40:27	55	0	0	0\nOPLOG 0	0	2023-09-02 09:26:55	0	0	0	0\nOPLOG 3	0	2023-09-02 09:26:56	55	0	0	0\nOPLOG 4	0	2023-09-02 09:26:59	0	0	0	0\n', '', '', 'CKO9232060131', '2023-09-02 09:27:58'),
(2488, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 09:28:04'),
(2489, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 09:28:17'),
(2490, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 09:28:33'),
(2491, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-09-02 09:28:34	0	0	0	0\n', '', '', 'CKO9232060131', '2023-09-02 09:28:35'),
(2492, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 09:28:52'),
(2493, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'USER PIN=1	Name=tes	Pri=0	Passwd=	Card=9665657	Grp=1	TZ=0000000100000000	Verify=-1	ViceCard=	StartDatetime=0	EndDatetime=0\n', '', '', 'CKO9232060131', '2023-09-02 09:29:03'),
(2494, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 36	0	2023-09-02 09:29:00	1	0	0	0\n', '', '', 'CKO9232060131', '2023-09-02 09:29:04'),
(2495, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=BIODATA&OpStamp=9999', 'BIODATA Pin=1	No=0	Index=0	Valid=1	Duress=0	Type=8	MajorVer=12	MinorVer=0	Format=0	Tmp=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\nBIODATA Pin=1	No=0	Index=1	Valid=1	Duress=0	Type=8	MajorVer=12	MinorVer=0	Format=0	Tmp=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\nBIODATA Pin=1	No=0	Index=2	Valid=1	Duress=0	Type=8	MajorVer=12	MinorVer=0	Format=0	Tmp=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\nBIODATA Pin=1	No=0	Index=3	Valid=1	Duress=0	Type=8	MajorVer=12	MinorVer=0	Format=0	Tmp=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\nBIODATA Pin=1	No=0	Index=4	Valid=1	Duress=0	Type=8	MajorVer=12	MinorVer=0	Format=0	Tmp=apUBEFwDzukIAAwAAdjBBTOrWbWv7m2uqnqpKyc1paJDNaBgbpGNl5J6QWR2ZrqqEAGRsm+RjoJ4B5mD+nFiu3B687yw7V5GmyWfRpTjlT8cgD5koZGzXJT1FnSHG4EjgH+DYVukQJNfNaa5i7uo2bCvqdWMU67NSzhwyEcZfMPDu51FnMXHv/kFwr03Rhc9cMKBPy/elS8M0zur5xn9oyPT3VA37l1mE2rp+zdvpWTzLU1mB3DW/wN3xvgnemX0o320+B/BkYr7pZok7wkKcMPNnkzPkbOUK/WV1xyJI8sLXVn/T8ES5Nv99fgX2envCw0Zz4QxH9Mx1VfBZ+Htx1Ptd9s+eqWce1a5wVWJNc4tjSDLc4MqtERVXlsYSlpKxJ3eL2GBch1nlWWfdih173Ktci8Pn08PS5GFwGe5FQt6Pn4/DkCDQ/tjS1+XaXMakM3hf4SzqhFQF0cV7rtRG4Ndh168o51XZIRdACigVXTMjT0ss3Ovi6y/q0l8yDzXupw6gOfHZLzDo9S51AvWNILXCrCet1Ksm9vRKDSfH6fhHdkl5OE70ePhoReX560TEmuBF88x9QvXddVyz/ydeyP6sW9fhk2DO8WhnjY5CnczCT4LjxQeF0uSERMH/bmSAh0aDt/DIljaogZkV6CL9FPJre7P0g3S685SzsTWCvzD1P/gP6eBh4u6OaS3fkW5gbJXka+4obA3kxezvh2ZlrJaldmt3J3sm4UKgxnqEoxAQ25v/G3yc7h19mfgmEhgdLV9Z79hgwe7dYaHt3Hq13N6fx2vUdyjq3WGN+dJ+xtjbV6PX1ITMrslmVeUV5Jow32/L0dScjNrVO40qLvFS76hQUCG/D09JOdZQAspVvTUxvM70Pncy9Dxmrje2UWkGzlCoHji/x7k5ebL7NhqlIvpTRCfMRiMLzT5C8ir6SnbLZkPZwUF+2qFSc/zyI33PBwxvizRbZMuExmXRppVk+fcuYQcaCp/GGU+ZRQuBmtTIgmyy/TRuopG9sgExjrAgDI+wL++4by/oqXct7ZjrbOyKnysrtOsq6qXqKG+mZujoinfn54t45ua9aefhgurnYp/r6gOc26oanezl0ZH+ZOSUplwRvpieJxWh3b0iotyso6WTorwixCDgYk=\n', '', '', 'CKO9232060131', '2023-09-02 09:29:05'),
(2496, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=ATTLOG&Stamp=9999', '1	2023-09-02 09:29:07	0	25	0	0	0	0	0	0	\n', '', '', 'CKO9232060131', '2023-09-02 09:29:09'),
(2497, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131&INFO=ZMM720-NF-Ver1.2.7,2,0,8,192.168.35.9,10,12,12,0,111,2,0,0', '', '', '', 'CKO9232060131', '2023-09-02 09:29:18'),
(2498, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 09:29:42'),
(2499, 'http://prayogiacademy.com/adms/index.php/iclock/devicecmd?SN=CKO9232060131', 'ID=21&Return=0&CMD=DATA\nID=22&Return=0&CMD=DATA\nID=23&Return=0&CMD=DATA\n', '0', 'DATA', 'CKO9232060131', '2023-09-02 09:29:42'),
(2500, 'http://prayogiacademy.com/adms/index.php/iclock/devicecmd?SN=CKO9232060131', 'ID=21&Return=0&CMD=DATA\nID=22&Return=0&CMD=DATA\nID=23&Return=0&CMD=DATA\n', '0', 'DATA', 'CKO9232060131', '2023-09-02 09:29:42'),
(2501, 'http://prayogiacademy.com/adms/index.php/iclock/devicecmd?SN=CKO9232060131', 'ID=21&Return=0&CMD=DATA\nID=22&Return=0&CMD=DATA\nID=23&Return=0&CMD=DATA\n', '0', 'DATA', 'CKO9232060131', '2023-09-02 09:29:42'),
(2502, 'http://prayogiacademy.com/adms/index.php/iclock/devicecmd?SN=CKO9232060131', 'ID=21&Return=0&CMD=DATA\nID=22&Return=0&CMD=DATA\nID=23&Return=0&CMD=DATA\n', '', '', 'CKO9232060131', '2023-09-02 09:29:42'),
(2503, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131&INFO=ZMM720-NF-Ver1.2.7,5,0,8,192.168.35.9,10,12,12,0,111,2,0,0', '', '', '', 'CKO9232060131', '2023-09-02 09:29:43'),
(2504, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 09:29:46'),
(2505, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-09-02 09:29:46	0	0	0	0\n', '', '', 'CKO9232060131', '2023-09-02 09:29:46'),
(2506, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 09:29:52'),
(2507, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 09:30:03'),
(2508, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 09:30:15'),
(2509, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 09:30:30'),
(2510, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 09:30:48'),
(2511, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 09:31:11'),
(2512, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 09:31:35'),
(2513, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=ATTLOG&Stamp=9999', '1	2023-09-02 09:31:48	0	25	0	0	0	0	0	0	\n', '', '', 'CKO9232060131', '2023-09-02 09:31:48'),
(2514, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-09-02 09:31:55	0	0	0	0\n', '', '', 'CKO9232060131', '2023-09-02 09:31:56'),
(2515, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131&INFO=ZMM720-NF-Ver1.2.7,5,0,9,192.168.35.9,10,12,12,0,111,2,0,0', '', '', '', 'CKO9232060131', '2023-09-02 09:32:04'),
(2516, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'USER PIN=333	Name=Elok	Pri=0	Passwd=	Card=9675197	Grp=1	TZ=0000000100000000	Verify=-1	ViceCard=	StartDatetime=0	EndDatetime=0\n', '', '', 'CKO9232060131', '2023-09-02 09:32:20'),
(2517, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 36	0	2023-09-02 09:32:19	333	0	0	0\n', '', '', 'CKO9232060131', '2023-09-02 09:32:21'),
(2518, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131&INFO=ZMM720-NF-Ver1.2.7,5,0,9,192.168.35.9,10,12,12,0,111,3,0,0', '', '', '', 'CKO9232060131', '2023-09-02 09:32:34'),
(2519, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=ATTLOG&Stamp=9999', '333	2023-09-02 09:32:45	0	4	0	0	0	0	0	0	\n', '', '', 'CKO9232060131', '2023-09-02 09:32:46'),
(2520, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131&INFO=ZMM720-NF-Ver1.2.7,5,0,10,192.168.35.9,10,12,12,0,111,3,0,0', '', '', '', 'CKO9232060131', '2023-09-02 09:33:09'),
(2521, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 09:33:46'),
(2522, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-09-02 09:34:04	0	0	0	0\n', '', '', 'CKO9232060131', '2023-09-02 09:34:05'),
(2523, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 09:34:26'),
(2524, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 09:35:10'),
(2525, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'USER PIN=666	Name=Andi	Pri=0	Passwd=	Card=	Grp=1	TZ=0000000100000000	Verify=-1	ViceCard=	StartDatetime=0	EndDatetime=0\n', '', '', 'CKO9232060131', '2023-09-02 09:35:32'),
(2526, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 36	0	2023-09-02 09:35:31	666	0	0	0\nOPLOG 6	0	2023-09-02 09:35:31	666	0	0	0\n', '', '', 'CKO9232060131', '2023-09-02 09:35:33'),
(2527, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'FP PIN=666	FID=6	Size=880	Valid=1	TMP=S9FTUzIxAAACkpUECAUHCc7QAADqkukAAAAAgr8Xe5I0AJIPigD4ABKdYQBSAIcP+ABfknsOcQBhANYPIZJlAPgOMACoAAOdYABzAIMPUwB3khsPkwB9AFYPKpKMAHUOHABVAPecTACRAHwPSQCYkiEPLQCdADkPM5KpAGgPYQBpAISdogC3AKAP5QDDklMPRgDBAJ8PS5LNABUPIgAdAEKcSwDcABwOxIVMnDeDBYHK/xqIG+Q7BG4NYXm4h/hnDI7NkoL7ZPh/EceGGQhdiQ+M3+C//FYJtIp3/vyZvXo6dIqDRYND6kAPgIOl+WuMLGt3gd75KoxDgSyYtZc5iCEJDW/PZXMYog1iLZNyhBOWD2sfbRbP7DBoXUdhQ8r05b+rakeS/fJGJvMuI5ogx+redMzgICGTAF0PywsAijALbcHB/MJUwMkARqUHPsL9wGAFDQKkPgAzwkZHBAMCOkgT/wUAJoMAPJcBJlD9/mDPAGbBDcEvRMAIxW1dFMHB/sKUCsV1Ypv8wT7AagnFJ2dvwyj+RAwAsWURqlpdwRAANK/9/Ww/wD3/XcHGAC7/fMIHAJp22cDC9hIADX7w/zhRwmw+/kJiDwDpjP/SQP7AaGUGxUmQEcPDhhQAB0nnKNA0QErAwsDLADMI9jP/K//ABVoMkgiV4v3+K4P//voIAI+cHP86wf1Swv8EACmetcPAnwExoPcuNYH/wZcBLaZ0xJXBADc19isFAC2srsPAUgcAXa2DwAbEw5UBZa4TNVXBAEBTY8XDAwAbAVfAlgFNzA8qDMUk0V4d/v7+/f+PCwIa4qBnw8LCA8bDlgFj5KDCzc0APnHC/Pr4/f4FUkCSE0MBAQEAiwDctAEAEkVSAA==\n', '', '', 'CKO9232060131', '2023-09-02 09:35:35'),
(2528, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'USERPIC PIN=999	FileName=999.jpg	Size=11700	Content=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\n', '', '', 'CKO9232060131', '2023-09-02 09:35:50'),
(2529, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 69	0	2023-09-02 09:35:48	999	0	0	0\n', '', '', 'CKO9232060131', '2023-09-02 09:35:51'),
(2530, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'USER PIN=999	Name=Cinta	Pri=0	Passwd=	Card=	Grp=1	TZ=0000000100000000	Verify=-1	ViceCard=	StartDatetime=0	EndDatetime=0\n', '', '', 'CKO9232060131', '2023-09-02 09:35:53'),
(2531, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 36	0	2023-09-02 09:35:50	999	0	0	0\n', '', '', 'CKO9232060131', '2023-09-02 09:35:54');
INSERT INTO `tweb_log_command_adms` (`id`, `url`, `isi_command`, `return`, `cmd`, `serial_number`, `tanggal_akses`) VALUES
(2532, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=BIODATA&OpStamp=9999', 'BIODATA Pin=999	No=0	Index=0	Valid=1	Duress=0	Type=2	MajorVer=12	MinorVer=0	Format=0	Tmp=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\nBIODATA Pin=999	No=0	Index=1	Valid=1	Duress=0	Type=2	MajorVer=12	MinorVer=0	Format=0	Tmp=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\nBIODATA Pin=999	No=0	Index=2	Valid=1	Duress=0	Type=2	MajorVer=12	MinorVer=0	Format=0	Tmp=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\nBIODATA Pin=999	No=0	Index=3	Valid=1	Duress=0	Type=2	MajorVer=12	MinorVer=0	Format=0	Tmp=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\nBIODATA Pin=999	No=0	Index=4	Valid=1	Duress=0	Type=2	MajorVer=12	MinorVer=0	Format=0	Tmp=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\nBIODATA Pin=999	No=0	Index=5	Valid=1	Duress=0	Type=2	MajorVer=12	MinorVer=0	Format=0	Tmp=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\nBIODATA Pin=999	No=0	Index=6	Valid=1	Duress=0	Type=2	MajorVer=12	MinorVer=0	Format=0	Tmp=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\nBIODATA Pin=999	No=0	Index=7	Valid=1	Duress=0	Type=2	MajorVer=12	MinorVer=0	Format=0	Tmp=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\nBIODATA Pin=999	No=0	Index=8	Valid=1	Duress=0	Type=2	MajorVer=12	MinorVer=0	Format=0	Tmp=apUBEOAHlOMCAAwAAaGpCVZYSrXcVfaxVEELvS0qsdE56W4h7GWEzjc04mubmhjGIizbgduScN9uIAUE9Apj0IIB/2wp0wt0BAGa9GOLf/jtGRphFJV0wWHm15t7IhiN07z7vAhFpAe38NXUFNoDAsdOzVwd419erugK5BWvT+DCSUrTJNUkkHY2h8su1UzfcFmLzVrFoGWHmYqkfKrAfYmSerQDs/+FmL9HvET9R7kCXY/hA+sBqF5Qo+m67RyorYgStYwdBIdlCRim6lCC7QB8EgqyDW8RmOS1RJAVjonGiFUzW1LRWC6AuNxxq9xQb3iwwSQ5ND9pYDizc98jN7PsyrS9o0+3vhSqDeELx+32KP0l/VX/2BqgN1lc1bEgNhZ7a2rNEZg+NnPT488x5yL9gt50d2aGJwbcFnMPYN/X/C/QHQMeKdr+55ssAQ5uwsaLGzl8NjrOhINsNc8SH7Yt1S8Et/tF9wGoIyCvt0mtUjrBPLXmVcHO97sctbztst5LS2LNdnme0bM0TtXHJsZJxHpyzd7XWK7MctrVViBP92qQZPwRGAX1memetAgCh1zvffL9VFqnmIpWWqRYVoDoH7qEFYqPoH4Tok4Nrob5D+tkQmrhaPcRaExqQvjiz9gtqyKtxI5XIFrGjlqDN8I3ayHSI1e/miWDJLMtKJbmHrC8OVOxOMhZuKQcErmyrw5c21rdtK4HUaikCrRW/5ZswjTaEjmImhTFHMEbM8LygI0smWP+/nCLJfucdZ4i8i+aDwwd8Z56xgLrlJ+OB2IcfcEZg2DozsB47HHPccKi0EX1DSevJ7pbJbtFo17Q5ze6Oz3FGDrq/rozWrEet0J4vb6bVSnfzmk5vNWfxsdQWXKFXNsmqI87dtmhIDiot0MLc+yVSE+/vkJjYEu4kv1z+nuLF+rupfvjFOz75na9r69kiAn0+Pfmp1178Oj4b/j/gRjlsOBHlOO96rBBYH+sjMRzxn+addnFzbHLNoLNzs1E3WrGyJVOx2zLIMxArbNP00vFoLo3xbq88eM5oiYm27C5+AD+6i4lvLE+VibGFh2UnRIZmIceFQzEcp1ikCf7czv1lIoP8YqMDpCdd4KRa/SGLGH6PoV53AL+ItY2zjCLZzp5ijjuFcvq6uHCDS3VvCwl9rdKpKoi362mJzC5EuQyPRZAFqBc7LDNWcBJ2CDbuXOhzym+Zptsujmwf10/23vX3n8nlHImk9XOPQ35BJTt7fZhYLoN7WScGOFQ4RD7B6oQih/hXOIagliCX6muGwtXrr9VVqr5ceJYjRgJBPG8YgSfEAkKuf+RnpKgMz9EwqiEWt+Xd13KUMhQT0a/JTtFkI9nMdvNNM9hghfIwsPkE1+mQOAMw6NbxuBIoi2ku0O3KOWvpSy+QbggjZdv42sUgJoXZOqdHcAzGZ1pK96GmCZ12GkFFNMOZvEI0/V0LdN3eHffN+1lk3zSmYMaE/kFYGrvljpkEs0XeU/y/dFGqw+rAPtX/F6wB7/5A8/hOOTByM8f56vfT+EfNm6S3EpH3yUuhNrS3EvOLkgmjT7GOoR7UDtTrH6ioXLoY+vxTJeZihpPt/0Bm7EWB15rfxl37h4P9FMGow9Y5oDhX/GJcnG+56SS7eV6eaK5RlIR+WNB+muFTb37SwPin96/zMsnLo5XJIrczn7cctdhZX6WYrDOxyciatpKadY3Fts0ozIwChr7NdeqG9jyzt/apPpH3r4n1Kmsul9GsuxpM5ziZfYKaOF6xoo6KH8nAm0EliMEemqLJfeaK/zWngeadAqXCG73hPh0CtSciWnO4XyYhRCXEIEXdCXqaRLD091BBPNRCh7/9ydD+y4GtrOqTNultE7Pt8hEHq9ZSE/RT5IySEsloUsznLu8PskipoFLxqepfy6OxdaKL4E/Bpb/S/bnvwAOabcGZGXoTRnnhRoGCoG4UOuMpgoCiaDiVhBeovJZGv9ehBOirRe29gef4r2XDvf+meN8tPQcBi6JMKvE0lB6IEs4eIPaeXLJRiRl2cMpLscnqk3RnyeGDVm99a3HXu8fFLgdQcXuVtggJA6joqEKtS9UAruqCUYfFj0Ug4J57jVlOp3K73aWfXHgnNr3bt8lL4gE1dUhKYKZANopKJ8a3vZl1GNq137n7uVkZ8LFOoqUijM+z4jiKLkqTAo1qA8FoVjUCtrRPc+/ouoU5+8RNaA66RG9DlCX0bVxPboxKniW0s1hmmLGUMEtpLvFtV5WUSkkXoRXX+bz8kVGvJmQ7vu4Rpv1GbAGh4Ueov0ESg8O5BLur6wNd/cfqxpXUOVfq1PkqrB56QK5T+6c5Luaiv4SaGux4WCG1lU8csZ0VV/PfKIy33g9b5MqmilHILFlmyLZkaBIaFK4Nbyt7DEYxqZSGaWyMRCvvgUBu7oBBge6R+2x/UhPfcP6lM2HduUx6wqJ5MUZPdKDLyKDggkgmtsnKYuKIeL3Ldv0c+qebtcgk3mEDd0iiXI7dB1nyT6Bm3vkGo3pyABXv9ooBfDQB0u3u1vavgfPN+sdRso7H+oWqlQwPU1SSLBavLs3mS7FySq0YpK8Ob0zy6R5TchVgdt6rD90U3G975BrBggbSkCWvKZiRJ1CF4zthItd9F5weQkMWhri5qIYq46ChR6+f3TlfIGNHuJH6OVka5e2+gC0+G1F+7hG\nBIODATA Pin=999	No=0	Index=9	Valid=1	Duress=0	Type=2	MajorVer=12	MinorVer=0	Format=0	Tmp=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\nBIODATA Pin=999	No=0	Index=10	Valid=1	Duress=0	Type=2	MajorVer=12	MinorVer=0	Format=0	Tmp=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\nBIODATA Pin=999	No=0	Index=11	Valid=1	Duress=0	Type=2	MajorVer=12	MinorVer=0	Format=0	Tmp=apUBEOAHg1wCAAwAAQvODC+upSRZRSWoJwb6qUHd6PI52QXBfCPmznEed+t0b8yGaQdvldkD75He9WIMkW/XeSAscNT5ky/QJXh91DzSI/l9OZSbmmd7YTUUGgIs6ncwydBEqhzSS0FFpCL527tXKfEITR00rV9BNVAX/BpAE8ktbC9OaTdrkbUkirosmidCzYBA34eiqYE6cI1Tiot3QZdM8kry95VPtwB4BPzz8QygXIUcfKdLiEoU6PscqpFGDgiCCxzoC+R/fu0NfuB34GcM8BtCZUTgTqBcogQLiOk+gXTArHqEK6AmKiuFeki21yiwO1ucOp5Pbt1sTtA3TUjBpFUSxe8xt76sw1Hl5xkt/FC63Tq3W8AU2Pv1Dbz27TDs4xboMd+XZYg8PmR+HdkolGV6hSkB1YicYwEL1wn9xoArDYcmBdHeiGuFnWknmeOdMZY1Nsg66gSWyt8WDw7zD9q2UwtRx7tH9gBbQVjHp9+jU0NBSM+0yjZbylkWzNFgvqJlSteI28pimj+jR8bHgCDWV8+VUMmMPVB/IyiXHv1BSRMZEPeYcwwBmo1P+aMDjIOGWOoJ72NVi4pTZ3cNiuNSneuvf1R97AytV+1GSECxnPdreBhLmLm1ex6vrTPUbMaoq5FfXjyFW6BfgkcuutBiTEHab8BF3C61TJJSoRDjzDLuKsALSsvEX6EWvd3wXVkn+b4qvweooUNXrhfskpQJZZSIP4CcjRUSmYBinJTb/CLQKPgYevP19dYojwECg2vz35FliQJ83w8HB9mZ8jGMkzY6wQFsNoHLfHL3DEQOLLUg96hapMKhLQb5PBO6QxKsG68e5BrMvq3Xr2KQLU9ExW+QLp61xk5tOTA3joXKIyKhNneEiCarMog9TfhQHGT16rdgYUzyu+9m/wOOtGPm8xeoHqCodO5PCUL3XhSu8/JB7oVbXPTzohztuUfl7PINZFroH0roGk0Iho48VMykN9TYZ9t1hiyFWdBN1yu7a9IglzFLI8vD2yaduVe7NDP4Ge4aHze0GiBevObnLbTUCASg969HvVzNCRnJw3/rMiNmZeHrc8twm5E4DXfCBP2Xeu5ujgWd0fP2BnZ23y9pKA91JomTbO1k8f09w88bhHUPwZEZg9KAPzeJ+Ski1EuzyydOsf1cTqv3IzIppPEbtc9aOrEyFxU/506GcT0ujUVesNQrl6rBz27ZyFFSIatzgF5IxFKJrzpWIhZsnWtm5W6UQJS7QuxdmedQ7G2cgwKhCBekqQqDW6gY7V509AatkHF1lLekDu6iWePs/76W9/FIsBTjZJz/+WKNPMIq08Ngj8VUXdbTizzP3WBNxLYlRMa2uUPUMqU4nzfsNTw7srE4yLoVtuyrOTCv/k/bsvdUxyXwByazu1jfmRZ7FOZ17ueKNhWGwRsRmJYojQSbgwkA94kl6/zfDSApd58LhgUGhwEr0/aTf/H4b5eK5Dlqi2Vv5vXodWJjeQb+//FNXNvRDrn3uwwNXdgdo++/uxVE4RE740IhWzCvqcFStCZIzkdolpdjbGBHzXCBjTwzfIuFfknHqnF0qSAPQbu8i00UkKersxRlimzv+PHiEHpVH/4IhnKN8V0XoqxSr1Udp67+T4njCRWrBo9ibhuTTbVh+GpGF7lD+0jipn5b1IzM2dHOIJN9pc+OyTwo22XHc5a4abGTLb612J83Pq9TC+Uw6hoUR1szqlimVggvpKOiAfle0UPrs7pOuJdscpWDIpSYZXDKHez9iBiPDt9z/PX29QtkC2PRiwnfjtj9/NL3a4+aetVsENuH/2acInwch+XglokW2hSdbMhXXs2jRaUkr6ghs7tDH9hYz8bvxKvHoBFV6Kdcpeuh/TDfa6RM1z+RLnQnnWTfPZh+eJ/DO1U0wXVRwsmRVdxPjbOwdQK8bgVxlEJSTrKR7RCMH7p2/W7hGkSFqfFNCaCGqVtRWaP0eAdAWlkVDwwHSUIAkfmdHpWqZOlsYfSXuYJ8xXQtZo/FjjmIK6Q/o41GLboz1MdJmGpmN7Oxn0lAwhhftMLoFCC6RLs0TL0xsLbopQzGs1+kDiDyDNBfVv8WPu97zGeXiDo0B+PBz5mAcmgrBCdndGf+aQPbYyt+1w0B1fSNl3kq/94i3ASNDmxn7n+TlIdwce6El5PjE2wxtvjbVKK90QiwS7dUsbSmJ6ATOkG9vbYXIL8a/bQ1AugyXS3DNJo0eL+gwsOTxSwgj4ahJFKscN7IZ0ckcY541lCWTw6lZWRvSPZDlvwbSJBdeZuhgqoUCBUA92ujdRwWf15w9OtSqeqqH5N0+xt95uYHu76aBeDo/kbz5EWPuEKoOdBcVnPE2td2LKMzpczWTzlAxFO9PtZuNEiEMZWz3RK8NazNpzvlWjDIPKyrE6kCSfpbI7dPsComFdNeX04QwBx/EiVn35Af5Jw0zBtjzwcsgCyC04uQ8ACcJPDfI9/X8ySbd8N2aP4Hh4OKDS7COHybypaVFp+aIG3kk50eF6ABVNz50wnquA8I/KQlXtDHVh6rw8IQQOcW16uiLxhZfa6bQ9JFkZrIS1o20y/W1odTWnqNs84ujndzNFzdLqCfDk+0k2gEEJdEB/vxHQgYj1wDVfZXqe4XAEUcgxvnZnf+/fT74x7+//b35KwCXvC9Zv9EY5jk6HUL94kRvfzi\nBIODATA Pin=999	No=0	Index=12	Valid=1	Duress=0	Type=2	MajorVer=12	MinorVer=0	Format=0	Tmp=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\nBIODATA Pin=999	No=0	Index=13	Valid=1	Duress=0	Type=2	MajorVer=12	MinorVer=0	Format=0	Tmp=apUBEOAHJgICAAwAAXhXDtjZpO4zRdS6sdDauq4C1i6NHMSFyWzkfp4+YorEPWznlmxqfwNocIfWYYmEKgAI0AmRZC6W2ATeCAEKyy7QDN3f0TLEjDfPG5gZavyBP4fs1t7EA70nPlBf1iQJtQ/ZAh3mOrHLQuFeFesXTcNS6Fxtly81QnWZT9pBQnK7K9e8yDZ/fsTXfoAvpncy3FUpcuaxCwqzEoAOZfuXGLMC7A5dhg8EEuXuFxvwixS67eOZgqh9/KQbd1FK4FejjoV5sB6xC5sS5JAemP8T+YGzlu7fVtvUK6UmrsoxU8RTgDLeViFPzGZKQcAuuSOTvDRsmVzDW8vK7crlUS5Cu+HgMzmtV6uk4lNGX/C/Q6ITX05PhxcbzplzNJgf5ZqGzDI4jI+MfTqbaGAFcHHyCpPU4ymJiSrxKuz3Kijfk3nrhY7mMIcL5RQskGZ3lWPEbjDMeFfcXf5S2LDQoCEK8i6kLr24sRrjNhXkWh4UzVLDWj7Gbmy1PNzNTtcqpEJLTDK5cjes39OjKqE4P6YnLIM0iDIPtg8U5ExmtGphR2P6TQywBwxfXuQTEKpaVBcWXBoJQu+Ii4rzqnTu/3R19HPsCKbvZk/kFJ3ruRAJBHRD+rP4V43VXFnSUXig3n2SjMpZUE/WLzvSvTY+MJlnxtPeOM4/Nlu0xlwPpa5UNRbjOjG4JwilJLknKaBHqQXD1N+sEHmWPWuG7ebn4It3YpOaGZgPd2sEnYoBxY8OhQybggGZKNf/lQhlcXD/l9cDBA18+Ofuzdx3OzSVkCnHEmMwOB2pobrQQhhBL7DeB9ZKRFGiEOfDQ7vWVkBPJsXEThBISLc+vZwrKDCwyMG6Vo7FTM/Y0Vqi0ode2MpUp3tww3eg7kGVHAb4S2ebBry2mlCZQoKO/mviXKAKrqTnUqMf6BKmVh/gjIeeYBp0CgsFja54Hgi8n+dq8JpKRO0W/uBotlZ8faqihTCOenR3VnPPPIYmaC/Aw2IkQN81Ipm0L0lgt0zapaQTMMrIUOpF7l9cPqcu/1vc1VDXKtQlBrO/SLB/GH+SbBduFRfBPM3FGzEdBx7QfJ0nLyEu0PZr1XvOKXL+7YsshQSXACHXkiEd+HnvkYti6XKOZYbvJz08y4fZUa4L5SylH/HaVEX9Ja9O+RZc76FdvVShNFDnqVEw+D+XwdJVPaJOJ9ibmGk1urHNwMfAfdTVToEqxIiJw1V3KJdMtLG9TQSQ9wC4/bUCCG/gsODzHfNuuFqghawB8RfvphlxXFUcDreuAQqDjHpxoWKcApq6Y0lQamZF8lOdBmCmfD/KNqNWWGoxOH16z5wyvrlkJcbacJ7PRmyznspolrIcFC7qp16gOhBc8gHNxuLWSE+6C1feGghL+ChEK6kC9nfg49Qy5H6fNupjyjpoP4IsAAz0dWaBnmB88/F9/tMGmI9zm40knmr/l2iUFCjSPJOKMYTqGOZ3jxrdI+LB7Ue8QNEkpVRRTzDVoyEtDAL/WOLB5rNWu1ohpVyuIEjiYr5fhNIswJ4+lmOcu7rYnDbIMIFUVSQgN2CF29NVPHOvaLKUHUn+Cp+eRbsDArwGhqafQYv15BparkMMr49IEqgZ8XQUt/Dwd1QMgxOl6KNJGWBkQhNGtU8U6ERDlQy9cozUVHvSOcE6ZKi7NdsjzTZolLONQ5vYym5Ns7w91zbiXTVO6be5OL+ktTQ7Q7xS0PiiJAOo+U6vJPJNRC/T9sw4i2F0M4+ahzYY4+RvzuLY7MTe1vxkKov18vM69P5mJvx99IbMDt4AgSLd2vph0D3Mc4GGh3vgdYR8g4IbPhcJuALc8ky/Lk6pIhmspb4GvqPF8TjlrsQFJxfNw+pByG0+b9WUVSGwZWQnTdFNbnk9WDskqzOLqjd0LSyrO4cgnxwVFGyD/hQfFgWcG5qzmBeOH4XyfQWAVQR3e/FdHEJ/ifP0cvJxeLV+dXz6ohiH72ZtROt6Bh76ZuVs/mph4NdWXXWoJXdo2n6nO3Gt2JJvucPElkIgbtpky2Rbr2liBlGwHhsXRl5OWejyEzsxMl4D1LJNQ08qByu1tNRdXt+T989qhdlo5xqENTkDjpEAcpFqBAmTmyr0d9oMAQuTJu3zZXHd0y/6ldtohQyPBgdjDjybPC2ZF887w8YRfc2RIOMi+tkHFvoE/wr030IA8l+jFOzmwhvuV6FYo7qvFzc53G7T0ifAx8HJyjLeItxH2MPQ06OCZJpwj8WpzFF4og++f7W2GEmaB75H/eCfQ3aN+Vth/EWhf5lxXHtsGmaAX+YEC/NTrxr/fvx8oR/ucv9mvUH9jblotWuXmRHs8YJfrYvFVcZ/MYipc4ZegKcnuLNjXpJqvidKb6pMkW5BwLcX7zHtVcYoQFvHywH9ubAnX/uku1fmsP4AKPYvC/K4wjEUDmblh+/KO8w2G5oRgtYjfcMLgyuOnm+HjPHxZt8ikytlhPwgcCbaJSba33nwd+ft7oYn4Z4QixKCw2vpAke3K1LZU7heT/9XXCWrpgZSrx/hVEI5VOgUOrJav17AkrLMS0jHJNrQm9o8OzoowmnPrX4monh+N4Z6pH7PVnaTvk+w5gfrngrk4kv0bV6wUqyFFV2SBPp4qXedD6pYoucTfYzjU6j+BwmidI4fo6ZnTvVOY7MPn7oEDPsEvU/9\nBIODATA Pin=999	No=0	Index=14	Valid=1	Duress=0	Type=2	MajorVer=12	MinorVer=0	Format=0	Tmp=apUBEOwDl98CAAwAAcHtD/rECbnYFnLt7BT7GIs/2CaOf2PnlyPdivtnj4hwa5eSgXMMEi0n3Y6UC5Z65QuCAwzPnHJixhpiw+cYyj7PZTSO65MXT7MrCigXW1D3u13EX6tPQL8RvEND2q7ABV7oXVrKScA9bN/FJjMxkL+0tXUqz0ZfryyNejLXXiVRMI05Ws0zOa/zD5wL9/+UVWWZVgG7E5gJDoVeF6cboAsGrRYa73d3f+xVqqIXD/WAgBrprh23WRC4AG64uBu3ELkIRvVuo7B9xiS603LfylnPfNLDP87Agtdkmpln0WCavyqb3iCQae5BUE7UGl8Yp8HIQswdU7inrtRK0lUvoLouLEJR3S6wyJc9yvkSkDjI73LLnXKcMth3g5SDAmsojyYt89xv1yhv1gr0CIVvdWrffQZjhXwhGOPNOh3lYPp3H4IzZZJswqzzRNpD07++CP7o2fuvJv5f46QRq60fxRHvBRROwkG5LZO/Kkw1O7C3z9pDzM0+MIEnhT50d3nPUD/HUj47PYCNY/pqBmMEkJUflRQK40wdjQatDhLtUFVQVqOCcO1Q/ebzXx7yU69ap+tXcutb7Xi9swtK8wfwYeX/R0myDbit2Yx7Maw1KEWIIHo1hC2mLZLYn97SOGZOR9vXRtqQQYI/p68yAqQb7jrnFxlAT8cs4r4LQd1XJwHeEEpd9UPsSd2XPePEEniHhWTyhIOfMRgT+IWUK9cr9S+QBdRk/2aJGHbdKx2DdsAhy5ILJZMs0G9uzT454hjkMTCSenHrw41X/CJE0yf/CUoQ3QZTI77APELtWjm1JMhHH6JbFLEcwCdMa9620ze4ZGEj007fvJCDotvDcsnEX4p/pcYuIIiQ/gadXuIc+JCX5+KL7G1OmHBx6vEqdHRwdIZ7eH1wiHuIf3V0gnt4fYCIgI5ycIxwkGyabmmVnpNnYZJhc56OlFpcplRZoVq2qaCqrFtQq6q5sUa3S05NSrG9pkBARr++NMU8PMg6x881MjTONjc6MSfQ0iXc1tXWJt4i2iohL9ke4ubv4BPu4hEWGuYSEBkR//Hj9vcI9vb8/fIC9QH+AP3+Bv749AEBDQgPDBwP9PAR7+3kFQniEBzo5uAY5Bnn2toi3NsgJN0hKigqKNbX0D3IND80N88/NcfAO8U3Kzmzuk2xQkJGuky/vLyxT164rlKurrugT65VpVJbVFVUWp1immRlmZFrbmuVnIGRkGiFhXR1do5+iI96fI18g4V9g3h4gXt6fXyFiYqIe42Oj7aRkpPAlZaX6Zmam8idnp/uoaKjNKWmp5ypqqsfra6v0rGyswe1trc=\n', '', '', 'CKO9232060131', '2023-09-02 09:35:55'),
(2533, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131&INFO=ZMM720-NF-Ver1.2.7,5,1,10,192.168.35.9,10,12,12,1,111,3,1,0', '', '', '', 'CKO9232060131', '2023-09-02 09:35:56'),
(2534, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=ATTLOG&Stamp=9999', '666	2023-09-02 09:36:36	0	1	0	0	0	0	0	0	\n', '', '', 'CKO9232060131', '2023-09-02 09:36:37'),
(2535, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=ATTLOG&Stamp=9999', '333	2023-09-02 09:36:39	0	4	0	0	0	0	0	0	\n', '', '', 'CKO9232060131', '2023-09-02 09:36:40'),
(2536, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=ATTLOG&Stamp=9999', '999	2023-09-02 09:36:44	0	15	0	0	0	0	0	0	\n', '', '', 'CKO9232060131', '2023-09-02 09:36:44'),
(2537, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131&INFO=ZMM720-NF-Ver1.2.7,5,1,13,192.168.35.9,10,12,12,1,111,3,1,0', '', '', '', 'CKO9232060131', '2023-09-02 09:36:46'),
(2538, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-09-02 09:37:15	0	0	0	0\n', '', '', 'CKO9232060131', '2023-09-02 09:37:15'),
(2539, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 09:37:39'),
(2540, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 09:38:37'),
(2541, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-09-02 09:39:10	0	0	0	0\n', '', '', 'CKO9232060131', '2023-09-02 09:39:11'),
(2542, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 09:39:37'),
(2543, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=ATTLOG&Stamp=9999', '999	2023-09-02 09:40:16	0	15	0	0	0	0	0	0	\n', '', '', 'CKO9232060131', '2023-09-02 09:40:18'),
(2544, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131&INFO=ZMM720-NF-Ver1.2.7,5,1,14,192.168.35.9,10,12,12,1,111,3,1,0', '', '', '', 'CKO9232060131', '2023-09-02 09:40:40'),
(2545, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-09-02 09:40:51	0	0	0	0\n', '', '', 'CKO9232060131', '2023-09-02 09:40:52'),
(2546, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 09:41:43'),
(2547, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 09:42:46'),
(2548, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'USER PIN=999	Name=Cinta	Pri=0	Passwd=	Card=	Grp=1	TZ=0000000100000000	Verify=-1	ViceCard=	StartDatetime=0	EndDatetime=0\n', '', '', 'CKO9232060131', '2023-09-02 09:42:54'),
(2549, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 36	0	2023-09-02 09:42:52	999	0	0	0\n', '', '', 'CKO9232060131', '2023-09-02 09:42:55');
INSERT INTO `tweb_log_command_adms` (`id`, `url`, `isi_command`, `return`, `cmd`, `serial_number`, `tanggal_akses`) VALUES
(2550, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=BIODATA&OpStamp=9999', 'BIODATA Pin=999	No=0	Index=0	Valid=1	Duress=0	Type=8	MajorVer=12	MinorVer=0	Format=0	Tmp=apUBEOAHD6sIAAwAAcadAdDR0tPU1dbX2Nna29zd3t/g4eLj5OXm5+np6uvs7e7vPvFIxvsI/PASAvf49/Pp7RHc7OkH7QP7AQf48Rzz/+EcCRbo6xUG5/Ib/ccCww8K1srdyjHT3Nwg39Yp3s40DM0lJiQjxdrXMinUKjXTNtKjs5FlUWRCR71GXrWqVl9rRYqmW6uiVF1JXE6mqFyRp2Rqm5qam32ch3qzZXuVZG6mi3GAYJqPZZCFnnl7mHVsmH6VhHCLYGWOkWF4c32ReEFvkpNdknqkaJiNh1WaVYRWopVfXVBlo86mqVQU3+Eet68yfcTTYMVGhlIyXMpcye/6ymwkuSf5d2JWCAyzL/HuTWwUFKIWbKYh5Jdcol5Ehw2cr+Z65UiVDbQTYHprWIcRqut0PnYEygnCxzwbNhYgcfQHzObAyA958QiMWiJE7BAQM4Ui3xjmGh3rpPiG+m4rRd08wn7WZzcINx7KflzvKV0/VPLWQcfBNKfcUt4xPzdMgoQ6h3h2RXSVjLqO+K45bI3U6tbgplzkkl7CfeiYzr6a4PLn0BOgshTotuq8ApUNT7SZto1KxoUmtZq6lLbxcZdLkgZcd3IShwe6DnDvWtK2DPAKeveD/VyIeop0a7hMP4BCvlhysUSniWK/8EpR/LtR2ubgQku1s+yWXJj4FIodBHImUPQA9aEMMq4U7MLsM5RiEwDkwiC3HGpe6N75OHogWGZMk7V1HCgjKDbDjolzNBI2EMaZhQd8Gn5k/9h4x4x4hfp31nrMmPiY8u/KadQA8gJ488D0GjxiHkDboMgmBGqmaNbb1KsMAI5a7stsK1Qe1lgm7DZFH0r6+1zqfbGkG4aaVG52PY27jopsaql/tKO3YGZmhZa4I7vgW136noS5orl3XhHqiPqs5GupClf8nuLgT7lxufSE68LXi8KEjfKLOGuy/MiZ+oMgaqhwU7Ti1ohnAnh/vLo+sF5TzGcEiAbCdln0UWyCbkCOYazMN+J0eoRXj8wcqigy/iuqoSVwBwl214morWgr9OjPDTIwuzM048TAJzwFOiffxtgSADYGXvOh8tUd1J4m5nHtgUVkBW7/+4afzc6FNscCDmcgdpfk3gZkyy36w3TuDnCXdTLX5uTmHmX8Pv60Pv0sdOVO5vxUuRVFrf6n4hjPRQWl7qK6AsdQXf2M/OH+X30kheCC73BXVbSNpYrjak1ZDLSdtoYud8UCvLC+th8VuDy06Ja+Tw/1Q93wn+Z3M02Rxe6H/395BJsYj23UholOZuV0BfyWt2kE7W5Jfqxv9W31MgcOJGXVZVxEVkZQrYQMNH5vDEiHnN09dDsJEh+Q43T8cg8CBcFkevx6T/h9vTwFCA4j+M/1NAwhCiag9i0KHDASPq/hKQ0QED4a497dWGYyJizoydVX/Fr+8LfhvR3UIuVoPvEWD/Uq/aTf//OPZ+pDVP73tfdl0ss0Zm8Jjf328m7uJQGVRnjIs+HZAmyyAKmKo/NKdApmsoSxwV4tFnrkprHJVUXvqPyqyI99P4ijiJ5qCLGlhKiGoiZtbZSUmJaxa+ZlwN+KnDQQWF3/5NJk2LtwG6dNEmyQik+LMX2idVCOlY2LPTI5SH4vOXvlWkW4dHe1Ve3mbbYub80N37DlumdnEl0SuAGyW16iYCOGPnxLda7Pj4ItZX9Jvk+WiFVydWeGyFwKVmWkP/08IfInZvoj1TcMQAydJvPLWlJCUMQosct3+VLfQBMdvCPHjvXoFNelK+U2bTAGTY019Dq3QAcJxCfdNj+EmP89y2VOZzyX9pWFRABHku/v4lCapJgK6+Y6HJu+lKbD3Q4lLwq+jMf1bVsMBgzg7i3uwBXiFtTGV+XETfpP/Lqjyr/10o4AR4GsesXaDojXvWJrcN42kMclZGN+lj60n11d/3mogt6L2VE1eKSttxOBDh1Xrr6vaIUVHRUmJ80ePQVFyA5HKjd2sk0IHloCam26FBFmFHp2Z6OZneKycF+d8VKF1r0sZzFpSpzSmXRSD1lPhVKHdF5J/UdcLH5w3z894AFQJwLHKzL5AFsuTNOpbW4QEx59E6HlB3CxOmYDGZ0nYDlPPesRbBovt9ok4Ek1gnGH+ZL4wX0LeHJpmCB/LfuVlleQpvcl5J24bZi/by/qdmZ05AcFhec+bjhELZ38zA2+LMbsaOszFN4YjDIBcU/U5PLKR8dEPP7w39gfsTxDApslENuo1vNYkyVp36Bvq3w7YxmXaICavKHfsTxQJIIFG2Wp9li1iimbSShoQKOL4LPxEHYDhcT76G1Ir399XFZwpTancxVFbqnoPa2JjX5y5HIn5wWAdQ/kd6utoZVgRkJAAaG5uyRuVGoKyw+oMfZ6VtBHSWQD+vPW8F8gXH/AG+a5BugUctSj/6Ee8A4ipit3mUbonlqcI/AJfpAxUqE66QBWmBkTaFZvgs7NDg1mhmUwl9UGDHqaYjRv/2RnlmCI6uX7SfyqKgik24xqcifudSiX3uWbf/vdEa+YH6PHtEfmNckmS2/jSOqvwSALcnsUSKfI5ocw8xdB3kCc/myrVTHESK6SPLvWmd5oFZ+coWoERyCZ2tHE36xfEdp74N7lDhddEtX+Vv6mH38eBfiO65wfhxyF/xj4mmlz5XwHogEQQVBwZo+ryZAQWDF/92O1qRcgVRoc1kBW\nBIODATA Pin=999	No=0	Index=1	Valid=1	Duress=0	Type=8	MajorVer=12	MinorVer=0	Format=0	Tmp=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\nBIODATA Pin=999	No=0	Index=2	Valid=1	Duress=0	Type=8	MajorVer=12	MinorVer=0	Format=0	Tmp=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\nBIODATA Pin=999	No=0	Index=3	Valid=1	Duress=0	Type=8	MajorVer=12	MinorVer=0	Format=0	Tmp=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\nBIODATA Pin=999	No=0	Index=4	Valid=1	Duress=0	Type=8	MajorVer=12	MinorVer=0	Format=0	Tmp=apUBEFwDdlsIAAwAAYtQBYsuAM4oTlKTrWpWl6okW545Ql6AeF+hjJt6aZqRVmkYnBJt2BUOc9xsCvH4yNpYfYX6omhxngCga/qErJD2CaQMBk5BUxaSLG0aFqhk5t3crGIfnGgSZtxaqppIUWZV1FI6UfiBTsDCyKZ+tEWmBjeBYslDPx67O/0rvrc3MstTM3INz6kuMTMjKqcvsCeiuyMitiRfHgSQHRoHZw4WKlMkM5L/D05NPO8OCR8BBpfPHgYw+8jfngf5mv8/Cbe1FfyS8Hjy8Nws1A+MGVvV6Q4dr4OKs7+84OIU2NjLU6EgLaHsKBtjMdMnL6m8LgkO0t/Bh8RaH0Jbf9tCIFm7TFV3PUmII61VrGuSGTY3x1RjPaJhPmAfNNsU/B7vaKnq62xpb+xxfnP0dIo3iGGGuZT7hfuaBZaBAAWKBQAJdkp0lXINQHOOkcAoglSYWTZZuF1iHpi43iHMapp8gHS2vrRtUqrQUU41tKTKNbR0hsbHcLqCwSs+/T01Orkp8DeyuwFKNy5vImQvbSuhKykGoyPkM6avd17hXdua5QeRFwkLHTOfB8hfmpMCCphvDoa6mwQSHn/g3sIT/JtIF/RNlcbzAWvD6W5+B/Da0BPwh4cL9D0GG98tXDvTXjgRyujkF8yWtSvWBgsm0wKLIPsmIfjePwBEob/53Ic3FHmvO9muj0LVpLNhYau3q++suZj+2J2u2jCcWwScGxdimBuXY5STkk8f7Y5DA0nNSZcFdwz7eNMC/4RoHTiERAEEiQurDAxxb3AQjlF8lNcRGJhZGRydnV0IIFxiVCS6JTjobWqorGtooDBUcZg1SjawOIY7XPjhtszUFc75wznKOAk0Rc3Mkk1M9xmtN8MF6SmfKeUlrTGhEdi/mgPjHVUfbxFcF68dmBPRDYMLzCuOJ7clGgW7BR8/Y/Hh42XpZ+dwx2IbQgFiD3ft2hP05fcH+NXaC+QTWA8hCS8iy6Hjv8wJ7j/K6ewvwT79I1YTNVDGfJkE+lwkKaQCzH+lyt1LrvZZ2bqKUl2XFkgRsp9pLb2m4cS3oubWpIr5roJqW5WPp1WVi5JXkJ+abcyQhmqIlkZ3hpO7cvBnfo5MZ2TnZ29a+XtzvvR8b2rscxZ27Uc=\n', '', '', 'CKO9232060131', '2023-09-02 09:42:56'),
(2551, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131&INFO=ZMM720-NF-Ver1.2.7,5,1,14,192.168.35.9,10,12,12,1,111,3,1,0', '', '', '', 'CKO9232060131', '2023-09-02 09:43:48'),
(2552, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'USER PIN=666	Name=Andi	Pri=0	Passwd=	Card=	Grp=1	TZ=0000000100000000	Verify=-1	ViceCard=	StartDatetime=0	EndDatetime=0\n', '', '', 'CKO9232060131', '2023-09-02 09:44:02'),
(2553, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 36	0	2023-09-02 09:44:01	666	0	0	0\n', '', '', 'CKO9232060131', '2023-09-02 09:44:03'),
(2554, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=BIODATA&OpStamp=9999', 'BIODATA Pin=666	No=0	Index=0	Valid=1	Duress=0	Type=8	MajorVer=12	MinorVer=0	Format=0	Tmp=apUBEOAHbekIAAwAAShIAdDR0tPU1dbX2Nna29zd3t/g4eLj5OXm5+np6uvs7e7vBvHw1Sze8P7u4vXqJt3o7Cfr7gYF+OkFBNb+CPH18/Pg6BntFxwWCOcYGzj5BPTmOdkv28oWIM8v3CYnKNXLxTvDLcI8yskgNsjHwdEmwhZZVkp0nkiwQqy6ZrGWQFheT7i4Wr25U6ynoKijdKCkU5ttY2FuZ5yTYZ14dLCTi4J+vm6MgVB3n4l/cnaIjYmUeIKNdYuIhK+Zj3Z3dax3gI+AkpPYuEeqnnlSQHARwwKe2gDDiCmiKqfSUFirkYryOEBtSpOruSkzQH1Kmpu9eV8AXjrAu8UBJ0g6Mtyj/FEvbCkq5Iv2GAdhJSv/BpqsfxURXelfqt4fFFU9aJFi948OjRL4g/9JBxiGPvQyxBWv8I3+POMbwc/y9fZwsX2zEm7q0CC5YaubRuLcujE5g6ti2syiCSpaIvi1xC5zIpI4wfXsdEs+oT+57MZ0AzeI98GYulw7VNC3/bGKdDca3J9hrZNGj0Dkl7e1j1XHBu7njF2d6d3u/yeYVYxgm3dRjwAOthysVC3vnemKRQFHpE9ydWPLvZ1/N3aKjdOw/bcvbp7VM6m9u4d3DkhS5dPjg0EcnKbYJxqIWd5spWO9ERRBU2qdG48JZnlFWoQH3IBesTci9Xe0/Xa3fSyvffz/TC9NFPEtbKXWNcUuRWX0B+8Bd9zW2BYrNwmFmKFVSHfmEukQj40Fz3cKBRj5BWMP+34NDQn9Uf7L9QHNYVVl4xP9i0SRaUDrO/+l4AnxEsIQ0dGpN6sluZTYzdIfMx05zND1wwcLRETEzsULBY8mzbw+hbyN8XM/foaVrC1xfTluvp2gZCktiwe6tbgtAa3D34KdkNed1Z92miWYBRUC13CyRbB4lSOPmElSdGEfAydisZgM2e36XggrWUm58LI2g3dNWIC5pmSWT2TzjaOvpK5gevq/uzmbVkjqW7eTsntcUtXCLAEqQ9ZaTQb0Aa/DPqI9LKx5pZs2rjUo9DGHUy9SJDDkCTdLJzqlOLhhYmdr4OYUNlW/u/Q47AziD5ddcCXqf6qXiMV5LGZ0qoWiF+mGjMAWWD8+p+vV8RYwPrxfzczujgOn6VbRxmamCwwJbMjW0L0bPpnEyt3ItfGIQV5ywYJw+cR7xxplwlbxGHP3QNm+Lqsvm7/o3KRAhIJztjFp2KCt5i9XuFXc7KFnMx+Q4nBZh1OHaofqZAGfW51yvOp+IQVCz7r85TxmLGfED0Fm1B68n76EVbR1FtuXs5wpXGwvy43L1GFsbAXHhAPMWFVEdG+f6caYLSrKcQppD5LtQ9bMUn4HOKBL3oTcpz8hCqmIafCbL6pFUCg5prPS3l1UaDnqK6e6WcQlPcM54J8g7AkFuwXodQHkWZ36CfN4DLBtgc5B93gE+qfTY+Mc0P2MTytgGzSS9cQ30QbDXO/kZKfJTNIF9/1q/k/E/B2PrBLil/J/F31kzs4U6HYPd33VRgxBDof/8t1KAQ2j54aOsKCpIBtLDtHw4KE4NycWy8y/t2+1aGWUVDe9crzwfmRjShkWoenmdEtbsV+js/IucvMJk+uA+kR6X5EbU3iCOUavUYMscbpcd6YRqUIPn0Njgq0If1cXdGrSr0JNDz1cRf6cfb6Hx1RNwhXZltf+OEGKLYsfP3Z2StbRX3bWRjLxbqVeD89ONKwHrkcs4FFMnFW2VkwoQuyf1GKMERd+/uPIOfU7P+qSa0kRS3ML84ky0wnTTQH6BTq3YZPR8wKd/koZrQu/jtb4UhG6g/+W6uAqbIqd97dk6C4kiI7Pz0zRlrxXtdfXCt4V9gO3z9E1zKnTX6vauAp0JU2j18eQOmyB8sIYODm1S8zmzmogoK2BXf5cYK8gBxt1wkfAvyEZw1W4Q/qWawWLTbBPOI9yjMsSSX8Zg3qlijMhB1N/Blxy6bm/C2cOkGu/9Do3Tx/0+aYMYk5ld+TlrkT6Rl3/3NyUcJ4VV8hVVD5X3FtH7g9MLS0rT396QMx8Qb0gsiM6QAdvQWq7NxMJwW5p5CsJy5X54nrIIpm5u+0gq1EY0eUDxBDbXReLrSaqXYPBC7FlEruNn80Hfmwq1cW2Rv7G9WSlPUqe9u6tba7U6tbtf/1lIuQy3ucH5X0s+yL531r9ni7hZEuYSpq8tbUSkz/2zQB3UTybzYbueHtdWdOx/tkACyChB/vXOksBaKhcc0uqn30w+2YYS6WU+qzQ75NRNayilOlfEx2XrC0c5ReIh42U58X7z6WmjBzbxVvGeX4dZCFcsP5z7wU0OG06au+vfQMIcSpyZ0eFI4BPTDpibdpxPH2aMaalOWjnSeFLN0oBvPfR+NUYJk2y9d14XzBfu8itoWTR+Mc3SP0kZ/fQxy0MOi1YLgbvKlySJEm3Hhc7YOEVcYIUlhUJ6x9hmwBMDXRTR9sjpwgEHNIU9hzfYfYcSO9IYI8F/ZJA6WDpNxHjAkjF0ItoZRoYC/Ezw+qgIiI74xnmK9HVpSvJcE+ByR09VdAg06Tn/RhdhQ75XA+NIKW94j90TrXU5rXMt28nslC2rfSnZi6DWD+tmK/YXh3kQ5XoF7JelexKnGMeq2Od8TqBS6RHKqSWYBMtGH8AKhuK6ZP5foh2gvbxoDNkrlLQi2mPa3qadphbAVqj\nBIODATA Pin=666	No=0	Index=1	Valid=1	Duress=0	Type=8	MajorVer=12	MinorVer=0	Format=0	Tmp=apUBEOAH9L4IAAwAAST8Ak/RoS+31dbXH8VP99LdHSMj4OLjI9ljy2bpKwctbu7vdo0wz3j1Nxv5fvr7/sP8oZwggu8dggYHCncodYBsCuGInhITNmM26ZYYE/0VkR4fAh8y9YgmL0EjbSorDh8/UY4SOk0sdTY3G0p7YYA4JkJ4QUJDZ3wF/TRGbHZ0TU5Pc2TTryxaQWpgQVpbfipa4RomT15cfWZn+tBoVP7sftZwcXJzdI5GQXe4X0dQZX5/Qx1ev0uB/395ioqLQzERo56RWW91lpaXXyUfJ5KdV2MhIqKjYtkgm2SpY1elKq6vNo2w7Vi2ulGhPrq7nsu+QS7mziXdScbH6r/qNUrOx6nZHdLT96PfYXba87XXkd7fxlrx3UjmzZngoerrzhatlUzyyI/E9fb33sq5wQDyxMI4EQIDJjCHv3BmITY0FQ4PMmQHr35SOwowARobnqQeYT4AQNpkLSYnK9AbUyOsK1M9ITIzf5l7i8c2gcvMPj4/C72Pv0pHjav4ykpLC7HL+1pRm7fdklZXH6XYJ7hdUrt57WJjAllmu4xuZo114W5vEgVyLZJSepFhsXp7Wwk2QWfGj+2NTYaHo/mTsWNOqeWXWZKTse+FpXVYuOWc1Z6fhFvh0RkklNuIsaqritmtncw9gI+Erba3mo05B9zThIPw2cLD5rhTe4KO4dfk3c7PYCgaK+OUti+Y2drbx6Xvp/8g55/p1ebnI53nFybyVYsAsvLzvwOjA/LmYZ8MtP7/I/Mb9woPH2OYxQoLK/8eenQTHv0N2RYXOmoOx/4aEvE5qSIjBlI0Wc8uJsUx5S4vE0IoDdPyM1018zo7F0csBa+CZylBjUZHaTNcOCeNaDVWKVJTZK1QIXvZaCd8JV5fUp1E10alVBtoUWprXhlK0zIeQS9EZXZ3IgVrxz4a1QMpkYKDVv1E+/jOO/MtjY6Piu22646SF++fOZqbVc+j72j+G8dUqaang/uX2yTyMcMA/bKzm+bvw5aip9cs8b6/57ratqLH2qlQhcrL7rrIs7LT3j3NXdbX+q7cpfda2zT9I+Ljzp782ecmz4BpJ+7v24roy/t70J3/A/r73YfIhmuBJHmCfQYHO3U8fy/NPHfcaRITJmkg4xpYKGfQLR4fMlUW3yZiFXtHGSorNlkb0yAWGUvbZTY39Fn+5wZy31fBQUJDXDHjHzrOCTOLnU5PrAJuIZQKrz+vdVpb4QwiL+E+3wtUSWZnRTEyG0gyUwNAfXJzUSluAlxzZhdEcX5/ge2E96WFimmwC4qLj+OI8ZsdnfholpaXkfaEp5MTufQWwqKjjN6anqcjjdEaw66vkEmGy/s9kY0m27q7jkGKQ+MxsLkIp8bH+rW7N+4uvrcM0dLTxKjma8iOs6Oz3d7f+JXWH/Tij5+HOerrNIkvm4i+kouVJfb3o40mh4cbvYdP0QID+fZa9f9252nTYQ4PpWNO4fFqO30DdRobMWVG74V+D0k8aSYnDVHg1wAnAkEA/zIzMVmwa3k5FFUEOz4/Ta1EnQ9NSSh2CkpLAaBi8h/ZcWhiM1ZXMZB24hudTWVWB2JjTLwT/0uhWRFyD25vQqiXy0atRA2AG3p7TCSPx7ha+Pl+5YaHkPC7NxRe9nfrEZKTjO2nuwFK8yPzLZ6feM1C159dv9+RKaqr1dE3199BocurJba3jUpmWdjAU9xLvsLD8TYbJey2x6jHsc7P9SALI/Dq+7TTJ9rb8aSUI8ziyojfK+bn5YTEne3swIjOP/LzuRnYOTOY8ZzCm/7/Sa0GnMdlBTU+DwoLJKALhHPxASkCZxYXMuB9qCfcDEU2UyIjjtxBlpHoENFa3y4vuMgBioz1DM1K2To7NMUNhliBers35UZHUDFx51Wdd/c3YVJT8L2nMVTB04NXbV5fCRn7E2xVf/97UWprWY64j1QJv9D/QnZ3TZqsm1hH89yLP4KDseYWY6yqh2iHc46PnWCDbZy2nfSTV5qbkSTTZaCAicCCa6anpVCncalMidyO97KzuRm/KNlRvcGKv76/6W3LTqwl1J/em8rL5TWpdGgxyIvCh9bXcSG5YEUdRKeSEeLjbR3V3nFpcJGeHe7v+QnDSux17k+KCfr79AXPHgjBO7t3NQYHqPCY+wiVhrYYIxITbe0tZhGpI4MtIR4ftUquUiQtq4SnDioruUamejAzv5A7kzY3MVIy9jw+M9xPz0JDTT5XukAqRyBCg05PXahbi1QyfTx2l1pbYaRXhkWPSQhqo2ZncYdz90GFbBV2M3JzXQk/60CZSCN6/H5/qd33NbzVvN8+WIqLJVf9PQgRKMsiZJaXIWPpqAUdJudaUKKjnV+X/KEpshNWXK6viUmD6701rw+Girq7DmRmU8d4YHrO5sbHsRF5E7Vd9xfj7tLTXb5OjNnVX3hR+t7faarquOXtY0R07urr5abndPHyfxD4cfb30ZLTQP228xQOjwIDLW4/viBGIeACAw4POdgLqjxLPfw+WxobBdIHoxn/EfkiZSYnEXVHvx1VH/c2sTIzDW0D4ThpA2OcPT4/+ZkzMcXF/x/4OEpL/Zd/dNnR6yvsJFZXaaNpEVXdx6f8EGJjVZ9VPRnpc5GwXm5v4KjrG1Ds7O4EeHp7RaWtJ/EBu1u5uoaHgRKycIyBC24ckpKTnR6vfJiZH3oQnp6f\nBIODATA Pin=666	No=0	Index=2	Valid=1	Duress=0	Type=8	MajorVer=12	MinorVer=0	Format=0	Tmp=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\nBIODATA Pin=666	No=0	Index=3	Valid=1	Duress=0	Type=8	MajorVer=12	MinorVer=0	Format=0	Tmp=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\nBIODATA Pin=666	No=0	Index=4	Valid=1	Duress=0	Type=8	MajorVer=12	MinorVer=0	Format=0	Tmp=apUBEFwDSdUIAAwAAUaABXZ9Ts5QJkGr1Oonp2innJtdEt27YQ+hlGJeeadp162rXRWpnnEOccd1m/VQWEFYe31D+H2p+UPMhXmGkIFnCq5xcY7xs2vata9tvpGzYZKYs3MWml9fVX6nHZV9lwGqtZe1ju2PWLq8xUuBJJtFmzSnFZGg+9nCCPs16sipt/bXzDHKYdHtwevMycho5SnE1ZyjFbFgnSw9pPvfw+gX19TVHfDhsA9RHfWJi5e854Z7/CuC2TjxPA8M3vl2CXHxawwj0f4RQ83jtOQ2TxiIweocbcXkIAv/0iQn514I+otbKL2h1DJB3MgUL9bMODu6ARyuv19AwWJFR9VmQUgZLUhsTSkNeMKto1udWBta1VRXXE1ewX/5YtxY+ubqa5Fhk2+db59xiXWTdFZ1h3l+uYx7ZQHXgHmFQ6U9QXeIuok7jYoJaNyubZKcihGXqKFFFJymno+h6iaGaLqmuJCG6q+Uka6pmaj6s71+PrLEppuEgFvFQ/D5wt3ljcaN4QHCxCzBRkrU7vLM5enWyNvU2jTzPeLQ+Nne3eDb4lnRV9315SLyAM8BzPxvjWS5OIa5NNUChp8B5n80P/VYCYG5gei8NHRvmf5vk5X2azQpyTQXODz1LyAh2UOkRrnWqen1Wq19DzcUMU3DMCV5xjg558o9PfRGQRHjc0REebpISaWwbE+qtHBRsstUF9cnWFh6WVxZXFtiZ2VlRWcZpQiqlZFsQuxKDA9KRSoyRgh+gnrGO4r+n49hvJuDZb4JC2iJq4w9jX+QktVpm3HrYdt55R8dfjFeoLGhG6CmYVYvS3dqJO0RrmC2TXb0trm3tLg3mn/OvKE4xoLHNMZGwaDKgsvAxEbuM7by7yka1ykoxtrEPJqemM0pauDoxu9WlO4KVYTzLvBZFvIc2z3q+MTGBQDAgj4AfP4dXK3qg+gnwTQEPHIMCC1uU5Lp6i53uebmDD/tSBEEHj7iv1I459HaOqut1lI/M8FUO7Ul1iexC4UZuc6ArsCIXFNHtWZPQ4ll+0hNQX4UUa2idFy4btvZ+mLU3g24gOKFvCJji5BJaobxre2vHrh2CrykcomJu36Ff51+gZFBAn18QNoCfwgWCgwNMo5xEW6SDhl9Flc=\n', '', '', 'CKO9232060131', '2023-09-02 09:44:05'),
(2555, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=ATTLOG&Stamp=9999', '1	2023-09-02 09:44:07	0	25	0	0	0	0	0	0	\n', '', '', 'CKO9232060131', '2023-09-02 09:44:09'),
(2556, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=ATTLOG&Stamp=9999', '999	2023-09-02 09:44:17	0	25	0	0	0	0	0	0	\n', '', '', 'CKO9232060131', '2023-09-02 09:44:18'),
(2557, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=ATTLOG&Stamp=9999', '666	2023-09-02 09:44:19	0	25	0	0	0	0	0	0	\n', '', '', 'CKO9232060131', '2023-09-02 09:44:20'),
(2558, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131&INFO=ZMM720-NF-Ver1.2.7,5,1,17,192.168.35.9,10,12,12,1,111,3,1,0', '', '', '', 'CKO9232060131', '2023-09-02 09:44:52'),
(2559, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=ATTLOG&Stamp=9999', '999	2023-09-02 09:45:43	0	25	0	0	0	0	0	0	\n', '', '', 'CKO9232060131', '2023-09-02 09:45:45'),
(2560, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131&INFO=ZMM720-NF-Ver1.2.7,5,1,18,192.168.35.9,10,12,12,1,111,3,1,0', '', '', '', 'CKO9232060131', '2023-09-02 09:45:54'),
(2561, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=ATTLOG&Stamp=9999', '1	2023-09-02 09:45:58	0	25	0	0	0	0	0	0	\n', '', '', 'CKO9232060131', '2023-09-02 09:45:59'),
(2562, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=ATTLOG&Stamp=9999', '999	2023-09-02 09:46:50	0	25	0	0	0	0	0	0	\n', '', '', 'CKO9232060131', '2023-09-02 09:46:51'),
(2563, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131&INFO=ZMM720-NF-Ver1.2.7,5,1,20,192.168.35.9,10,12,12,1,111,3,1,0', '', '', '', 'CKO9232060131', '2023-09-02 09:47:00'),
(2564, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=ATTLOG&Stamp=9999', '666	2023-09-02 09:47:06	0	25	0	0	0	0	0	0	\n', '', '', 'CKO9232060131', '2023-09-02 09:47:07'),
(2565, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=ATTLOG&Stamp=9999', '1	2023-09-02 09:47:24	0	25	0	0	0	0	0	0	\n', '', '', 'CKO9232060131', '2023-09-02 09:47:25'),
(2566, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=ATTLOG&Stamp=9999', '333	2023-09-02 09:47:40	0	4	0	0	0	0	0	0	\n', '', '', 'CKO9232060131', '2023-09-02 09:47:41'),
(2567, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=ATTLOG&Stamp=9999', '2	2023-09-02 09:47:55	0	4	0	0	0	0	0	0	\n', '', '', 'CKO9232060131', '2023-09-02 09:47:55'),
(2568, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131&INFO=ZMM720-NF-Ver1.2.7,5,1,24,192.168.35.9,10,12,12,1,111,3,1,0', '', '', '', 'CKO9232060131', '2023-09-02 09:48:03'),
(2569, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 09:49:06'),
(2570, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=ATTLOG&Stamp=9999', '999	2023-09-02 09:49:40	0	25	0	0	0	0	0	0	\n', '', '', 'CKO9232060131', '2023-09-02 09:49:41'),
(2571, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=ATTLOG&Stamp=9999', '1	2023-09-02 09:49:49	0	25	0	0	0	0	0	0	\n', '', '', 'CKO9232060131', '2023-09-02 09:49:50'),
(2572, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-09-02 09:50:05	0	0	0	0\n', '', '', 'CKO9232060131', '2023-09-02 09:50:06'),
(2573, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131&INFO=ZMM720-NF-Ver1.2.7,5,1,26,192.168.35.9,10,12,12,1,111,3,1,0', '', '', '', 'CKO9232060131', '2023-09-02 09:50:09'),
(2574, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'USER PIN=333	Name=Elok	Pri=0	Passwd=	Card=9675197	Grp=1	TZ=0000000100000000	Verify=-1	ViceCard=	StartDatetime=0	EndDatetime=0\n', '', '', 'CKO9232060131', '2023-09-02 09:50:31'),
(2575, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 36	0	2023-09-02 09:50:30	333	0	0	0\n', '', '', 'CKO9232060131', '2023-09-02 09:50:32'),
(2576, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=BIODATA&OpStamp=9999', 'BIODATA Pin=333	No=0	Index=0	Valid=1	Duress=0	Type=8	MajorVer=12	MinorVer=0	Format=0	Tmp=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\nBIODATA Pin=333	No=0	Index=1	Valid=1	Duress=0	Type=8	MajorVer=12	MinorVer=0	Format=0	Tmp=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\nBIODATA Pin=333	No=0	Index=2	Valid=1	Duress=0	Type=8	MajorVer=12	MinorVer=0	Format=0	Tmp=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\nBIODATA Pin=333	No=0	Index=3	Valid=1	Duress=0	Type=8	MajorVer=12	MinorVer=0	Format=0	Tmp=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\nBIODATA Pin=333	No=0	Index=4	Valid=1	Duress=0	Type=8	MajorVer=12	MinorVer=0	Format=0	Tmp=apUBEFwD5SMIAAwAATwlBaDCsayWrr5Vm6pUN5ympGvYIqYQkB4gJaOU5AmlngpbrJIeX/QO6n+ECnUxv4ple7HGB8lAzsKVQvKdeXzmN2xMfAB8UOodTXdamVlcX5VgfHOjZIEAXWzW1klqSG4lbGxqqUxyTo1Il0pdf6ZHS1p8UlleQC7lBkYyODL7NvL5wjK27RAu5stUMrTSWyY87j0ApgUaHvz9bJr+62gOOu4vEi7oEw40PDTKfswwhjKMdHI2wMH+wgzNOodgx7boKN2i/3DYnh7s9GqQGeYqKt7CpmwR3L46HdgqMl7AVhQv0j4tNMwKPi2Ipgk5xyaL3NTCAE64f33jvHZJssSYTPvzUsn/7O5Vb7QWmdWI+ZWkvIrBg5BurYIU3nmWaYuNak2frW5xiYxz94qOcvgGOH1tju958XaCkoV/docJdnKNbPKNTRCOmqp9eqbJmUeajRlik3Vc3r1FdOqhqWDmtX2s46F5tHe9SFDICUxIRkVERPKhcMCuTSzEAsEsDDx1MNyy/Tdgnise1KkzLtge/RocICEieJ4a4+SKFufoldLzbCqe4nEMFua0ConJ+ob/5XyB4vOI7toOhfjGCIgejnRuN8AwkG7UFJzq3ijZZN4UnyvaHPg+2gCkWtPUpLY2VM1QMCmfVkP3uYoOK7LGBEMisivHIr58U8PaRnnHtkhXw7pXIa/e6282rmhmw7t9m6OtX/qjlWB3uummx1GWC9ftEikfl4h9nJSK6JuGBr3CAr5xnoEbfIKUhXSGiXl4i49zdosT/lqVlKtUiIiBepqdbX6fo19apSPKoWeop6KGvGGu8bFNkr21W7t1NMa9W4yznUnRTd1VxPnJOciHxSBAsHE8wq3tLMRZyRjYpFU03ILZJCSEXRjknVweiAFLBOyRIxbwjU0yNIIJCvmBG/v9GQ7vEC26G0x9/hqId+YWD3O1ERPnfw0UKyoQUGfiBhxj0hAg1qxMJtrqoCoX3Kwk01QwIk3+ODR1yDYIT8baPkPB7Fy9PDxfOVhFe70700+pdDdTrW2jS+lpj3OlZElvo0UtY5VRG+eZP4v31VVXA5dx0IyN8h7zgHay+Yw6BLDxvgmPctBze3rA9xd2l2ULQZMn3x6UE5ZqmyY=\n', '', '', 'CKO9232060131', '2023-09-02 09:50:33'),
(2577, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=ATTLOG&Stamp=9999', '1	2023-09-02 09:51:08	0	25	0	0	0	0	0	0	\n', '', '', 'CKO9232060131', '2023-09-02 09:51:08'),
(2578, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=ATTLOG&Stamp=9999', '333	2023-09-02 09:51:11	0	25	0	0	0	0	0	0	\n', '', '', 'CKO9232060131', '2023-09-02 09:51:13'),
(2579, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131&INFO=ZMM720-NF-Ver1.2.7,5,1,28,192.168.35.9,10,12,12,1,111,3,1,0', '', '', '', 'CKO9232060131', '2023-09-02 09:51:14'),
(2580, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 09:52:16'),
(2581, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 09:53:19'),
(2582, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=ATTLOG&Stamp=9999', '999	2023-09-02 09:54:05	0	15	0	0	0	0	0	0	\n', '', '', 'CKO9232060131', '2023-09-02 09:54:06'),
(2583, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-09-02 09:54:13	0	0	0	0\n', '', '', 'CKO9232060131', '2023-09-02 09:54:13'),
(2584, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131&INFO=ZMM720-NF-Ver1.2.7,5,1,29,192.168.35.9,10,12,12,1,111,3,1,0', '', '', '', 'CKO9232060131', '2023-09-02 09:54:22'),
(2585, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 09:55:25'),
(2586, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=ATTLOG&Stamp=9999', '999	2023-09-02 09:55:32	0	15	0	0	0	0	0	0	\n', '', '', 'CKO9232060131', '2023-09-02 09:55:33'),
(2587, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&table=OPERLOG&OpStamp=9999', 'OPLOG 4	0	2023-09-02 09:56:16	0	0	0	0\n', '', '', 'CKO9232060131', '2023-09-02 09:56:17'),
(2588, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131&INFO=ZMM720-NF-Ver1.2.7,5,1,30,192.168.35.9,10,12,12,1,111,3,1,0', '', '', '', 'CKO9232060131', '2023-09-02 09:56:28'),
(2589, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 09:57:31'),
(2590, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 09:58:34'),
(2591, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 09:59:37'),
(2592, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 10:00:41'),
(2593, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 10:01:44'),
(2594, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 10:02:47'),
(2595, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 10:03:51'),
(2596, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 10:04:54'),
(2597, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 10:05:57'),
(2598, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 10:07:02'),
(2599, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 10:08:06'),
(2600, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 10:09:09'),
(2601, 'http://prayogiacademy.com/adms/index.php/iclock/cdata?SN=CKO9232060131&options=all&language=73&pushver=2.4.1&PushOptionsFlag=1', '', '', '', 'CKO9232060131', '2023-09-02 12:21:26'),
(2602, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131&INFO=ZMM720-NF-Ver1.2.7,5,1,30,192.168.35.9,10,12,12,1,111,3,1,0', '', '', '', 'CKO9232060131', '2023-09-02 12:21:31'),
(2603, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 12:21:36'),
(2604, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 12:21:46'),
(2605, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 12:21:58'),
(2606, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 12:22:13'),
(2607, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 12:22:34'),
(2608, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 12:22:55'),
(2609, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 12:23:19'),
(2610, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 12:23:49'),
(2611, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 12:24:22'),
(2612, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 12:24:57'),
(2613, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 12:25:36'),
(2614, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 12:26:15'),
(2615, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 12:27:00'),
(2616, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 12:27:49'),
(2617, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 12:28:40'),
(2618, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 12:29:34'),
(2619, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 12:30:31'),
(2620, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 12:31:31'),
(2621, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 12:32:33'),
(2622, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 12:33:36'),
(2623, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 12:34:39'),
(2624, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 12:35:42'),
(2625, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 12:36:45');
INSERT INTO `tweb_log_command_adms` (`id`, `url`, `isi_command`, `return`, `cmd`, `serial_number`, `tanggal_akses`) VALUES
(2626, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 12:37:48'),
(2627, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 12:38:51'),
(2628, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 12:39:53'),
(2629, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 12:40:56'),
(2630, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 12:41:59'),
(2631, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 12:43:02'),
(2632, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 12:44:05'),
(2633, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 12:45:08'),
(2634, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 12:46:11'),
(2635, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 12:47:14'),
(2636, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 12:48:17'),
(2637, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 12:49:20'),
(2638, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 12:50:23'),
(2639, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 12:51:29'),
(2640, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 12:52:32'),
(2641, 'http://prayogiacademy.com/adms/index.php/iclock/getrequest?SN=CKO9232060131', '', '', '', 'CKO9232060131', '2023-09-02 12:53:35');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tweb_mesin`
--

CREATE TABLE `tweb_mesin` (
  `ID` smallint(6) NOT NULL,
  `NOMOR_IP` varchar(16) NOT NULL,
  `NAMA` varchar(30) DEFAULT NULL,
  `SERIAL_NUMBER` varchar(100) DEFAULT NULL,
  `ERRORDELAY` int(11) DEFAULT 0,
  `DELAY` int(11) DEFAULT 0,
  `TRANSTIMES1` varchar(10) DEFAULT NULL,
  `TRANSTIMES2` varchar(10) DEFAULT NULL,
  `TANGGAL_SINC` datetime DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data untuk tabel `tweb_mesin`
--

INSERT INTO `tweb_mesin` (`ID`, `NOMOR_IP`, `NAMA`, `SERIAL_NUMBER`, `ERRORDELAY`, `DELAY`, `TRANSTIMES1`, `TRANSTIMES2`, `TANGGAL_SINC`) VALUES
(15, '192.168.0.1', 'Mesin 1', 'CKO9232060131', 60, 60, NULL, NULL, '2023-09-02 12:53:35');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tweb_pegawai_absen`
--

CREATE TABLE `tweb_pegawai_absen` (
  `NO_INDUK` varchar(30) NOT NULL,
  `ID_PEGAWAI` varchar(40) DEFAULT NULL,
  `TANGGAL_ABSEN` date NOT NULL,
  `TGL_ABSEN` date DEFAULT NULL,
  `STATUS` varchar(1) NOT NULL,
  `STATUS2` char(1) DEFAULT NULL,
  `KETERANGAN` varchar(50) DEFAULT NULL,
  `POIN` varchar(50) DEFAULT NULL,
  `JAM_MASUK_SETTING` varchar(50) DEFAULT NULL,
  `JAM_PULANG_SETTING` varchar(50) DEFAULT NULL,
  `STS` char(1) DEFAULT NULL,
  `TAHUN` varchar(10) DEFAULT NULL,
  `TANGGAL_AKSES` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data untuk tabel `tweb_pegawai_absen`
--

INSERT INTO `tweb_pegawai_absen` (`NO_INDUK`, `ID_PEGAWAI`, `TANGGAL_ABSEN`, `TGL_ABSEN`, `STATUS`, `STATUS2`, `KETERANGAN`, `POIN`, `JAM_MASUK_SETTING`, `JAM_PULANG_SETTING`, `STS`, `TAHUN`, `TANGGAL_AKSES`) VALUES
('601', '1', '2024-07-11', NULL, '2', NULL, 'Flu', NULL, NULL, NULL, NULL, NULL, '2024-07-09 02:11:59'),
('602', '2', '2024-05-22', NULL, '3', NULL, 'Urusan kantor', NULL, NULL, NULL, NULL, NULL, '2024-05-23 00:23:59');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tweb_pegawai_hadir`
--

CREATE TABLE `tweb_pegawai_hadir` (
  `NO_INDUK` varchar(40) NOT NULL,
  `ID_PEGAWAI` varchar(100) DEFAULT NULL,
  `TANGGAL` date NOT NULL,
  `JAM` time NOT NULL,
  `STATUS` char(2) NOT NULL COMMENT '1:Hadir 2:Tidak Hadir',
  `STS` char(1) DEFAULT NULL,
  `NO_MESIN` varchar(50) DEFAULT NULL,
  `LON` varchar(150) DEFAULT NULL,
  `LAT` varchar(150) DEFAULT NULL,
  `JAM_SETTING` varchar(150) DEFAULT NULL,
  `KETERANGAN` text DEFAULT NULL,
  `KETERANGAN2` text DEFAULT NULL,
  `FILENAME` text DEFAULT NULL,
  `SUHU` decimal(10,1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data untuk tabel `tweb_pegawai_hadir`
--

INSERT INTO `tweb_pegawai_hadir` (`NO_INDUK`, `ID_PEGAWAI`, `TANGGAL`, `JAM`, `STATUS`, `STS`, `NO_MESIN`, `LON`, `LAT`, `JAM_SETTING`, `KETERANGAN`, `KETERANGAN2`, `FILENAME`, `SUHU`) VALUES
('601', '1', '2024-05-18', '06:00:00', '0', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('601', '1', '2024-05-18', '18:00:00', '1', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('602', '2', '2024-04-18', '21:12:24', '0', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('602', '2', '2024-05-21', '08:44:55', '0', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('602', '2', '2024-05-21', '20:45:19', '1', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('602', '2', '2024-05-23', '14:54:38', '0', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('602', '2', '2024-05-23', '15:06:22', '1', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('602', '2', '2024-05-27', '09:00:00', '0', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('607', '7', '2024-05-27', '09:00:00', '0', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `t_anggota_shift`
--

CREATE TABLE `t_anggota_shift` (
  `id_anggota_shift` int(11) NOT NULL,
  `id_ptk` int(11) NOT NULL,
  `id_shift` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `t_anggota_shift`
--

INSERT INTO `t_anggota_shift` (`id_anggota_shift`, `id_ptk`, `id_shift`) VALUES
(31, 1, 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `t_lembur`
--

CREATE TABLE `t_lembur` (
  `id_lembur` int(11) NOT NULL,
  `id_ptk` int(11) NOT NULL,
  `tgl_lembur` date NOT NULL,
  `tgl_approve` date NOT NULL,
  `id_user` int(11) NOT NULL,
  `keterangan` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `t_point`
--

CREATE TABLE `t_point` (
  `id_point` int(11) NOT NULL,
  `id_ptk` int(11) NOT NULL,
  `tgl_point` date NOT NULL,
  `nilai` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `t_point`
--

INSERT INTO `t_point` (`id_point`, `id_ptk`, `tgl_point`, `nilai`) VALUES
(1, 1, '2023-09-13', 10),
(2, 1, '2023-10-14', 5),
(4, 2, '2023-10-13', 5),
(5, 2, '2023-09-14', 5),
(46, 1, '2023-09-21', 10),
(47, 3, '2023-09-21', 10),
(48, 6, '2023-10-05', 5),
(53, 5, '2023-10-13', 10),
(54, 6, '2023-10-13', 10);

-- --------------------------------------------------------

--
-- Struktur dari tabel `t_ptk`
--

CREATE TABLE `t_ptk` (
  `id_ptk` int(11) NOT NULL,
  `nip` varchar(50) NOT NULL,
  `nik` varchar(18) DEFAULT NULL,
  `nuptk` varchar(18) DEFAULT NULL,
  `nama_ptk` varchar(60) NOT NULL,
  `nama_panggilan` varchar(60) NOT NULL,
  `id_jenis_ptk` int(11) DEFAULT NULL,
  `id_divisi` int(11) DEFAULT NULL,
  `no_hp` varchar(15) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `status_ptk` int(11) DEFAULT NULL,
  `kode_tahun_ajaran` varchar(50) DEFAULT NULL,
  `kd_jenis_kelamin` enum('1','2') NOT NULL,
  `alamat` text NOT NULL,
  `nomor_rfid` varchar(50) DEFAULT NULL,
  `nomor_absensi` varchar(50) DEFAULT NULL,
  `token_chat` text DEFAULT NULL,
  `urut` varchar(50) DEFAULT NULL,
  `nominal` int(11) DEFAULT NULL,
  `photo` varchar(150) DEFAULT NULL,
  `password` varchar(300) NOT NULL,
  `KETERANGAN_ABSEN` text DEFAULT NULL,
  `status_absensi` enum('0','1') NOT NULL,
  `tempat_lahir` varchar(50) DEFAULT NULL,
  `tgl_lahir` date DEFAULT NULL,
  `tgl_join` date DEFAULT NULL,
  `batas_cuti` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci ROW_FORMAT=COMPACT;

--
-- Dumping data untuk tabel `t_ptk`
--

INSERT INTO `t_ptk` (`id_ptk`, `nip`, `nik`, `nuptk`, `nama_ptk`, `nama_panggilan`, `id_jenis_ptk`, `id_divisi`, `no_hp`, `email`, `status_ptk`, `kode_tahun_ajaran`, `kd_jenis_kelamin`, `alamat`, `nomor_rfid`, `nomor_absensi`, `token_chat`, `urut`, `nominal`, `photo`, `password`, `KETERANGAN_ABSEN`, `status_absensi`, `tempat_lahir`, `tgl_lahir`, `tgl_join`, `batas_cuti`) VALUES
(1, '989589', '9999', NULL, 'AHSAN', 'AHSAN', 1, NULL, '082142986420', NULL, 1, NULL, '1', 'GRESIK', NULL, '601', NULL, NULL, NULL, '1724038725_9afa1259af31609e44f1.png', '$2y$10$iWMneQLq7.yNhDCxoL4vQOoAt2wCDEPORmHejuiLSEjHmZrNVWXK2', NULL, '0', 'GRESIK', '2010-02-01', '2023-12-07', 12),
(2, '54565464', '33213', NULL, 'SUMIATI', 'SUMIATI', 2, NULL, '082142986420', NULL, 1, NULL, '2', 'SURABAYA', NULL, '602', NULL, NULL, NULL, '1718248151_31d0214a6a41e63d026b.png', '$2y$10$wrTkbi6h3mqrvlPfRf9Z8O8YAkd14PK25VwG/3AcqRrAGKEKDVCr6', NULL, '0', 'SURABAYA', '1999-05-04', '2024-01-01', 12),
(3, '18580314 198212 1 006', '65856265+', NULL, 'ICA AGUSTINA', 'ICA', 1, NULL, '081332315985', NULL, 1, NULL, '2', 'GRESIK', NULL, '603', NULL, NULL, NULL, '1705393354_48fa289a47b1790f63bd.png', '$2y$10$GL6sb1eE72xhTPnX4BrJAeZ.Rck35wJCZ55WS79QcJsDaXgtLkIEe', NULL, '0', 'GRESIK', '2010-02-01', NULL, NULL),
(4, '18600726 198303 2 007', NULL, NULL, 'DEDI PASWARA', 'DEDI', 2, NULL, '08123068329', NULL, 1, NULL, '1', 'SURABAYA', NULL, '604', NULL, NULL, NULL, NULL, '$2y$10$56Jx2imCtZfwKoqGmZEJ.ueka.uyp.g9Rx50n6/pHqUTy8Ke5Mr4S', NULL, '0', 'SURABAYA', '1999-05-04', NULL, NULL),
(5, '342352523', '2212122', NULL, 'Angga', 'Angga', 2, NULL, '5555555', NULL, 1, NULL, '1', 'Jl. Cendrawasih 41', NULL, '605', NULL, NULL, NULL, NULL, '$2y$10$djFsaIco0S6KCtcHmt/CHOoUA0RTNEZMtU6RVGjdRFeYYEizYtica', NULL, '0', 'Surabaya', '2023-09-11', '2024-01-01', 0),
(6, '123233235', '265665656', NULL, 'Boby', 'boby', 2, NULL, '5689898989', NULL, 1, NULL, '1', 'Surabaya', NULL, '606', NULL, NULL, NULL, NULL, '$2y$10$hpND5wYh17emsRfdhwpjVuloM2Dp8g1h8JgrpAf9CyAEkoegMl.3.', NULL, '0', 'Surabaya', '2023-09-06', NULL, NULL),
(7, '665655', '66611', NULL, 'Ziza Prasasti', 'ziza', 2, 3, '45677', NULL, 1, NULL, '2', 'Cendana 50', NULL, '607', NULL, NULL, NULL, NULL, '$2y$10$qbqMOiVGPn7T/eMDzh3D2egSzRKjo2sMMQJXXZV1UjfF7S.HmbI5y', NULL, '0', 'Surabaya', '2023-10-05', '2024-05-15', 0),
(8, '588555', NULL, NULL, 'HILDA HUNAI', 'HILDA', 1, 1, '0813323', NULL, 1, NULL, '2', 'GRESIK', NULL, '603', NULL, NULL, NULL, NULL, '$2y$10$s6aws.N1FbrLflt6p/euFuQC15E1pbKx5UhbB47CkaP6tDxccPoyi', NULL, '0', 'GRESIK', '2010-02-01', '2019-02-01', 12),
(9, '655565652', NULL, NULL, 'FITRIA AGUSTIN', 'FITRIA', 2, 3, '081230', NULL, 1, NULL, '1', 'SURABAYA', NULL, '604', NULL, NULL, NULL, NULL, '$2y$10$oyogGp2PaSEp/f.PGfewnO41VWfNhh6lYWX6LSx4U6EnPWvuHcTiS', NULL, '0', 'SURABAYA', '1999-05-04', '2019-02-02', 12),
(10, 'DA01740814', '-', NULL, 'NUR AFRIYATI, A.Md.Keb', '-', 2, 12, '085727233872', NULL, 1, NULL, '2', 'BREBES', NULL, '200', NULL, NULL, NULL, NULL, '$2y$10$X0Jyyb3AMB5eDLr3jf9mauAZNS14XBJHKIujKfIOlu4LdmxrVurvy', NULL, '0', 'BREBES', '1992-01-27', NULL, NULL),
(11, 'DA09521222', '-', NULL, 'SRI NURLAILA, S.K.M', '-', 2, 12, '085779977957', NULL, 1, NULL, '2', 'BREBES', NULL, '201', NULL, NULL, NULL, NULL, '$2y$10$tYoDIiVcaQ9xOo9HFKQaC.UAu6xBA2QQFABYaIm.kgsMlk6DZMMLm', NULL, '0', 'BREBES', '1978-07-05', NULL, NULL),
(12, 'DA10421023', '-', NULL, 'FAUZAN REZAH, AMD.AKUN', '-', 2, 12, '083142006658', NULL, 1, NULL, '1', 'BREBES', NULL, '202', NULL, NULL, NULL, NULL, '$2y$10$McEeUAfkJg0fj1.zOL3VJubEi7HtZmM03aN3UtawIo7kZk5/lFo0i', NULL, '0', 'BREBES', '1989-08-23', NULL, NULL),
(13, 'DA10681123', '-', NULL, 'REFNI NUTHAPSARI, S.Sos', '-', 2, 12, '088803900358', NULL, 1, NULL, '2', 'DEMAK', NULL, '203', NULL, NULL, NULL, NULL, '$2y$10$feenVG9zCN1feVnvXRLBOu6kE43mDrpGTgwoVWfUJ3db6Y62VmkkO', NULL, '0', 'DEMAK', '1998-07-07', NULL, NULL),
(14, 'DA10741223', '-', NULL, 'PUTRI RINA SARI WULAN, S. Kom', '-', 2, 12, '-', NULL, 1, NULL, '2', 'BREBES', NULL, '204', NULL, NULL, NULL, NULL, '$2y$10$QJbj14Tm/7QdqyJafi9vzeJIhWIe4ZagYvmES1U80HlBcZ/9rYAyi', NULL, '0', 'BREBES', '1994-03-04', NULL, NULL),
(15, 'DA11540224', '-', NULL, 'RIZKI DWI KUSUMA', '-', 2, 16, '082136630110', NULL, 1, NULL, '1', 'Brebes', NULL, '205', NULL, NULL, NULL, NULL, '$2y$10$1spFOZuUAidv.aLOFaLEmOcnBNxuTUV3ZILuh4oihogFUD8fEe5kS', NULL, '0', 'Brebes', '2001-03-11', NULL, NULL),
(16, 'DA11720324', '-', NULL, 'FATHUROHMAN', '-', 2, 16, '08971571412', NULL, 1, NULL, '1', 'BREBES', NULL, '206', NULL, NULL, NULL, NULL, '$2y$10$..u8rIC0HR5A3uxlZFXIL.QdjQslZMd9v/1I52Ov119GrLu9DLSui', NULL, '0', 'BREBES', '2004-09-22', NULL, NULL),
(17, 'DA11730324', '-', NULL, 'SANJU MAULANA ISHAQ', '-', 2, 16, '085226426970', NULL, 1, NULL, '1', 'BREBES', NULL, '207', NULL, NULL, NULL, NULL, '$2y$10$uq/sCJAoR0XayXN8eUWPs.WIeRuufEn9/9hSdhO8C4XU5zHaQmmlS', NULL, '0', 'BREBES', '2004-07-09', NULL, NULL),
(18, 'DA11740324', '-', NULL, 'JAFAR SHODIQ', '-', 2, 16, '081212780657', NULL, 1, NULL, '1', 'BEKASI', NULL, '208', NULL, NULL, NULL, NULL, '$2y$10$YrczoNDwhn4fKRJtBt7.DezwxGgiQ/qAxYpwGaKHUd/MdkeNLkyDq', NULL, '0', 'BEKASI', '1988-07-30', NULL, NULL),
(19, 'DA11790324', '-', NULL, 'MOHAMMAD SYAICHU', '-', 2, 16, '089520184304', NULL, 1, NULL, '1', 'BREBES', NULL, '209', NULL, NULL, NULL, NULL, '$2y$10$4DIUlD5MQdmUjDWVvXdAh..ps4qVKnIDtyM75PA9qPWXfA3k1t8wG', NULL, '0', 'BREBES', '1985-02-02', NULL, NULL),
(20, 'DA11940424', '-', NULL, 'KHOFIFATUL FU\'ADAH, SE', '-', 2, 12, '08156528672', NULL, 1, NULL, '2', 'Bangka', NULL, '210', NULL, NULL, NULL, NULL, '$2y$10$RpGBDozyiIQjk9mRrPUR2eewXMmD4iaQCWg2hgnbbfNCy2MOSMKx2', NULL, '0', 'Bangka', '1999-08-28', NULL, NULL),
(21, 'DA11950424', '-', NULL, 'RYAN ANDRIYANTO', '-', 2, 16, '-', NULL, 1, NULL, '1', 'BREBES', NULL, '211', NULL, NULL, NULL, NULL, '$2y$10$2ey1cRgY6BCL0Sn1dooK1.WYe3xZdoWBafPzcd.4/e4zk4aWVz4Hm', NULL, '0', 'BREBES', '1991-04-08', NULL, NULL),
(22, 'DA11960424', '-', NULL, 'AHMAD ADJAT SUDRAJAT', '-', 2, 16, '085712303451', NULL, 1, NULL, '1', 'BREBES', NULL, '212', NULL, NULL, NULL, NULL, '$2y$10$GzCM1mzotlO/fN34slAoWe6axCNph3xcl7NZd/j34M4APOosXT8S2', NULL, '0', 'BREBES', '2004-06-19', NULL, NULL),
(23, 'DA11980524', '-', NULL, 'IIK IQOHMURTAKOH, S.Pd', '-', 2, 12, '081802873585', NULL, 1, NULL, '2', 'BREBES', NULL, '213', NULL, NULL, NULL, NULL, '$2y$10$aLOqEES76JzSvvaiS8ETEOZs.S3HZuN7T5Mw8Z4IdMA3WRvTUbvdm', NULL, '0', 'BREBES', '2001-08-08', NULL, NULL),
(24, 'DA00000003', '-', NULL, 'SIDIQ H', '-', 2, 16, '087834434973', NULL, 1, NULL, '1', 'BREBES', NULL, '214', NULL, NULL, NULL, NULL, '$2y$10$g55GHhAZIwQigxXwAqCFbOT.HeMrqUI1t9uX/I08JPB.5rsC6PZSy', NULL, '0', 'BREBES', '2016-11-28', NULL, NULL),
(25, 'DA00130209', '-', NULL, 'SINTA KOMALA DEWI, S.E', '-', 2, 13, '-', NULL, 1, NULL, '2', 'BREBES', NULL, '215', NULL, NULL, NULL, NULL, '$2y$10$noKQLFMzaXgHZTSezBLjE.vpfE8vEnuddFtflWBfX653FZzNxisYO', NULL, '0', 'BREBES', '1984-06-17', NULL, NULL),
(26, 'DA03331016', '-', NULL, 'HARI ADI NUGROHO, S.E', '-', 2, 13, '085641367668', NULL, 1, NULL, '1', 'BREBES', NULL, '216', NULL, NULL, NULL, NULL, '$2y$10$ph30GF1soSTaAmNFPYxq6uDeTTwhZNlb/7iKus1NbXOZVwA/vFaRO', NULL, '0', 'BREBES', '1986-05-16', NULL, NULL),
(27, 'DA03790317', '-', NULL, 'RETNO DWI UTAMI, S.Psi', '-', 2, 13, '089620867376', NULL, 1, NULL, '2', 'BREBES', NULL, '217', NULL, NULL, NULL, NULL, '$2y$10$Dx.L37OlI7mF1p.TPgnxU.BArpc/rSNu2K8MeEXq0WWXm8uBSKpDi', NULL, '0', 'BREBES', '1994-02-02', NULL, NULL),
(28, 'DA08291121', '-', NULL, 'CICIH ANITA, SPD', '-', 2, 13, '088232937258', NULL, 1, NULL, '2', 'BREBES', NULL, '218', NULL, NULL, NULL, NULL, '$2y$10$pRD644panrRoVR82ktIYPOzTffafg7QfkIeJlH2RfXk0wGAq1wLZC', NULL, '0', 'BREBES', '1997-06-24', NULL, NULL),
(29, 'DA01191113', '-', NULL, 'IKA KUSUMAWATI', '-', 2, 14, '-', NULL, 1, NULL, '2', 'BREBES', NULL, '219', NULL, NULL, NULL, NULL, '$2y$10$TdpmbNdAJxw4o3ORBIsxROUN16xv4DqfueMZxtU3aLOJMqT3y1uKS', NULL, '0', 'BREBES', '1987-10-19', NULL, NULL),
(30, 'DA01630514', '-', NULL, 'GALIH CANDRA PURWANI, S.E', '-', 2, 14, '087823811186', NULL, 1, NULL, '2', 'BREBES', NULL, '220', NULL, NULL, NULL, NULL, '$2y$10$XL9Xov5SuoefmLwWssTO8u2VB0J1ERkHWMVy09ifCDBbEqtuIdGo2', NULL, '0', 'BREBES', '1986-09-26', NULL, NULL),
(31, 'DA03930417', '-', NULL, 'YUYUN KURNIAWATI', '-', 2, 14, '083827461903', NULL, 1, NULL, '2', 'BREBES', NULL, '221', NULL, NULL, NULL, NULL, '$2y$10$HN/U7QZrvePU83rvCTEKYeb5dYqiMbxo845TAF5ykLydKcvuK6mWG', NULL, '0', 'BREBES', '1998-06-15', NULL, NULL),
(32, 'DA09090822', '-', NULL, 'MEISI IKLIMA NUR SOPWAN, S. AK', '-', 2, 14, '085875863936', NULL, 1, NULL, '2', 'BREBES', NULL, '222', NULL, NULL, NULL, NULL, '$2y$10$jY656FnSkviVRPcNO9aZO.GqW4mirdLp9bCaVWRIAtTI7SsD8zd9i', NULL, '0', 'BREBES', '1999-05-19', NULL, NULL),
(33, 'DA10330923', '-', NULL, 'RIZKI MEGA AGUSTIN, AMD. AK', '-', 2, 14, '083105694712', NULL, 1, NULL, '2', 'BREBES', NULL, '223', NULL, NULL, NULL, NULL, '$2y$10$JYQBX.KalRfaCBv/KvA.VueKOr/lplT7pnkz3Vj1msCSQXs/4QbTu', NULL, '0', 'BREBES', '2000-08-11', NULL, NULL),
(34, 'DA08490122', '-', NULL, 'DWI PUSPA AYU LESTARI', '-', 2, 14, '085869917322', NULL, 1, NULL, '2', 'BREBES', NULL, '224', NULL, NULL, NULL, NULL, '$2y$10$l55gavpfIL2kcGTNiuwFfOry6gUaqj2cJfveclJgCm5obnxyFvDnu', NULL, '0', 'BREBES', '2003-01-29', NULL, NULL),
(35, 'DA08510222', '-', NULL, 'INTAN RISDA AURELIA', '-', 2, 14, '088239847043', NULL, 1, NULL, '2', 'BREBES', NULL, '225', NULL, NULL, NULL, NULL, '$2y$10$QBrmcwl4ixd/dR33SAkYTOJKeovtYqgngthD2rvWDU58H3Cv2kqIu', NULL, '0', 'BREBES', '2001-08-14', NULL, NULL),
(36, 'DA09411022', '-', NULL, 'RENI APRIANI', '-', 2, 14, '083899504423', NULL, 1, NULL, '2', 'BREBES', NULL, '226', NULL, NULL, NULL, NULL, '$2y$10$EaOc6zwsuxBYp0TmfXeOf.IDt.COvuIs6UvCMO/J5kxXN2dXSeilK', NULL, '0', 'BREBES', '1999-04-05', NULL, NULL),
(37, 'DA09541222', '-', NULL, 'NUR AFNI INDRIANI', '-', 2, 14, '085640315450', NULL, 1, NULL, '2', 'BREBES', NULL, '227', NULL, NULL, NULL, NULL, '$2y$10$Qp5byZULuorbXx4mUcoIw.BYVK0gV5Wu8AXvINxMz6kCIIgp0O.De', NULL, '0', 'BREBES', '2002-08-07', NULL, NULL),
(38, 'DA09770323', '-', NULL, 'CUCU WIDIANINGASIH', '-', 2, 14, '081911552415', NULL, 1, NULL, '2', 'BREBES', NULL, '228', NULL, NULL, NULL, NULL, '$2y$10$uEEALhqKqY7zFIWJHjv2BOLcL5kwQWP2i.Q3G0ZFSUPlEbVwuATsu', NULL, '0', 'BREBES', '1999-07-27', NULL, NULL),
(39, 'DA09870523', '-', NULL, 'ALITIA SUWANDI', '-', 2, 14, '087869190026', NULL, 1, NULL, '2', 'BREBES', NULL, '229', NULL, NULL, NULL, NULL, '$2y$10$dbUBBOwELY0pBvZTi7OPOetznHWKzucalyoPJ7CepNzMHoiibeexS', NULL, '0', 'BREBES', '2003-09-04', NULL, NULL),
(40, 'DA11640224', '-', NULL, 'TASYA AGRA PARISTUTA', '-', 2, 14, '083842419624', NULL, 1, NULL, '2', 'BREBES', NULL, '230', NULL, NULL, NULL, NULL, '$2y$10$M19ywCXCKw0x0VRWNF2CauiyZ9a685ZPeQ6ZktbiQ./Ie1OBnzbWq', NULL, '0', 'BREBES', '2001-08-29', NULL, NULL),
(41, 'DA11880424', '-', NULL, 'SISKA HANDAYANI', '-', 2, 14, '0882007704945', NULL, 1, NULL, '2', 'BREBES', NULL, '231', NULL, NULL, NULL, NULL, '$2y$10$xLtugMtkHQWrrPSmxWkgpOI865FrCnF5HeDkaiqZbBV8Yty20Lzl.', NULL, '0', 'BREBES', '2001-09-14', NULL, NULL),
(42, 'DA12020524', '-', NULL, 'ANA MAULIDA', '-', 2, 14, '082226515235', NULL, 1, NULL, '2', 'Surakarta', NULL, '232', NULL, NULL, NULL, NULL, '$2y$10$tQZKYoo.UpBCwDK2We/hwOCCRHPa3imaMkUiozl9vxw67HsjCCllK', NULL, '0', 'Surakarta', '2005-12-22', NULL, NULL),
(43, 'DA05650918', '-', NULL, 'ANISA PUSPITA DEWI', '-', 2, 15, '081542138959', NULL, 1, NULL, '2', 'BREBES', NULL, '233', NULL, NULL, NULL, NULL, '$2y$10$MBCjnCrY5HHxiqawjLmRxeZ72c5k35OiAMvB09guOk6UbDNjVmx76', NULL, '0', 'BREBES', '1999-11-22', NULL, NULL),
(44, 'DA06651119', '-', NULL, 'AMELIA SALSABILA', '-', 2, 15, '081320301963', NULL, 1, NULL, '2', 'BREBES', NULL, '234', NULL, NULL, NULL, NULL, '$2y$10$6DXXFQJn9mtHHbWKRNHuuu3d4Eh4A0GjpAJOsNa4qrRl13pcjQnsu', NULL, '0', 'BREBES', '1999-03-09', NULL, NULL),
(45, 'DA08110821', '-', NULL, 'NURFITRI SULISTIAWATI', '-', 2, 15, '083861191420', NULL, 1, NULL, '2', 'BREBES', NULL, '235', NULL, NULL, NULL, NULL, '$2y$10$jSWTEc/ksqwmQw.GWTpKx..WUjD/QPOw3WIbUqRgZQZ2MVhydfCWW', NULL, '0', 'BREBES', '2001-12-17', NULL, NULL),
(46, 'DA08730322', '-', NULL, 'FAJRIYANTI FA\'IQ', '-', 2, 15, '081391223520', NULL, 1, NULL, '2', 'BREBES', NULL, '236', NULL, NULL, NULL, NULL, '$2y$10$SpS6qJnIA579kK09JbgNC.sPBYuUqRl9fSqSutdk3khGTEWWdkm9y', NULL, '0', 'BREBES', '2000-01-15', NULL, NULL),
(47, 'DA08810422', '-', NULL, 'MIA AGUSTIN', '-', 2, 15, '087830263007', NULL, 1, NULL, '2', 'BREBES', NULL, '237', NULL, NULL, NULL, NULL, '$2y$10$wdiqg8Bf3tg3Mmb7eSW7zeaVMmxPqyrZJ.JEp6JOtBvbZScTSV2se', NULL, '0', 'BREBES', '1995-08-01', NULL, NULL),
(48, 'DA08960622', '-', NULL, 'WINDI HASTUTI', '-', 2, 15, '082213666448', NULL, 1, NULL, '2', 'BREBES', NULL, '238', NULL, NULL, NULL, NULL, '$2y$10$KNGBNK7Tz/FQyojcsQ1LLuLg6HBOreHh6VLdeI7Bpc5d9ZpyW.cjG', NULL, '0', 'BREBES', '1997-08-09', NULL, NULL),
(49, 'DA09281022', '-', NULL, 'TAZKIATUN NAFISAH', '-', 2, 15, '089638805533', NULL, 1, NULL, '2', 'BREBES', NULL, '239', NULL, NULL, NULL, NULL, '$2y$10$BhjEcmD7OTGOGuFbTtLccO7F/JRz46LyjyC2vxM3GLvtUMdOIJ9pC', NULL, '0', 'BREBES', '1999-02-03', NULL, NULL),
(50, 'DA09620123', '-', NULL, 'AINUN AMALIA ULFAH', '-', 2, 15, '083827461148', NULL, 1, NULL, '2', 'BREBES', NULL, '240', NULL, NULL, NULL, NULL, '$2y$10$j1NBDfgTiDW.3evm89JPsOzSQkcnLDilvKO4CXGNX18IKagUNZrmm', NULL, '0', 'BREBES', '2001-11-14', NULL, NULL),
(51, 'DA10811223', '-', NULL, 'MAR\'ATUN NISA', '-', 2, 15, '082213506624', NULL, 1, NULL, '2', 'BREBES', NULL, '241', NULL, NULL, NULL, NULL, '$2y$10$8OfyuY3sSrygTF747AHt4u6CA5Ga9PLazbnVO5zmin3RtT.diQMcK', NULL, '0', 'BREBES', '1999-06-25', NULL, NULL),
(52, 'DA10911223', '-', NULL, 'GITA WULANDARI, Ssi', '-', 2, 15, '085229030317', NULL, 1, NULL, '2', 'BREBES', NULL, '242', NULL, NULL, NULL, NULL, '$2y$10$b42DcBJlKk8XZA6KHxUxJeYFfsanO3v63nCaLMMaY7p//TZWlHXie', NULL, '0', 'BREBES', '1999-07-24', NULL, NULL),
(53, 'DA10950124', '-', NULL, 'ADINDA ELSA MARINI', '-', 2, 15, '087739850648', NULL, 1, NULL, '2', 'SUKOHARJO', NULL, '243', NULL, NULL, NULL, NULL, '$2y$10$jSFa0xjl6GumtkkNWpPKDuMda7/bygU4rHjH7silQ42ydxKkCbxdy', NULL, '0', 'SUKOHARJO', '2002-08-20', NULL, NULL),
(54, 'DA11180124', '-', NULL, 'FAUZYAH ISLAMI, S.Gz', '-', 2, 15, '088220057299', NULL, 1, NULL, '2', 'BREBES', NULL, '244', NULL, NULL, NULL, NULL, '$2y$10$KBZSq.lTFrmViqqOfOrvaepwFjVBnfmUBRy4rTpPfOq8I91WpD/iK', NULL, '0', 'BREBES', '2000-11-12', NULL, NULL),
(55, 'DA11770324', '-', NULL, 'MUFLIHATUN NAJMIA, S.Pi', '-', 2, 15, '083127982925', NULL, 1, NULL, '2', 'BREBES', NULL, '245', NULL, NULL, NULL, NULL, '$2y$10$N1ay/SRKIJG0iI.oskPZTuDbOGhd5UN4QkiAaQvo19wyE9Ye75uD.', NULL, '0', 'BREBES', '1999-01-28', NULL, NULL),
(56, 'DA12030524', '-', NULL, 'LAURA ZAHRA ANDHIKA', '-', 2, 15, '-', NULL, 1, NULL, '2', 'BREBES', NULL, '246', NULL, NULL, NULL, NULL, '$2y$10$heZG8ULyN4OF7SRjeAwmHOxRO97V7QJmLrLozDG3ZLnEqu4NTYNhS', NULL, '0', 'BREBES', '2007-03-21', NULL, NULL),
(57, 'DA01920115', '-', NULL, 'FITRI APRILALITA, Amd.Far', '-', 2, 15, '085642238785', NULL, 1, NULL, '2', 'BREBES', NULL, '247', NULL, NULL, NULL, NULL, '$2y$10$ECX4f8g7GBtIDfAnxSknweKlIg.IDcAQzpPyZy64PiGdkrp6B3T72', NULL, '0', 'BREBES', '1992-04-05', NULL, NULL),
(58, 'DA02040215', '-', NULL, 'SRI MULYATI', '-', 2, 15, '085774800155', NULL, 1, NULL, '2', 'BREBES', NULL, '248', NULL, NULL, NULL, NULL, '$2y$10$rDhtKdwauHiyS.GVulUgD.w8WXzOcKDkpWKXUcktu5RX7hluMWJVu', NULL, '0', 'BREBES', '1993-07-15', NULL, NULL),
(59, 'DA04960218', '-', NULL, 'TRI LAILIYANA SYA\'BANI AZMY, Amd.Farm', '-', 2, 15, '-', NULL, 1, NULL, '2', 'SEMARANG', NULL, '249', NULL, NULL, NULL, NULL, '$2y$10$a8qo.w2xoHgNQm4N7J2FjOFWX/dKbPx8m3p6JZyF8LOf4MT/ueKfu', NULL, '0', 'SEMARANG', '1996-12-17', NULL, NULL),
(60, 'DA05470718', '-', NULL, 'SALSA BILALATRI JANUARITA', '-', 2, 15, '089605998943', NULL, 1, NULL, '2', 'BREBES', NULL, '250', NULL, NULL, NULL, NULL, '$2y$10$IbLLQb.AKsV/.5/Z/lzTVueBk.jAfzm6fWXr/86yO36M9Av1MHjA.', NULL, '0', 'BREBES', '2000-01-18', NULL, NULL),
(61, 'DA06130319', '-', NULL, 'KONAAH, Amd. Far', '-', 2, 15, '083861160724', NULL, 1, NULL, '2', 'BREBES', NULL, '251', NULL, NULL, NULL, NULL, '$2y$10$ik0kftwNPcBh.pIzS1bJmejTHheZ/kMB6hOnRjgqZS8QZbRl8rq1W', NULL, '0', 'BREBES', '1996-04-07', NULL, NULL),
(62, 'DA07010420', '-', NULL, 'AMELIA SUCIAWATI, S. Farm', '-', 2, 15, '085789106213', NULL, 1, NULL, '2', 'BREBES', NULL, '252', NULL, NULL, NULL, NULL, '$2y$10$..jY/qT3u1ce0Tm0Qe7bduEaKlUUcc.ZWU4m7OYydIykgni2cT94e', NULL, '0', 'BREBES', '1997-10-16', NULL, NULL),
(63, 'DA07680221', '-', NULL, 'MOH. IRKHAM BAEHAQI, Amd. Farm', '-', 2, 15, '0895348519862', NULL, 1, NULL, '1', 'Brebes', NULL, '253', NULL, NULL, NULL, NULL, '$2y$10$UC8sZEBajqmJrfehUYVVCuXgYePwzLr0Rl06drwFTeSp7t03.S0EG', NULL, '0', 'Brebes', '1996-07-18', NULL, NULL),
(64, 'DA08281121', '-', NULL, 'TINA MELIANA,Amd.Farm', '-', 2, 15, '085229328678', NULL, 1, NULL, '2', 'BREBES', NULL, '254', NULL, NULL, NULL, NULL, '$2y$10$elVlECuZdxwaL7atf82pIOqqE39EFxEMvJf5Qk2bq9WN8Uq54ckEi', NULL, '0', 'BREBES', '1999-10-10', NULL, NULL),
(65, 'DA08460122', '-', NULL, 'RIZKI MULYANI, Amd.Farm', '-', 2, 15, '08895157812', NULL, 1, NULL, '2', 'TEGAL', NULL, '255', NULL, NULL, NULL, NULL, '$2y$10$Yd1hwfcWrgTeuO/Qt0uwP.TA2QaUn.HCeZcJ.J92r72rnK6E1Bt9i', NULL, '0', 'TEGAL', '1994-10-01', NULL, NULL),
(66, 'DA08550222', '-', NULL, 'INTAN AMALIA, AMD. FARM', '-', 2, 15, '089631128406', NULL, 1, NULL, '2', 'TEGAL', NULL, '256', NULL, NULL, NULL, NULL, '$2y$10$O9wShGb9MUeAHreFZOOpd.b7gCI.qxNVXehJkzIyu27g/mPFAB/ce', NULL, '0', 'TEGAL', '2000-04-04', NULL, NULL),
(67, 'DA09840523', '-', NULL, 'HAYATUL MUNAJAH', '-', 2, 15, '083106402401', NULL, 1, NULL, '2', 'BREBES', NULL, '257', NULL, NULL, NULL, NULL, '$2y$10$aiuuoPyMplfOv.jGTOD18eTVnkA5yx5hT3mfuadvbsWWLibU9dQDC', NULL, '0', 'BREBES', '1997-10-08', NULL, NULL),
(68, 'DA09850523', '-', NULL, 'HAPSARI DWI INDAH MULIANDARI, Amd. Farm', '-', 2, 15, '-', NULL, 1, NULL, '2', 'SIGARA GARA', NULL, '258', NULL, NULL, NULL, NULL, '$2y$10$LFOO0DYkYB.5bz7WoPbJp.H1NaEEc2c5GXnh/gVVkdgWqyYGXZ.Sm', NULL, '0', 'SIGARA GARA', '2000-01-20', NULL, NULL),
(69, 'DA10200923', '-', NULL, 'AFIFUDIN, AMD. FARM', '-', 2, 15, '-', NULL, 1, NULL, '2', 'BREBES', NULL, '259', NULL, NULL, NULL, NULL, '$2y$10$M2IgYXHyRmzaEUfGj4gj/OuA3NRdHhvNVm45Rt5KRetWeRxcsThGS', NULL, '0', 'BREBES', '1999-09-25', NULL, NULL),
(70, 'DA10441023', '-', NULL, 'ILMI AULIA.A.Md.Farm', '-', 2, 15, '087733444512', NULL, 1, NULL, '2', 'BREBES', NULL, '260', NULL, NULL, NULL, NULL, '$2y$10$YLQiHaKsiaVOHLePuy7vDO.vtvzJo9T3dazeXVHwUCAl/GGfm9S2y', NULL, '0', 'BREBES', '2002-03-10', NULL, NULL),
(71, 'DA10451023', '-', NULL, 'SINTA PARTIWI,S.FARM', '-', 2, 15, '085326540050', NULL, 1, NULL, '2', 'BREBES', NULL, '261', NULL, NULL, NULL, NULL, '$2y$10$1VWC26NYP.zY6C/5S3usK.pLiOY2t3MZtOKL.W2tO.unhnMf4Prcu', NULL, '0', 'BREBES', '2001-05-03', NULL, NULL),
(72, 'DA10551023', '-', NULL, 'IBNU SOBANA, AMD.FARM', '-', 2, 15, '81328725223', NULL, 1, NULL, '1', 'BREBES', NULL, '262', NULL, NULL, NULL, NULL, '$2y$10$D0gJeuixZb89WtZEWg4vz.JGbzj1/tRx61U3kRF3TTZNFR3JTbHpO', NULL, '0', 'BREBES', '2002-04-04', NULL, NULL),
(73, 'DA10691123', '-', NULL, 'LUQYANA ZULFA PUTRI, S. Far., Apt', '-', 2, 15, '082224135668', NULL, 1, NULL, '2', 'BREBES', NULL, '263', NULL, NULL, NULL, NULL, '$2y$10$xvNY0pqq4cW/sxebTktKU.KB5XZUlB2O.SGMsNfcdkSq.wDp/zZYa', NULL, '0', 'BREBES', '1999-03-01', NULL, NULL),
(74, 'DA11420224', '-', NULL, 'KARMILA', '-', 2, 15, '085729868687', NULL, 1, NULL, '2', 'BREBES', NULL, '264', NULL, NULL, NULL, NULL, '$2y$10$7wXJILztq/QKW19VxDv4r.qe5OxFe0ZRit.fbUoYvzfQB4uU/v1pO', NULL, '0', 'BREBES', '2000-11-28', NULL, NULL),
(75, 'DA11430224', '-', NULL, 'FINKAN DWI MARTIANI', '-', 2, 15, '083822839093', NULL, 1, NULL, '2', 'BREBES', NULL, '265', NULL, NULL, NULL, NULL, '$2y$10$BJCV3PoqdBzSzzWSxztCX.DlwltepjWSYD4aPCBujmTCISI7GurFS', NULL, '0', 'BREBES', '2005-03-01', NULL, NULL),
(76, 'DA11460224', '-', NULL, 'IKAH ATIKAH, S. Farm', '-', 2, 15, '085726380992', NULL, 1, NULL, '2', 'BREBES', NULL, '266', NULL, NULL, NULL, NULL, '$2y$10$541dsMfVurO4LPiSbUQaXeB4ks2wgTxcn3AFjhTrVILcqXIAwHoL2', NULL, '0', 'BREBES', '1999-12-21', NULL, NULL),
(77, 'DA11470224', '-', NULL, 'WIAM, A.Md. Farm', '-', 2, 15, '088808296759', NULL, 1, NULL, '2', 'BREBES', NULL, '267', NULL, NULL, NULL, NULL, '$2y$10$G4atmsC.OZiuESlNvCgRr.3SXIAM3ch3F1w.sfUzoP626qrdP8u6W', NULL, '0', 'BREBES', '1994-02-19', NULL, NULL),
(78, 'DA11550224', '-', NULL, 'ARDIANTO, A.Md. Far', '-', 2, 15, '081215553937', NULL, 1, NULL, '1', 'BREBES', NULL, '268', NULL, NULL, NULL, NULL, '$2y$10$QPdWZP5GheiWduUk0/GEZOsyMmwKSVdiR4CCH345XMCha.NZvqklC', NULL, '0', 'BREBES', '2002-05-10', NULL, NULL),
(79, 'DA11690324', '-', NULL, 'ALYA NURUL AZIZAH, A.MD.Farm', '-', 2, 15, '083156699592', NULL, 1, NULL, '2', 'BREBES', NULL, '269', NULL, NULL, NULL, NULL, '$2y$10$1KTM8sNKlAEwyrSzaXYlEOlmPi8CvEQnzqChVj7s72R11hXUFDWAy', NULL, '0', 'BREBES', '2002-07-13', NULL, NULL),
(80, 'DA11970524', '-', NULL, 'ENDAH PRAMUDITA, A.Md. Farm', '-', 2, 15, '085742992425', NULL, 1, NULL, '2', 'BREBES', NULL, '270', NULL, NULL, NULL, NULL, '$2y$10$EGKMrox.IBU.PNOpmbKADuix./tWmSTwX0k1.MQIeex6tvHh24epi', NULL, '0', 'BREBES', '1997-07-29', NULL, NULL),
(81, 'DA00230908', '-', NULL, 'RATNA PURNAMA LOSARI', '-', 2, 15, '083832741777', NULL, 1, NULL, '2', 'BREBES', NULL, '271', NULL, NULL, NULL, NULL, '$2y$10$MDcGyL9NVM2/6LfZTEIkee.xawLrcezO9kj2xV.72FRCu6R9.7Hua', NULL, '0', 'BREBES', '1987-05-08', NULL, NULL),
(82, 'DA01401012', '-', NULL, 'MAELY MA\'RIFAH', '-', 2, 15, '085707955113', NULL, 1, NULL, '2', 'BREBES', NULL, '272', NULL, NULL, NULL, NULL, '$2y$10$wo0Gd1DHcDrhx5C7ooCEf.NxCx5FSK/sJyhuxgWyKOk6MlCxke3UK', NULL, '0', 'BREBES', '1991-05-15', NULL, NULL),
(83, 'DA03230916', '-', NULL, 'IKA FITRIA', '-', 2, 15, '0895636141555', NULL, 1, NULL, '2', 'CIREBON', NULL, '273', NULL, NULL, NULL, NULL, '$2y$10$RuHxwY3Ojvp6yLMKHVUzyelpUYxzeg4MinRkbVpn1G3kggtoCzfUm', NULL, '0', 'CIREBON', '1992-10-04', NULL, NULL),
(84, 'DA06551019', '-', NULL, 'IDA NURLAELA', '-', 2, 15, '-', NULL, 1, NULL, '2', 'TEGAL', NULL, '274', NULL, NULL, NULL, NULL, '$2y$10$btNFnoUWf6LBW1U0vt8iqO0ynA1CTCRUkpM5OPwLY0NgbyRJEcTY6', NULL, '0', 'TEGAL', '1990-02-23', NULL, NULL),
(85, 'DA07471220', '-', NULL, 'CITRA NURULLITA', '-', 2, 15, '087802304471', NULL, 1, NULL, '2', 'BREBES', NULL, '275', NULL, NULL, NULL, NULL, '$2y$10$9ONRU8ELdAK01iPzgCSiR.3r9KTHBie4e3eLLys5mOw1P/fw/SnsC', NULL, '0', 'BREBES', '2000-05-02', NULL, NULL),
(86, 'DA08780422', '-', NULL, 'AFIFAH', '-', 2, 15, '0895421980874', NULL, 1, NULL, '2', 'BREBES', NULL, '276', NULL, NULL, NULL, NULL, '$2y$10$0Z5XJQDZniDWL4OC4c/cxOuX.voZQsq/ggd5qb9CpKAeN/ssdW1N.', NULL, '0', 'BREBES', '1996-01-29', NULL, NULL),
(87, 'DA08790422', '-', NULL, 'RITA DARMAYANTI', '-', 2, 15, '0823-2865-4546', NULL, 1, NULL, '2', 'TEGAL', NULL, '277', NULL, NULL, NULL, NULL, '$2y$10$JyeHr2sGjjeQw080ZQ3ZxuQQMTB2HAjJCNKruaBDAxiPcslumAFo.', NULL, '0', 'TEGAL', '1997-09-29', NULL, NULL),
(88, 'DA09371022', '-', NULL, 'WIDI YULIANTI', '-', 2, 15, '085742597111', NULL, 1, NULL, '2', 'BREBES', NULL, '278', NULL, NULL, NULL, NULL, '$2y$10$CLosB0f3visbYsHb.PcMfO29rUk3fjp9ShQXWaKNjoYlyOQq5e8Ym', NULL, '0', 'BREBES', '1998-12-27', NULL, NULL),
(89, 'DA09481122', '-', NULL, 'YOFITA EKA RIZKIYANTI', '-', 2, 15, '085713438608', NULL, 1, NULL, '2', 'BREBES', NULL, '279', NULL, NULL, NULL, NULL, '$2y$10$eVbBYTm2/OBsBxOaH1wnzutb0EtiqJuUYHTy.RiKE72y.N.15J/GO', NULL, '0', 'BREBES', '1989-08-29', NULL, NULL),
(90, 'DA09950523', '-', NULL, 'SOPHIATUL AMANAH', '-', 2, 15, '-', NULL, 1, NULL, '2', 'BREBES', NULL, '280', NULL, NULL, NULL, NULL, '$2y$10$Jz3PcA4Hd7IdTmxoLYo5BuOHzRQPg3PCBySqEU93dq.ePePPuzQE2', NULL, '0', 'BREBES', '2006-01-12', NULL, NULL),
(91, 'DA10090723', '-', NULL, 'NUR HALIZAH', '-', 2, 15, '-', NULL, 1, NULL, '2', 'TEGAL', NULL, '281', NULL, NULL, NULL, NULL, '$2y$10$tYHtDBKnrBOa/HEDLIsJleODCCxjlleldZEyq8IDr1.YJ7JP4HqFC', NULL, '0', 'TEGAL', '2004-01-19', NULL, NULL),
(92, 'DA10170823', '-', NULL, 'LULU ASRI RUKMANDA, S.Gz', '-', 2, 15, '087893514792', NULL, 1, NULL, '2', 'BREBES', NULL, '282', NULL, NULL, NULL, NULL, '$2y$10$Boq9cfZCAI.5LEXEcAckR.EPZOIswRku.zPMK.o6/aWJJnEidx08O', NULL, '0', 'BREBES', '1997-10-19', NULL, NULL),
(93, 'DA10180823', '-', NULL, 'NADYA FATWA', '-', 2, 15, '085868260576', NULL, 1, NULL, '2', 'BANJARNEGARA', NULL, '283', NULL, NULL, NULL, NULL, '$2y$10$6JiL5v6s76ree6uPcU4QDe17E8/iwZTiXZijAyhMKSRi79QoUbdcW', NULL, '0', 'BANJARNEGARA', '2005-05-23', NULL, NULL),
(94, 'DA10471023', '-', NULL, 'FAJAR NUR CAHYA', '-', 2, 15, '085786263362', NULL, 1, NULL, '1', 'BREBES', NULL, '284', NULL, NULL, NULL, NULL, '$2y$10$Vw/Lbzk7ir19mFW7TxMuGumwFh4OZExU1ceABcFb38RQ20ynC2EMm', NULL, '0', 'BREBES', '2003-03-04', NULL, NULL),
(95, 'DA10481023', '-', NULL, 'BINTANG RIYAN MAULANA', '-', 2, 15, '081969852010', NULL, 1, NULL, '1', 'BREBES', NULL, '285', NULL, NULL, NULL, NULL, '$2y$10$RC4Zb0Ky9.tIQe3C1lVpX.Il.X1nWskxBNtp/9Po4UpH/SaHCRDKC', NULL, '0', 'BREBES', '2003-12-08', NULL, NULL),
(96, 'DA10491023', '-', NULL, 'RINDI ANTIKA', '-', 2, 15, '-', NULL, 1, NULL, '2', 'BREBES', NULL, '286', NULL, NULL, NULL, NULL, '$2y$10$9qQblom8AYaA2CPQ.6e6u.LFVGGb1svq5so8rXWWrvHITAXKb.kL.', NULL, '0', 'BREBES', '2005-02-21', NULL, NULL),
(97, 'DA11030124', '-', NULL, 'SOFIATUN AHNIA, S. Gz', '-', 2, 15, '083807248020', NULL, 1, NULL, '2', 'BREBES', NULL, '287', NULL, NULL, NULL, NULL, '$2y$10$EvJDU4StCdBgAapyEQbgF.GuabtTebojp5eWl.JZ9.9OGdnGjvXU6', NULL, '0', 'BREBES', '1998-10-07', NULL, NULL),
(98, 'DA11280124', '-', NULL, 'ENI WINARNI', '-', 2, 15, '085891121126', NULL, 1, NULL, '2', 'BREBES', NULL, '288', NULL, NULL, NULL, NULL, '$2y$10$/jebkHrd/kHy.34Z6YuxsOxnRQ2RqJs1rjGQFPc/Vh3ccx47ynr9O', NULL, '0', 'BREBES', '1992-05-02', NULL, NULL),
(99, 'DA11320224', '-', NULL, 'DIDIN KHAERUN YAHYA', '-', 2, 15, '087730366427', NULL, 1, NULL, '1', 'BREBES', NULL, '289', NULL, NULL, NULL, NULL, '$2y$10$z12nL02Sg0JNhqXi3r0uBOFfAm3gVdn3c0bWjIz8DJSyPD/ibHnaG', NULL, '0', 'BREBES', '2004-04-08', NULL, NULL),
(100, 'DA11330224', '-', NULL, 'AJI CAHYA NUGRAHA', '-', 2, 15, '085956283410', NULL, 1, NULL, '1', 'CIAMIS', NULL, '290', NULL, NULL, NULL, NULL, '$2y$10$P1/0VwLodBDCOo57rWtjYuyM.SLliGM.1Br.MaB2VICQAiINgVxcm', NULL, '0', 'CIAMIS', '2001-01-23', NULL, NULL),
(101, 'DA11450224', '-', NULL, 'AJENG BAYUNG NASTITI', '-', 2, 15, '082137071952', NULL, 1, NULL, '2', 'BREBES', NULL, '291', NULL, NULL, NULL, NULL, '$2y$10$UnVan8P3Er/TK7vwyr5Rw.f4mQPZ1fogCf9ubNeXJ7uSToU17QkTm', NULL, '0', 'BREBES', '2005-03-01', NULL, NULL),
(102, 'DA11530224', '-', NULL, 'ANGGUN NOPITA', '-', 2, 15, '085842690539', NULL, 1, NULL, '2', 'BREBES', NULL, '292', NULL, NULL, NULL, NULL, '$2y$10$IsEr5lqcLuk7g6pvPFAZ1.bqcjLYasoeRyOLxLpFRbgS9xD0CYssq', NULL, '0', 'BREBES', '1998-11-14', NULL, NULL),
(103, 'DA06180419', '-', NULL, 'NUR AENI', '-', 2, 15, '-', NULL, 1, NULL, '2', 'TEMANGGUNG', NULL, '293', NULL, NULL, NULL, NULL, '$2y$10$fUNr3/LY/awe/esPFmTKFuQJegBYiC8aP4KlblaT..789aeelSQtG', NULL, '0', 'TEMANGGUNG', '1998-08-25', NULL, NULL),
(104, 'DA06190419', '-', NULL, 'CYINTIA  PEBRIYANI, A.Md. Kes', '-', 2, 15, '087824169957', NULL, 1, NULL, '2', 'BREBES', NULL, '294', NULL, NULL, NULL, NULL, '$2y$10$Xf28X3bCLclECDCSfA3pteLKJr778USPcTchMqURDAZ9Ef2/OwxSa', NULL, '0', 'BREBES', '2000-02-15', NULL, NULL),
(105, 'DA06230519', '-', NULL, 'ELY FERAWATI, A.Md.AK', '-', 2, 15, '081802113230', NULL, 1, NULL, '2', 'BREBES', NULL, '295', NULL, NULL, NULL, NULL, '$2y$10$wTnZdB16HyTQxH/WAkuz8.Ehrx1G5TRm2bQN0KqlEl2tyYGm6ksS2', NULL, '0', 'BREBES', '1997-04-08', NULL, NULL),
(106, 'DA08090721', '-', NULL, 'SUSI AMELIA OKTAVIANI, Amd. Kes', '-', 2, 15, '082328198880', NULL, 1, NULL, '2', 'TEGAL', NULL, '296', NULL, NULL, NULL, NULL, '$2y$10$eQGa4Xu1.9YfiDaTtW5zuey1ni7z58Md4iTXpVCJglOT8f417t7cG', NULL, '0', 'TEGAL', '1999-10-07', NULL, NULL),
(107, 'DA08100721', '-', NULL, 'RAHMAH, Amd. Kes', '-', 2, 15, '085225770852', NULL, 1, NULL, '2', 'BREBES', NULL, '297', NULL, NULL, NULL, NULL, '$2y$10$dv08Z7W1OwNTQ0Mq177TCOnHCj/rTE4WYSXbNTvVtV05qWqvYK8/m', NULL, '0', 'BREBES', '1998-05-03', NULL, NULL),
(108, 'DA08361221', '-', NULL, 'SEPTIANA INDAH PRIHATIN, Amd. Kes', '-', 2, 15, '083839304221', NULL, 1, NULL, '2', 'BREBES', NULL, '298', NULL, NULL, NULL, NULL, '$2y$10$v8y90d2iy4.aAq.OZUwp9u7IG3LJVs1Z6mqxQrHvG/fRkYQ1UWDjm', NULL, '0', 'BREBES', '2000-09-23', NULL, NULL),
(109, 'DA09421022', '-', NULL, 'YUNI RIZQIYANA, AMD. KES', '-', 2, 15, '081802860686', NULL, 1, NULL, '2', 'BREBES', NULL, '299', NULL, NULL, NULL, NULL, '$2y$10$r/ypIniS.mYj22jJW0j9N.9OtGSPj5zX8hMCyB.4iqG3jDk/lzdc.', NULL, '0', 'BREBES', '2000-06-03', NULL, NULL),
(110, 'DA10411023', '-', NULL, 'SALSABILA ANINDYA GALELA SUSANTOSA, A.MD.KES', '-', 2, 15, '083823551365', NULL, 1, NULL, '2', 'BREBES', NULL, '300', NULL, NULL, NULL, NULL, '$2y$10$0jTzzux8nhKtwbFs7ma4TOzbqHHObicneQeP54iPMB47NIlgcD7re', NULL, '0', 'BREBES', '2000-09-28', NULL, NULL),
(111, 'DA10651123', '-', NULL, 'BUDIYANTO, Amd. AK', '-', 2, 15, '088214864987', NULL, 1, NULL, '1', 'BREBES', NULL, '301', NULL, NULL, NULL, NULL, '$2y$10$kvlCMdR2w1c/1UgrHBcFKueys3HenQCznOINm9j8jd7bUSJkeq8L6', NULL, '0', 'BREBES', '1993-11-05', NULL, NULL),
(112, 'DA10901223', '-', NULL, 'MUYA RAHMAWATI, A.Md. Kes', '-', 2, 15, '-', NULL, 1, NULL, '2', 'BREBES', NULL, '302', NULL, NULL, NULL, NULL, '$2y$10$9F9MBzFQFGUKqkkBpFz.verzcQ/6Cu6YLYt.oKwdTmefnZHsjbRoO', NULL, '0', 'BREBES', '2001-06-04', NULL, NULL),
(113, 'DA10980124', '-', NULL, 'TIARA APRELIA, A.Md. Kes', '-', 2, 15, '-', NULL, 1, NULL, '2', 'BREBES', NULL, '303', NULL, NULL, NULL, NULL, '$2y$10$N5kvn0n7fe1lpd37ovC8beXf1j6QrRhP1Usoym1tsht0r/BpROg02', NULL, '0', 'BREBES', '2002-04-10', NULL, NULL),
(114, 'DA00530908', '-', NULL, 'SUTISNO, S.T', '-', 2, 15, '81903685443', NULL, 1, NULL, '1', 'BREBES', NULL, '304', NULL, NULL, NULL, NULL, '$2y$10$4bsdR8S6fPK3ogrkqGUA.u5lcgQy8qF5KbU3sObH1t0Q5CkNm3T6a', NULL, '0', 'BREBES', '1980-02-16', NULL, NULL),
(115, 'DA03040716', '-', NULL, 'TITI NURHAYATI', '-', 2, 15, '085786783420', NULL, 1, NULL, '2', 'BREBES', NULL, '305', NULL, NULL, NULL, NULL, '$2y$10$SoXYVNA01B5y4QxdImJ3sOH9rNWGNgAJMYjIin72Smwag2nNBvcjW', NULL, '0', 'BREBES', '1998-02-04', NULL, NULL),
(116, 'DA05080318', '-', NULL, 'ADY FARDIAN', '-', 2, 15, '085863981727', NULL, 1, NULL, '1', 'CIREBON', NULL, '306', NULL, NULL, NULL, NULL, '$2y$10$pwkRr2ppmuuBf6PYsnCu/OGz8Drrmvxy.C7pfMC8QmBBAItsGSv1C', NULL, '0', 'CIREBON', '1985-11-12', NULL, NULL),
(117, 'DA07150620', '-', NULL, 'ANISA FATHIYAH', '-', 2, 15, '087871349062', NULL, 1, NULL, '2', 'BREBES', NULL, '307', NULL, NULL, NULL, NULL, '$2y$10$jv1ahY1w4LsYHOB5hXrb4O.KYOXfaLLFrdbTgKjaq0f2cOYtnVFJC', NULL, '0', 'BREBES', '2002-06-07', NULL, NULL),
(118, 'DA08040621', '-', NULL, 'RHEZA ALIFA HIDAYAT, Amd. Kep', '-', 2, 15, '085786717820', NULL, 1, NULL, '1', 'BREBES', NULL, '308', NULL, NULL, NULL, NULL, '$2y$10$ehjayiU7shq7I3c4bkohD..kpD5IFpGFqtfBk5dEoYHl6fWInsxke', NULL, '0', 'BREBES', '1998-11-08', NULL, NULL),
(119, 'DA08351121', '-', NULL, 'NISA BELA ARYANA. A,Md.RMIK', '-', 2, 15, '087785643101', NULL, 1, NULL, '2', 'BREBES', NULL, '309', NULL, NULL, NULL, NULL, '$2y$10$O4MxWGNJJ16vA1j5CMd6u.8BEDa4zLLtmkBcKYuB2xg9uRPSB/5Tq', NULL, '0', 'BREBES', '1998-11-27', NULL, NULL),
(120, 'DA08640322', '-', NULL, 'REKA DWI HASANAH, AMD. RMIK', '-', 2, 15, '-', NULL, 1, NULL, '2', 'CILACAP', NULL, '310', NULL, NULL, NULL, NULL, '$2y$10$lbvNxtiZY8nw43WAwuqnnOlpbUKbfuEq0L2ZEaIMfwFGlRJGJuXRi', NULL, '0', 'CILACAP', '1999-12-20', NULL, NULL),
(121, 'DA08940622', '-', NULL, 'KEN ZANI', '-', 2, 15, '087824790528', NULL, 1, NULL, '1', 'BREBES', NULL, '311', NULL, NULL, NULL, NULL, '$2y$10$zKksVO9bjd5ke5Jh/AYIheEmlhqtrKIZdJGYBhuTdnBpxozBkMgty', NULL, '0', 'BREBES', '1999-12-30', NULL, NULL),
(122, 'DA09000622', '-', NULL, 'MELA HERNAWATI,S.Sos', '-', 2, 15, '089621396888', NULL, 1, NULL, '2', 'BREBES', NULL, '312', NULL, NULL, NULL, NULL, '$2y$10$ms6KPIUEuCdBoi5tbeH7w.2BNoB4uduwXy.cjHj/nRoV5B1fYsW0a', NULL, '0', 'BREBES', '1998-01-02', NULL, NULL),
(123, 'DA09920523', '-', NULL, 'NURAENI, Amd. RMIK', '-', 2, 15, '081347074816', NULL, 1, NULL, '2', 'BREBES', NULL, '313', NULL, NULL, NULL, NULL, '$2y$10$3Vm/t9MJtJKifrwDIiOk8Ouwvzw9nv.0xB2xggOkxHoa8sBSYQ8XK', NULL, '0', 'BREBES', '2000-05-20', NULL, NULL),
(124, 'DA09990623', '-', NULL, 'SYAEFUL BAHARI, A.Md', '-', 2, 15, '081332851313', NULL, 1, NULL, '1', 'KARANGANYAR', NULL, '314', NULL, NULL, NULL, NULL, '$2y$10$aHxkmFjbXEDpk6xreoqAEOmq.JaAdlQBDZhIz31gzEtnHGSEJLZhS', NULL, '0', 'KARANGANYAR', '1996-04-23', NULL, NULL),
(125, 'DA10040723', '-', NULL, 'DEWI RAHMAWATI', '-', 2, 15, '083107283993', NULL, 1, NULL, '2', 'BREBES', NULL, '315', NULL, NULL, NULL, NULL, '$2y$10$5QsPvNcLmzoCrKvGD.LVFe.ADuDhooQALp6Ek0AJq3u8U3zXiW2W2', NULL, '0', 'BREBES', '2004-10-09', NULL, NULL),
(126, 'DA10050723', '-', NULL, 'AHMAD ROMADON', '-', 2, 15, '085773368605', NULL, 1, NULL, '1', 'BREBES', NULL, '316', NULL, NULL, NULL, NULL, '$2y$10$sVdVtF9SgDKnNEDiFQ556e6vAkFX2Wo4lHBEHt5a08sMzwoz6N/9m', NULL, '0', 'BREBES', '2004-09-15', NULL, NULL),
(127, 'DA10140823', '-', NULL, 'ANA AMELIANA', '-', 2, 15, '082322148104', NULL, 1, NULL, '2', 'TEGAL', NULL, '317', NULL, NULL, NULL, NULL, '$2y$10$qlakfkfM.sZYzfJTGpEiceXK9B9fv580Axbk8ajv85Nu2YBgnN.b6', NULL, '0', 'TEGAL', '2004-06-08', NULL, NULL),
(128, 'DA10240923', '-', NULL, 'ANDIKA DWI PRASETYA', '-', 2, 15, '0895327232728', NULL, 1, NULL, '1', 'TEGAL', NULL, '318', NULL, NULL, NULL, NULL, '$2y$10$/BFIqBftgMvVcbupy5caYO1sXY7qHFESCisp9VOxb0lfzT/JP1VYi', NULL, '0', 'TEGAL', '2005-10-17', NULL, NULL),
(129, 'DA10310923', '-', NULL, 'ALIYATUN UMAMA', '-', 2, 15, '083105062116', NULL, 1, NULL, '2', 'INDRAMAYU', NULL, '319', NULL, NULL, NULL, NULL, '$2y$10$2D62UqzOVOvCTBko6aUvk.qHXKosWJHG8HHPGkB9A1RlZ0CP5YHWe', NULL, '0', 'INDRAMAYU', '2004-08-19', NULL, NULL),
(130, 'DA10461023', '-', NULL, 'NURHIDAYATI, S. Inf. Med', '-', 2, 15, '085743678786', NULL, 1, NULL, '2', 'BREBES', NULL, '320', NULL, NULL, NULL, NULL, '$2y$10$8lcjOjUfAQmLgGU2eJje/eBNOdaL1uVnI3Vb7AJckrzNcvk3gi6wS', NULL, '0', 'BREBES', '2000-01-18', NULL, NULL),
(131, 'DA11260124', '-', NULL, 'DINA FEBIANA, S.Si', '-', 2, 15, '085712796810', NULL, 1, NULL, '2', 'BREBES', NULL, '321', NULL, NULL, NULL, NULL, '$2y$10$137Q476Myontxmbi8UJ05.ATjHUng7Gla9MPAoZe6ifGlpdDEZzIa', NULL, '0', 'BREBES', '1998-02-03', NULL, NULL),
(132, 'DA11370224', '-', NULL, 'PIPIT AMALIA AGUSTIN, A.Md. RMIK', '-', 2, 15, '085325326917', NULL, 1, NULL, '2', 'TEGAL', NULL, '322', NULL, NULL, NULL, NULL, '$2y$10$hxoNUA69bCNYeyjsTrLlBu6R9Jiw/.axhSMGs.IS.32up9qNKXiJa', NULL, '0', 'TEGAL', '2000-08-02', NULL, NULL),
(133, 'DA11710324', '-', NULL, 'RAGIL INDRA EKA PUTRA', '-', 2, 15, '081548211164', NULL, 1, NULL, '1', 'BREBES', NULL, '323', NULL, NULL, NULL, NULL, '$2y$10$w5TwCQC8ZcIUK1YNhwDqtewoNmF8BU1N2KXNbdE8OyIykksCIIjdG', NULL, '0', 'BREBES', '2003-09-15', NULL, NULL),
(134, 'DA11780324', '-', NULL, 'WINARTI', '-', 2, 15, '082243421260', NULL, 1, NULL, '2', 'BREBES', NULL, '324', NULL, NULL, NULL, NULL, '$2y$10$00tSRnf9vnVziqghYxNV0.vRNZFRAP.Gj/oENmJLJmQ1re2DZfVXe', NULL, '0', 'BREBES', '2001-07-07', NULL, NULL),
(135, 'DA00810210', '-', NULL, 'CARIDAH,S.Far.,Apt', '-', 2, 15, '085591487847', NULL, 1, NULL, '2', 'BREBES', NULL, '325', NULL, NULL, NULL, NULL, '$2y$10$JPNvDCHS/tvxd9/Bxjt9ruzqE09TcXt927TzCKZ1MY1pOl9MhhQ1a', NULL, '0', 'BREBES', '1983-09-14', NULL, NULL),
(136, 'DA05020218', '-', NULL, 'ANGGARA PRASETYO', '-', 2, 15, '085849344524', NULL, 1, NULL, '1', 'BREBES', NULL, '326', NULL, NULL, NULL, NULL, '$2y$10$o0T7YtmCk8a7KgngnLIKKekNc451e7A7g49emSpt/o1d0EYSKemLu', NULL, '0', 'BREBES', '1996-03-10', NULL, NULL),
(137, 'DA06090319', '-', NULL, 'MIFTAH FAUZI, A.Md.Rad', '-', 2, 15, '-088229960046', NULL, 1, NULL, '1', 'BREBES', NULL, '327', NULL, NULL, NULL, NULL, '$2y$10$USov/9gZ8aP/LxgPtYBVteusI31GU/VLcoh1jfeR7NKzX3mxC0o6S', NULL, '0', 'BREBES', '1996-09-29', NULL, NULL),
(138, 'DA07980621', '-', NULL, 'M. NAUFAL ULIL ALBAB, Amd. Rad', '-', 2, 15, '081902660755', NULL, 1, NULL, '1', 'BREBES', NULL, '328', NULL, NULL, NULL, NULL, '$2y$10$OAOEIj78YauXB/FmXcYCQu8Bs73jeHSagdWhbrk2HbUuGP1.yOdOG', NULL, '0', 'BREBES', '1998-08-14', NULL, NULL),
(139, 'DA08480122', '-', NULL, 'ADE DAHLAN, Amd. Rad', '-', 2, 15, '085877641453', NULL, 1, NULL, '1', 'BREBES', NULL, '329', NULL, NULL, NULL, NULL, '$2y$10$/B3ATdV4CsMP5dtktLnfietVlr3Cj8XbpDTYLK1aIbtjUQDcosslS', NULL, '0', 'BREBES', '2022-01-28', NULL, NULL),
(140, 'DA09680223', '-', NULL, 'SITI BELA APRILIA, AMD.KES', '-', 2, 15, '085221711158', NULL, 1, NULL, '2', 'SUKOHARJO', NULL, '330', NULL, NULL, NULL, NULL, '$2y$10$0UWZ53ebDLCHNojBqNJ3QuaPh4abSMCruJzJL2sHdKPaXswZdd8kC', NULL, '0', 'SUKOHARJO', '2001-04-27', NULL, NULL),
(141, 'DA10931223', '-', NULL, 'IKA SOFIYATUL IFLIKHAH, A.Md. Kes (Rad)', '-', 2, 15, '083113712967', NULL, 1, NULL, '2', 'BREBES', NULL, '331', NULL, NULL, NULL, NULL, '$2y$10$SHieyiFG6N51JvBkQQih3uihf1kcJbCJkurBOjvzrZkojElsIYXXG', NULL, '0', 'BREBES', '2002-09-06', NULL, NULL),
(142, 'DA10941223', '-', NULL, 'SALSABILA MARSHANDA CAESARA ZAHRA, A.Md. Kes (Rad)', '-', 2, 15, '089603634681', NULL, 1, NULL, '2', 'BREBES', NULL, '332', NULL, NULL, NULL, NULL, '$2y$10$Ewnpw7fCs7tY96Dg2sHc/OX8..L7AAQtvl7viwhJ6PxA2vCcxjs32', NULL, '0', 'BREBES', '2002-04-15', NULL, NULL),
(143, 'DA06150319', '-', NULL, 'DENI DARYADI, Amd. Ftr', '-', 2, 15, '08122463146', NULL, 1, NULL, '1', 'KUNINGAN', NULL, '333', NULL, NULL, NULL, NULL, '$2y$10$loAL/kRNKZ3CxNJAKl74YuRYeSehEBWZF0jSEVlrkWYfOh5qngbbi', NULL, '0', 'KUNINGAN', '1995-12-31', NULL, NULL),
(144, 'DA10431023', '-', NULL, 'ELISA WANTIKA SARI,A.MD.Kes', '-', 2, 15, '083870178719', NULL, 1, NULL, '2', 'JAKARTA', NULL, '334', NULL, NULL, NULL, NULL, '$2y$10$WTPOHG4lZT80yz/Wye0DSeipY3S/miB.KpCQmRueEUzDMc4n08BAm', NULL, '0', 'JAKARTA', '2002-03-24', NULL, NULL),
(145, 'DA11140124', '-', NULL, 'KOKOH IMANULLAH, A.Md. Kes', '-', 2, 15, '-', NULL, 1, NULL, '1', 'BREBES', NULL, '335', NULL, NULL, NULL, NULL, '$2y$10$byZ2NyRUpxOaztEktsVxKuYLKfLhTVK/LSstZG8UjxmUOx5e//kW.', NULL, '0', 'BREBES', '1995-07-18', NULL, NULL),
(146, 'DA11500224', '-', NULL, 'MELI BAETI JANATI, A.Md. Kes', '-', 2, 15, '085875776266', NULL, 1, NULL, '2', 'BREBES', NULL, '336', NULL, NULL, NULL, NULL, '$2y$10$M0P.kChxe7Vvz9bljSKYPuxoTydO1D8QQurlEoOCI.9Lxjq8d6rn.', NULL, '0', 'BREBES', '2002-10-04', NULL, NULL),
(147, 'DA11630224', '-', NULL, 'WAHDATUL ULUM, A.Md. Kes', '-', 2, 15, '81902400254', NULL, 1, NULL, '2', 'BREBES', NULL, '337', NULL, NULL, NULL, NULL, '$2y$10$zZML59bM17p2WtNiOXQi4ebO/T82qgVnloZimm9x.bdh0jmM/L132', NULL, '0', 'BREBES', '2001-08-10', NULL, NULL),
(148, 'DA00521108', '-', NULL, 'WAHYONO', '-', 2, 16, '081238085467', NULL, 1, NULL, '1', 'Brebes', NULL, '338', NULL, NULL, NULL, NULL, '$2y$10$vJAQG28kw7a/AUXKVDa6EOIEqPI7hKZAPmnC3czATDWEfDyJ8Etpu', NULL, '0', 'Brebes', '1984-04-25', NULL, NULL),
(149, 'DA01560314', '-', NULL, 'EDI PRAYITNO', '-', 2, 16, '085697893301', NULL, 1, NULL, '1', 'BREBES', NULL, '339', NULL, NULL, NULL, NULL, '$2y$10$Bmv2sP5vNutdN2pBFcV6juPhVwloWcZo0KxulUAgEfpPXotJMPVES', NULL, '0', 'BREBES', '1988-03-31', NULL, NULL),
(150, 'DA02230415', '-', NULL, 'HANIP SAPALAH', '-', 2, 16, '083873161776', NULL, 1, NULL, '1', 'BREBES', NULL, '340', NULL, NULL, NULL, NULL, '$2y$10$9p9Ov7hlhpQe4jCLN.X66e1/oVnTJdp/lycewhz3WMDZ.btl8/3A6', NULL, '0', 'BREBES', '1995-08-07', NULL, NULL),
(151, 'DA02240415', '-', NULL, 'NURJAMAN', '-', 2, 16, '087722255971', NULL, 1, NULL, '1', 'BREBES', NULL, '341', NULL, NULL, NULL, NULL, '$2y$10$VWOyzt.dWuh4ZNhXECkY8.OqnEZSoYvSUCzL9ZuQG1KeGosZzgOU2', NULL, '0', 'BREBES', '1996-01-26', NULL, NULL),
(152, 'DA06760120', '-', NULL, 'DENIS SURIANATA', '-', 2, 16, '087776330621', NULL, 1, NULL, '1', 'BREBES', NULL, '342', NULL, NULL, NULL, NULL, '$2y$10$582Bp.9jSHksrfT3xs.lnuK0Yal4zP6y18O7rlYAVU1iImnD6GMy2', NULL, '0', 'BREBES', '2000-12-22', NULL, NULL),
(153, 'DA07441220', '-', NULL, 'MUAMMAR', '-', 2, 16, '0895401274268', NULL, 1, NULL, '1', 'BREBES', NULL, '343', NULL, NULL, NULL, NULL, '$2y$10$H96tn26gVgVZn/zEehZ28.5jRWp6l9FS37vVLPa3zAAzRNyglhAKu', NULL, '0', 'BREBES', '1984-04-16', NULL, NULL),
(154, 'DA08520222', '-', NULL, 'RIZKI NURFAIZIN', '-', 2, 16, '0896373618914', NULL, 1, NULL, '1', 'CIREBON', NULL, '344', NULL, NULL, NULL, NULL, '$2y$10$MD9vjtv.H6jUWRLj3NYpq.RgS5aiXWNqNvPWW9LtCk6z.oRNSmaLW', NULL, '0', 'CIREBON', '2000-04-06', NULL, NULL),
(155, 'DA08700322', '-', NULL, 'SITI HAJAR WAHYUNINGSIH', '-', 2, 16, '083102153255', NULL, 1, NULL, '2', 'BREBES', NULL, '345', NULL, NULL, NULL, NULL, '$2y$10$uCq918tDzMDDK6PWXteQx.so56LmN56Tj7bXAuFvfTaKfW5..mciS', NULL, '0', 'BREBES', '2004-10-05', NULL, NULL),
(156, 'DA08970622', '-', NULL, 'GALUH HERMAWAN', '-', 2, 16, '083107771057', NULL, 1, NULL, '1', 'BREBES', NULL, '346', NULL, NULL, NULL, NULL, '$2y$10$q1YDBylUJhfCLi/csmxxlODbI1bym/tGlcHf6Q/9SiOjIk6cCbiPK', NULL, '0', 'BREBES', '2003-10-05', NULL, NULL),
(157, 'DA09110822', '-', NULL, 'LUTFIA ZAQIYAH', '-', 2, 16, '085975227354', NULL, 1, NULL, '2', 'BREBES', NULL, '347', NULL, NULL, NULL, NULL, '$2y$10$xPmKI.TZIkChSnWAJD1LM.3JXdtvRiJifAXG6PEByyBqHQzu0KyrK', NULL, '0', 'BREBES', '1999-02-03', NULL, NULL),
(158, 'DA09130822', '-', NULL, 'KOMARUDIN', '-', 2, 16, '085225206312', NULL, 1, NULL, '1', 'BREBES', NULL, '348', NULL, NULL, NULL, NULL, '$2y$10$kIkZgUvUQSntJC0pEEJPBOtBWn3K41U6OEFnqnxBkGYc0yWzRyzpq', NULL, '0', 'BREBES', '1997-06-20', NULL, NULL),
(159, 'DA09591222', '-', NULL, 'UNTUNG SLAMET RIYADI', '-', 2, 16, '0882005163828', NULL, 1, NULL, '1', 'BREBES', NULL, '349', NULL, NULL, NULL, NULL, '$2y$10$naD2Q8jRMjIUGqlxG.QOqekPdmBdVcBRO99ORpfkjoiSAKy3dcL3W', NULL, '0', 'BREBES', '1987-10-09', NULL, NULL),
(160, 'DA10100723', '-', NULL, 'NUR ALI AFRIYANSYAH', '-', 2, 16, '088216422695', NULL, 1, NULL, '1', 'BREBES', NULL, '350', NULL, NULL, NULL, NULL, '$2y$10$qnz0D8GTlJr3bowTl97EVuU0Ipk55roR09GHnwFbogXfUZ41qAA6C', NULL, '0', 'BREBES', '2001-04-15', NULL, NULL),
(161, 'DA10130723', '-', NULL, 'FARREL ALFANZI', '-', 2, 16, '-', NULL, 1, NULL, '1', 'BREBES', NULL, '351', NULL, NULL, NULL, NULL, '$2y$10$gGG4x.HjDaJAqjmSvT5LQu3P3kesW4d/RzYl8UWheCH4UK6tMXgAe', NULL, '0', 'BREBES', '2005-05-20', NULL, NULL),
(162, 'DA10501023', '-', NULL, 'ADITIA FIRMANSYAH', '-', 2, 16, '085717821421', NULL, 1, NULL, '1', 'BREBES', NULL, '352', NULL, NULL, NULL, NULL, '$2y$10$MS5lFzfDi6LRHOeo6fjVWePXPShFlqnYv/ss29Q8C0KiVuM5/WDES', NULL, '0', 'BREBES', '2004-08-28', NULL, NULL),
(163, 'DA10960124', '-', NULL, 'HENDRA SETIAWAN', '-', 2, 16, '085852336848', NULL, 1, NULL, '1', 'BANYUMAS', NULL, '353', NULL, NULL, NULL, NULL, '$2y$10$zcXlW2aDY.n6KkfALx9luOjLN3YYPvVIX3WjJmgjgjyl7y/wzPP0S', NULL, '0', 'BANYUMAS', '2001-02-10', NULL, NULL),
(164, 'DA11190124', '-', NULL, 'NAWI', '-', 2, 16, '085732861149', NULL, 1, NULL, '1', 'BREBES', NULL, '354', NULL, NULL, NULL, NULL, '$2y$10$kdi80VFWNnJ1rFjSCf9.w.3om3GYdwrj/gv44T.FfBq61IA1wiKEC', NULL, '0', 'BREBES', '1993-06-26', NULL, NULL),
(165, 'DA11480224', '-', NULL, 'ROBY AMRI DZALFALAH', '-', 2, 16, '083120395493', NULL, 1, NULL, '1', 'BREBES', NULL, '355', NULL, NULL, NULL, NULL, '$2y$10$45wW/KWFqFFOJa7hBubw3uMds68bZVoadDieaGNbuIce/g/Pk2MSe', NULL, '0', 'BREBES', '2005-04-15', NULL, NULL),
(166, 'DA11490224', '-', NULL, 'M. ROHMAN', '-', 2, 16, '087739911494', NULL, 1, NULL, '1', 'TEGAL', NULL, '356', NULL, NULL, NULL, NULL, '$2y$10$KKuC2BXyMn2o5BduhYhdje9lMmyPB5n1LjGBYu3yxBvLGKDW1tIHi', NULL, '0', 'TEGAL', '2000-07-17', NULL, NULL),
(167, 'DA11510224', '-', NULL, 'IQBAL FAUZI', '-', 2, 16, '081904493874', NULL, 1, NULL, '1', 'BREBES', NULL, '357', NULL, NULL, NULL, NULL, '$2y$10$kR5Wv4DCo2qCIQjB5DE.rOwnw2.vVMEmrQ0/4KjsD6JcFXGats6Uq', NULL, '0', 'BREBES', '2002-10-20', NULL, NULL),
(168, 'DA11870324', '-', NULL, 'ABDALLAH', '-', 2, 16, '085782842156', NULL, 1, NULL, '1', 'BREBES', NULL, '358', NULL, NULL, NULL, NULL, '$2y$10$3HOCSzpi4ozO6vCCRRWqSujqZzrpudVjA74GqT5yKF.moPHhp8LSK', NULL, '0', 'BREBES', '2003-09-23', NULL, NULL),
(169, 'DA00860510', '-', NULL, 'INDRA GUNAWAN', '-', 2, 16, '+62 877-8444-13', NULL, 1, NULL, '1', 'BREBES', NULL, '359', NULL, NULL, NULL, NULL, '$2y$10$GDEJxo4.QjdzT7gq5zIlq.ZF5kD9qj9XyKNW4sWRH9gj80BmOD2Fa', NULL, '0', 'BREBES', '1973-07-29', NULL, NULL),
(170, 'DA01510214', '-', NULL, 'SLAMET ADE JANUARDI', '-', 2, 16, '081902160902', NULL, 1, NULL, '1', 'BREBES', NULL, '360', NULL, NULL, NULL, NULL, '$2y$10$P3VhR9HsYl6mDGKkX4kt/OoZP6cmJE93eGObVzbYUvMZ9Js6NiyQ6', NULL, '0', 'BREBES', '1979-01-04', NULL, NULL),
(171, 'DA07810321', '-', NULL, 'MUHAMAD RIPAI', '-', 2, 16, '082324139865', NULL, 1, NULL, '1', 'BREBES', NULL, '361', NULL, NULL, NULL, NULL, '$2y$10$W8ehZcxSBdOc7r15qgq62uTF/qOEVe.io426OSczjc1FuVIHyAEd2', NULL, '0', 'BREBES', '1993-12-27', NULL, NULL),
(172, 'DA08030621', '-', NULL, 'UMAR DINANI SAILAH', '-', 2, 16, '089507229219', NULL, 1, NULL, '1', 'JAKARTA', NULL, '362', NULL, NULL, NULL, NULL, '$2y$10$8iDkWsZeMMdggLXmxQcLfeLpqbb5FnBApFNlBvYvxp3qq4rpOyvpC', NULL, '0', 'JAKARTA', '1994-03-29', NULL, NULL),
(173, 'DA09960523', '-', NULL, 'RISNANTO', '-', 2, 16, '087863530677', NULL, 1, NULL, '1', 'BREBES', NULL, '363', NULL, NULL, NULL, NULL, '$2y$10$6ymfMK6uh8VQ5O2F5ltJuufpDcvXhE8HWQW5IUlMl4kY4xMXfPldW', NULL, '0', 'BREBES', '1989-11-17', NULL, NULL),
(174, 'DA10230923', '-', NULL, 'AGUS SUGIONO', '-', 2, 16, '083144623292', NULL, 1, NULL, '1', 'BREBES', NULL, '364', NULL, NULL, NULL, NULL, '$2y$10$8XjyHOB0XXoHcZlgtvPI.uQFIB2XckUmnbV/QFqpFyks35Ty9sRY6', NULL, '0', 'BREBES', '1988-04-28', NULL, NULL),
(175, 'DA08910522', '-', NULL, 'FATHUROZI', '-', 2, 16, '-', NULL, 1, NULL, '1', 'CIREBON', NULL, '365', NULL, NULL, NULL, NULL, '$2y$10$lOQM.PPWSwJEUOvTAl9VLu5YplIZnfcxz0RxHiV/APoQtPCs.JYvG', NULL, '0', 'CIREBON', '1992-07-17', NULL, NULL),
(176, 'DA09980623', '-', NULL, 'DEDE JAKARIA', '-', 2, 16, '085842019268', NULL, 1, NULL, '1', 'BREBES', NULL, '366', NULL, NULL, NULL, NULL, '$2y$10$uhvbdwK/ePGDLmNoiPQm2uB1ZLwhd2hjPItqde.OKVEX2Ul4VaEp.', NULL, '0', 'BREBES', '1996-06-02', NULL, NULL),
(177, 'DA11750324', '-', NULL, 'HADI MASKURI', '-', 2, 16, '081910632091', NULL, 1, NULL, '1', 'BREBES', NULL, '367', NULL, NULL, NULL, NULL, '$2y$10$Bz8F1FkSQ.PF.yRufIefROdTGm3wgdADVJx00u2WiHernmgn0k6zi', NULL, '0', 'BREBES', '2001-02-20', NULL, NULL),
(178, 'DA10751223', '-', NULL, 'KHOLIF RAKHMAWAN, S.K.M', '-', 2, 16, '08998051995', NULL, 1, NULL, '1', 'BREBES', NULL, '368', NULL, NULL, NULL, NULL, '$2y$10$QWXe19t.Xcb99yTq2RMs2.pRlsefCIoLI9BPmJHTli0ZmvKIjhCQm', NULL, '0', 'BREBES', '2001-10-05', NULL, NULL),
(179, 'DA11040124', '-', NULL, 'DENI PRAYITNO, S.Kom', '-', 2, 16, '082329106900', NULL, 1, NULL, '1', 'PEMALANG', NULL, '369', NULL, NULL, NULL, NULL, '$2y$10$bJ4KhIKR/yN87BCQcxTmsO4D8fxCCzaOv0q75Q3SNWrnDNluC6RrW', NULL, '0', 'PEMALANG', '1998-02-20', NULL, NULL),
(180, 'DA08720322', '-', NULL, 'SANUSI', '-', 2, 16, '085786208377', NULL, 1, NULL, '1', 'BREBES', NULL, '370', NULL, NULL, NULL, NULL, '$2y$10$nWWbl4fGjDUWAlmPLR7mW.Y8Lq1kN8Av4IqMqm6cBVkUO3oJSAv1C', NULL, '0', 'BREBES', '1984-05-15', NULL, NULL),
(181, 'DA10290923', '-', NULL, 'DURRAHMAN', '-', 2, 16, '081227188602', NULL, 1, NULL, '1', 'CIREBON', NULL, '371', NULL, NULL, NULL, NULL, '$2y$10$oTMdfc1SpcZ08hgVWQytseWmaCJkBhmHXgVp3e2o/UV4k4ujnoq5u', NULL, '0', 'CIREBON', '2001-02-01', NULL, NULL),
(182, 'DA06691219', '-', NULL, 'MUHAMAD TARWA', '-', 2, 16, '085741775082', NULL, 1, NULL, '1', 'BREBES', NULL, '372', NULL, NULL, NULL, NULL, '$2y$10$GY81fEYfR.P2L3ejgLYsn.apW707/iixiXl70n6DdPjNd5258GyI.', NULL, '0', 'BREBES', '1989-02-10', NULL, NULL),
(183, 'DA06930320', '-', NULL, 'CASWINI', '-', 2, 16, '088200064504', NULL, 1, NULL, '2', 'BREBES', NULL, '373', NULL, NULL, NULL, NULL, '$2y$10$LaFMZZg5GOOeKLEst18aGemTd3yZ/F/u0rcd22YPdrrXm7qyS4GZ.', NULL, '0', 'BREBES', '1992-12-01', NULL, NULL),
(184, 'DA07110520', '-', NULL, 'MILA KARMELIA', '-', 2, 16, '089619650893', NULL, 1, NULL, '2', 'BREBES', NULL, '374', NULL, NULL, NULL, NULL, '$2y$10$w43WS05Xc3EJmxm2bIwQzuukqQSwFZY8UqdjkRf6hX3ck.wowYxIm', NULL, '0', 'BREBES', '2003-05-23', NULL, NULL),
(185, 'DA07860421', '-', NULL, 'FAISAL AMIRULLOH', '-', 2, 16, '081291975841', NULL, 1, NULL, '1', 'BREBES', NULL, '375', NULL, NULL, NULL, NULL, '$2y$10$i0fEO696DXFVbxHgKlap3egAT0v8MN2G.wk71toS6WKT2uQLao6fO', NULL, '0', 'BREBES', '2000-05-05', NULL, NULL),
(186, 'DA11520224', '-', NULL, 'RIZKI MULYOHARJO', '-', 2, 16, '082313275723', NULL, 1, NULL, '1', 'KENDAL', NULL, '376', NULL, NULL, NULL, NULL, '$2y$10$j127QKO/llfwFBfDfm9gFerF6uQpT0Yj/YsdSUIUo5fydoxEJDgze', NULL, '0', 'KENDAL', '1999-08-30', NULL, NULL),
(187, 'DA07180720', '-', NULL, 'EKO HARYANTO', '-', 2, 16, '081210323347', NULL, 1, NULL, '1', 'BREBES', NULL, '377', NULL, NULL, NULL, NULL, '$2y$10$XIyqGbFtKZsHweKdE03NHOnzzZi1tpuz/iaAwO4o.PH9PQiZzWASW', NULL, '0', 'BREBES', '1983-11-21', NULL, NULL),
(188, 'DA07341120', '-', NULL, 'WAFQI MAULINA FATRIANI, Amd., Tem', '-', 2, 16, '085729613217', NULL, 1, NULL, '2', 'BREBES', NULL, '378', NULL, NULL, NULL, NULL, '$2y$10$JHp1ESI1jM4ZqUOrjsp8I.60KYdOcUc1PCY7X.hadQoWG0w7yxNQO', NULL, '0', 'BREBES', '1999-11-20', NULL, NULL),
(189, 'DA10060723', '-', NULL, 'SAEPUDIN', '-', 2, 16, '081228850760', NULL, 1, NULL, '1', 'BREBES', NULL, '379', NULL, NULL, NULL, NULL, '$2y$10$Y5uE0TaHcj9YDXqObKDzaekm4tAlZJH.3FKWZZwtzAVNrJrr.4kpC', NULL, '0', 'BREBES', '1997-02-20', NULL, NULL),
(190, 'DA00160908', '-', NULL, 'SAHLAN', '-', 2, 16, '08577749718', NULL, 1, NULL, '1', 'BANJARNEGARA', NULL, '380', NULL, NULL, NULL, NULL, '$2y$10$619M2PsH6LmcfmBPCKiEgenvWmZRlR/4maWLTZzlGHSq.7xPDFi7e', NULL, '0', 'BANJARNEGARA', '1959-03-06', NULL, NULL),
(191, 'DA00170908', '-', NULL, 'RASTONO', '-', 2, 16, '083805940718', NULL, 1, NULL, '1', 'BREBES', NULL, '381', NULL, NULL, NULL, NULL, '$2y$10$qkiscO26V84F6GUBRlU1s.z2Lfl3cGbfJrby2MZXqAG0eM6dKOvgi', NULL, '0', 'BREBES', '1980-10-06', NULL, NULL),
(192, 'DA00180908', '-', NULL, 'ALI MASKUN', '-', 2, 16, '083021038944', NULL, 1, NULL, '1', 'BREBES', NULL, '382', NULL, NULL, NULL, NULL, '$2y$10$EcanJ798d35sKJe6k23Gh.YSBWhWQMW8jACYmjs.t.1ZnVbNZZfe6', NULL, '0', 'BREBES', '1975-07-23', NULL, NULL);
INSERT INTO `t_ptk` (`id_ptk`, `nip`, `nik`, `nuptk`, `nama_ptk`, `nama_panggilan`, `id_jenis_ptk`, `id_divisi`, `no_hp`, `email`, `status_ptk`, `kode_tahun_ajaran`, `kd_jenis_kelamin`, `alamat`, `nomor_rfid`, `nomor_absensi`, `token_chat`, `urut`, `nominal`, `photo`, `password`, `KETERANGAN_ABSEN`, `status_absensi`, `tempat_lahir`, `tgl_lahir`, `tgl_join`, `batas_cuti`) VALUES
(193, 'DA01540314', '-', NULL, 'NANA SUHENDRA', '-', 2, 16, '085710910043', NULL, 1, NULL, '1', 'BREBES', NULL, '383', NULL, NULL, NULL, NULL, '$2y$10$rCLTK.du6rJ.S2zSTdRkfO0Vplcp6Fc7ZZgO57EqpUrPyUdOpofbu', NULL, '0', 'BREBES', '1989-04-01', NULL, NULL),
(194, 'DA02500815', '-', NULL, 'SUGENG SUGIONO', '-', 2, 16, '083195949684', NULL, 1, NULL, '1', 'BREBES', NULL, '384', NULL, NULL, NULL, NULL, '$2y$10$yu92.A/8R9kkNtQaHp45uu3Hz/9JH502Z6Zrs1gNvZ0QSH.WUAQGK', NULL, '0', 'BREBES', '1978-10-28', NULL, NULL),
(195, 'DA02780316', '-', NULL, 'CAHYA HADI SUCIPTO', '-', 2, 16, '087874525986', NULL, 1, NULL, '1', 'BREBES', NULL, '385', NULL, NULL, NULL, NULL, '$2y$10$aU2i6mGrvLj8V7sG/a1gTuZufcSPn8PRm4Bdju2iJH/BjpCREBpLK', NULL, '0', 'BREBES', '1977-10-18', NULL, NULL),
(196, 'DA02800416', '-', NULL, 'SAHIDIN', '-', 2, 16, '087742004441', NULL, 1, NULL, '1', 'BREBES', NULL, '386', NULL, NULL, NULL, NULL, '$2y$10$bkcFTY5HX.bJpn1kZACtT.J/LRfZWbuMDQxkDS5g64OfnCoh6hI5O', NULL, '0', 'BREBES', '1970-10-29', NULL, NULL),
(197, 'DA03910417', '-', NULL, 'NANA', '-', 2, 16, '085869027376', NULL, 1, NULL, '1', 'BREBES', NULL, '387', NULL, NULL, NULL, NULL, '$2y$10$TYg6rnVBpgiF3TTTjTDgMOy/IFmYB2J6Mh.NYPSle.A9REvvYSKw6', NULL, '0', 'BREBES', '1980-07-13', NULL, NULL),
(198, 'DA06270519', '-', NULL, 'AGUS SUNTORO', '-', 2, 16, '089685044965', NULL, 1, NULL, '1', 'BREBES', NULL, '388', NULL, NULL, NULL, NULL, '$2y$10$C25jG2xUjGE3ObZk7lJRYuOxKDQQpDr7UVDCNvHDA6Ek7hAcbH4tq', NULL, '0', 'BREBES', '1984-08-03', NULL, NULL),
(199, 'DA06711219', '-', NULL, 'WIRYO', '-', 2, 16, '-', NULL, 1, NULL, '1', 'BREBES', NULL, '389', NULL, NULL, NULL, NULL, '$2y$10$dWITEBH2tlTyBRLqVXWyaeVAnYQi/ZMT1.MNpDF.SUUQBHoYER9mK', NULL, '0', 'BREBES', '1994-10-08', NULL, NULL),
(200, 'DA00750809', '-', NULL, 'ROSO SUPARNO,Amd', '-', 2, 16, '081329327599', NULL, 1, NULL, '1', 'BREBES', NULL, '390', NULL, NULL, NULL, NULL, '$2y$10$F5j.Cz3qL.EX7B8UUiHfKOzoFxB66dKMw6Uy/juHNY8BbY3GhCNkq', NULL, '0', 'BREBES', '1973-07-16', NULL, NULL),
(201, 'DA01051010', '-', NULL, 'ANDHIKA CHANDRA G W,Amd', '-', 2, 16, '087730074385', NULL, 1, NULL, '1', 'BREBES', NULL, '391', NULL, NULL, NULL, NULL, '$2y$10$diYBE8hl4lXS8f./2oK1G.B98PX3E9K3AEsPUID7xX5XW5aN15A96', NULL, '0', 'BREBES', '1981-11-16', NULL, NULL),
(202, 'DA02540915', '-', NULL, 'A.RIO BUDIYONO YUSUP, S.E', '-', 2, 16, '085742605249', NULL, 1, NULL, '1', 'BREBES', NULL, '392', NULL, NULL, NULL, NULL, '$2y$10$FjcunOInB7SDbHgmnuBMHOZfsmy62J0.PALNG3QkZrLjHTsI4reZC', NULL, '0', 'BREBES', '1990-07-09', NULL, NULL),
(203, 'DA10521023', '-', NULL, 'EUIS EKA PRAMIARSIH, A.Md. Kes', '-', 2, 16, '08977795700', NULL, 1, NULL, '2', 'BREBES', NULL, '393', NULL, NULL, NULL, NULL, '$2y$10$24qCvzznBt3.FRoX4YzrsO2zm5jktWbDxkqt9SIpAC4mUCrCtFNaW', NULL, '0', 'BREBES', '2002-04-10', NULL, NULL),
(204, 'DA04320717', '-', NULL, 'CICI YULIANA, A.Md.Kep', '-', 2, 17, '081911521213', NULL, 1, NULL, '2', 'BREBES', NULL, '394', NULL, NULL, NULL, NULL, '$2y$10$7lJwh5Iei/YWPTrdS.4WjunynI0DkqqFTwvMhxmCtPrt7HKHNr/yu', NULL, '0', 'BREBES', '1993-01-12', NULL, NULL),
(205, 'DA04390817', '-', NULL, 'DEVI ANDRIYANI, A.Md.Keb', '-', 2, 17, '085727216188', NULL, 1, NULL, '2', 'TEGAL', NULL, '395', NULL, NULL, NULL, NULL, '$2y$10$5zHJ4yAoggZzVUth6O6vs.C9hLJFu7jn9riRBPtuadqSW6R.vqxAG', NULL, '0', 'TEGAL', '1993-04-09', NULL, NULL),
(206, 'DA05930119', '-', NULL, 'DWI MAULINDAH CAHYANI, AMK', '-', 2, 17, '082322482851', NULL, 1, NULL, '2', 'BREBES', NULL, '396', NULL, NULL, NULL, NULL, '$2y$10$dsY.x0zgovd/p.kL60mV..LApzGzXJdx2N4q4M.B/YeiEBnAfbJxW', NULL, '0', 'BREBES', '1997-07-23', NULL, NULL),
(207, 'DA08620222', '-', NULL, 'SITI NUR ROHMAH, AMD.KEP', '-', 2, 17, '0895379147618', NULL, 1, NULL, '2', 'TEGAL', NULL, '397', NULL, NULL, NULL, NULL, '$2y$10$n3WlV9SBEj7vzmjWErSdSuNWZ..q29bObGY6lPnIffuS/L2byvkly', NULL, '0', 'TEGAL', '1997-01-20', NULL, NULL),
(208, 'DA09461122', '-', NULL, 'VIKI MUJAYATUSOLIHAH, AMD. KEP', '-', 2, 17, '087735022875', NULL, 1, NULL, '2', 'BREBES', NULL, '398', NULL, NULL, NULL, NULL, '$2y$10$ZaLHN8r4w/ELVpPJnnVPM.CaF4lOGxl0qbk0YtGNkUget2AgBnfwC', NULL, '0', 'BREBES', '2000-11-20', NULL, NULL),
(209, 'DA10361023', '-', NULL, 'NURDIANSYAH, AMD.KEP', '-', 2, 17, '083872123838', NULL, 1, NULL, '1', 'BREBES', NULL, '399', NULL, NULL, NULL, NULL, '$2y$10$ukKVGuYKhM8.UTTJJdUnHumgUao7YZyEncdP7yYzF4ouaPUcfqOcW', NULL, '0', 'BREBES', '1986-07-07', NULL, NULL),
(210, 'DA10671123', '-', NULL, 'SRI AFNI NADIA NISA, Amd. Kep', '-', 2, 17, '081228185920', NULL, 1, NULL, '2', 'BREBES', NULL, '400', NULL, NULL, NULL, NULL, '$2y$10$QFIakTgTSb/jEY56xKWc6e5SldxtJOrTc8pEzqiqDcZ9xxQOHwKy2', NULL, '0', 'BREBES', '2002-05-29', NULL, NULL),
(211, 'DA10791223', '-', NULL, 'INGGI FAHRONISAH, S. Kep., Ns', '-', 2, 17, '088234881270', NULL, 1, NULL, '2', 'BREBES', NULL, '401', NULL, NULL, NULL, NULL, '$2y$10$8N7Rh2fHNrelfYICNDcnvurAEnLDRrh.Af70iDnN8L1Hc.Ch1Fvky', NULL, '0', 'BREBES', '2000-01-01', NULL, NULL),
(212, 'DA10881223', '-', NULL, 'IFFA AL-HAKIMI, A.Md. Kep', '-', 2, 17, '085786451187', NULL, 1, NULL, '2', 'TEGAL', NULL, '402', NULL, NULL, NULL, NULL, '$2y$10$E9Bu868ixjE0ZEW6mAbxpeH3feDaEkmcncB9c8KQc/plIc/b91PsK', NULL, '0', 'TEGAL', '2002-02-19', NULL, NULL),
(213, 'DA11010124', '-', NULL, 'DHIYA ZALFA QOTHRUNNADA, S.Kep., Ns', '-', 2, 17, '089679350777', NULL, 1, NULL, '2', 'BREBES', NULL, '403', NULL, NULL, NULL, NULL, '$2y$10$YCutEiZa..hpWedGmURPU.mY5Qe/iBDYzTtXw26uuMBjB7F/YJJI.', NULL, '0', 'BREBES', '2000-06-07', NULL, NULL),
(214, 'DA11200124', '-', NULL, 'DEVI FATRIAH, A.Md. Kep', '-', 2, 17, '087876015287', NULL, 1, NULL, '2', 'BREBES', NULL, '404', NULL, NULL, NULL, NULL, '$2y$10$pD90ICppHF.RpMJXd86gf.6LQ/DCahye2pRvVZXsPI.8vLAIJF99O', NULL, '0', 'BREBES', '2002-07-26', NULL, NULL),
(215, 'DA11230124', '-', NULL, 'MEISA NUR ASSYAFIYAH, A.Md. Kep', '-', 2, 17, '0882006166551', NULL, 1, NULL, '2', 'BREBES', NULL, '405', NULL, NULL, NULL, NULL, '$2y$10$.zwAvAdO12GstnG2ZlyXJOCCvfiziUpI1J41jMfUWrkxoByxUfZd.', NULL, '0', 'BREBES', '2002-05-14', NULL, NULL),
(216, 'DA11400224', '-', NULL, 'WATI HERITA, S. Kep., Ns', '-', 2, 17, '083837371225', NULL, 1, NULL, '2', 'BREBES', NULL, '406', NULL, NULL, NULL, NULL, '$2y$10$gki8GXHrHCJ/bUjo./K2we7qe84DLMy/O1xUY9yD4x9UR.f4dH1Qy', NULL, '0', 'BREBES', '2000-03-31', NULL, NULL),
(217, 'DA11590224', '-', NULL, 'SILVIANI AMELIA PUTRI, S. Kep., Ns', '-', 2, 17, '-', NULL, 1, NULL, '2', 'SEMARANG', NULL, '407', NULL, NULL, NULL, NULL, '$2y$10$WC3pV2itJbCrX6BjXTRUIONcKofx8Y2RwZ9bWt1NZu2/RTMVy0wR2', NULL, '0', 'SEMARANG', '1999-05-05', NULL, NULL),
(218, 'DA11600224', '-', NULL, 'SASMITA NUR RIZQA, A.Md. KEP', '-', 2, 17, '-', NULL, 1, NULL, '2', 'BREBES', NULL, '408', NULL, NULL, NULL, NULL, '$2y$10$U7pGrIw.E9k4k61irCREY.dyttLG99oJzC.D1wz6bJjdTFc1z8FxS', NULL, '0', 'BREBES', '2001-07-19', NULL, NULL),
(219, 'DA11610224', '-', NULL, 'RIFKI KHOERIYAH, A.Md. Kep', '-', 2, 17, '08156946616', NULL, 1, NULL, '2', 'BREBES', NULL, '409', NULL, NULL, NULL, NULL, '$2y$10$QungjK40k7/bDSG4Idp85ux0MfIU10tmZXG5kC9UHDxgUm9xCVq5m', NULL, '0', 'BREBES', '2002-04-22', NULL, NULL),
(220, 'DA11620224', '-', NULL, 'BETI FITRIANI, A. Md. Kep', '-', 2, 17, '081392511845', NULL, 1, NULL, '2', 'BREBES', NULL, '410', NULL, NULL, NULL, NULL, '$2y$10$cM4hmqSMtRjjyJk14ArEk.IC0.Zr7a5XRZj83yzzrjHF2jHlfSmKO', NULL, '0', 'BREBES', '2001-12-28', NULL, NULL),
(221, 'DA11670224', '-', NULL, 'AISYA NURUL ISNAENI, A.Md.Kep', '-', 2, 17, '083807303625', NULL, 1, NULL, '2', 'BREBES', NULL, '411', NULL, NULL, NULL, NULL, '$2y$10$EtPMWCf4qkd8C5gJ.qZ1XOkDDuXZpBGPZQ7vkk2LZ.BhqZ.o0Neba', NULL, '0', 'BREBES', '2002-07-28', NULL, NULL),
(222, 'DA11700324', '-', NULL, 'ILMI YASINTA, A.Md. Kep', '-', 2, 17, '083840579919', NULL, 1, NULL, '2', 'BREBES', NULL, '412', NULL, NULL, NULL, NULL, '$2y$10$2Ykt1MAzNBqV8tVZdP3CneEzjvGaKYDmBFahw7rTR55ZcGr443Miq', NULL, '0', 'BREBES', '2001-11-12', NULL, NULL),
(223, 'DA11760324', '-', NULL, 'ADENIA PRAMESTY, A.Md. Kep', '-', 2, 17, '-', NULL, 1, NULL, '2', 'Tegal', NULL, '413', NULL, NULL, NULL, NULL, '$2y$10$E78zMFjQLD0djLldYo8C5up60DYwEqaX4t5Moaul35ZW43ujYvUqq', NULL, '0', 'Tegal', '2002-08-30', NULL, NULL),
(224, 'DA11800324', '-', NULL, 'MELA HULIAH, Amd. Kep', '-', 2, 17, '-', NULL, 1, NULL, '2', 'JAKARTA', NULL, '414', NULL, NULL, NULL, NULL, '$2y$10$9z1SQanJRZ3ccdMGUKzGaOFKEKlFdeezwINJl1LbYEWl.9nm1Uc22', NULL, '0', 'JAKARTA', '2002-03-22', NULL, NULL),
(225, 'DA11840324', '-', NULL, 'ARINI DWI LESTARI, A.Md. Kep', '-', 2, 17, '083872117108', NULL, 1, NULL, '2', 'BREBES', NULL, '415', NULL, NULL, NULL, NULL, '$2y$10$oAf31rYu7cgyGhhkzqDEs.6Sp97pw1BJG0I3JO53lBOLki569d5zK', NULL, '0', 'BREBES', '2002-07-15', NULL, NULL),
(226, 'DA11850324', '-', NULL, 'NASTITI KARYA DEWI, A.Md. Kep', '-', 2, 17, '082120719950', NULL, 1, NULL, '2', 'BREBES', NULL, '416', NULL, NULL, NULL, NULL, '$2y$10$YkNhIACGFIeZn2NHHWxTDescoIuuAESXTtnvaKPME9SZS8iV.Zk4S', NULL, '0', 'BREBES', '2002-06-27', NULL, NULL),
(227, 'DA11900424', '-', NULL, 'DWI YULIANA SARTIKA, Amd. Kep', '-', 2, 17, '081902181119', NULL, 1, NULL, '2', 'BREBES', NULL, '417', NULL, NULL, NULL, NULL, '$2y$10$P7NvDYX/CCIUGsqjw0Bb8e0aSQ.7nt2Aq.kd5zQ.6upFw8Ki2V1Ri', NULL, '0', 'BREBES', '1996-07-30', NULL, NULL),
(228, 'DA11920424', '-', NULL, 'HADI FATKHUR RIANSYAH, Amd. Kep', '-', 2, 17, '085321668684', NULL, 1, NULL, '1', 'INDRAMAYU', NULL, '418', NULL, NULL, NULL, NULL, '$2y$10$qc8xQT5I5Gwm/KhtYgoMHOnpkFm644HQd1wU1a6AfjjmhPkkJF2lq', NULL, '0', 'INDRAMAYU', '2000-12-11', NULL, NULL),
(229, 'DA03690317', '-', NULL, 'BAEHAQI, dr, M.Sc, SP.RAD', '-', 2, 17, '-', NULL, 1, NULL, '1', 'BREBES', NULL, '419', NULL, NULL, NULL, NULL, '$2y$10$wEKizJSWFIoNU.3oJI6vTOmxXykqvw1/mSDK20f66pzR/sFID1Kka', NULL, '0', 'BREBES', '1971-01-03', NULL, NULL),
(230, 'DA04350817', '-', NULL, 'ISMI CAHYADI,Sp. THT-KL', '-', 2, 17, '087777040999', NULL, 1, NULL, '1', 'BREBES', NULL, '420', NULL, NULL, NULL, NULL, '$2y$10$P6PYI.YnckGE/Fa3bUl20ejGVSnDzU9qRjEbFQUp6XrVrDsU7n9My', NULL, '0', 'BREBES', '1983-05-10', NULL, NULL),
(231, 'DA04481017', '-', NULL, 'ARIFIANA RESTUTIHANDAYANI. Sp. KFR, dr', '-', 2, 17, '089658005582', NULL, 1, NULL, '2', 'BREBES', NULL, '421', NULL, NULL, NULL, NULL, '$2y$10$I/V/2lJbYTTKBLeYV3e4nO2s7Qb3IHPwpmPoDDZZQtYNeI8bfymre', NULL, '0', 'BREBES', '1973-03-26', NULL, NULL),
(232, 'DA05230418', '-', NULL, 'SATRIO KUSBANDONO, dr, Sp.PD', '-', 2, 17, '085640151429', NULL, 1, NULL, '1', 'BREBES', NULL, '422', NULL, NULL, NULL, NULL, '$2y$10$wpFW4VG4NeRGgKBPr5DyOeRzRLdVaSPgA47nWQg/u32WGB04gi3je', NULL, '0', 'BREBES', '1978-12-11', NULL, NULL),
(233, 'DA05520718', '-', NULL, 'NOVI ENDAH SULISTIYAWATI, dr, Sp.M', '-', 2, 17, '089685892977', NULL, 1, NULL, '2', 'BREBES', NULL, '423', NULL, NULL, NULL, NULL, '$2y$10$1TFXWRj0MvgPjfulLKa6IuCo1Sz8kZIkBRje/mGsa/Ny1j6de0Wca', NULL, '0', 'BREBES', '1979-11-06', NULL, NULL),
(234, 'DA06581119', '-', NULL, 'ROY INDRO LAKSONO, dr. Sp.PD', '-', 2, 17, '083139865739', NULL, 1, NULL, '1', 'BREBES', NULL, '424', NULL, NULL, NULL, NULL, '$2y$10$d30Ozcl5E9Ls9cL0bqyhg.jiyILR3X0tIgZnMPyZTaHhBbX2p1yeq', NULL, '0', 'BREBES', '1982-09-17', NULL, NULL),
(235, 'DA07230820', '-', NULL, 'Aditiawarman, dr, Sp.PD, KGH', '-', 2, 17, '08812645136', NULL, 1, NULL, '1', 'BREBES', NULL, '425', NULL, NULL, NULL, NULL, '$2y$10$VpwVeF/ZnxUrAf6mruPo1eRmrf6RV9JONDhxlT3zqEPZhV3PRs1pS', NULL, '0', 'BREBES', '1968-07-10', NULL, NULL),
(236, 'DA07281020', '-', NULL, 'MIFTAHUL CHUSNA, dr. Sp.PD', '-', 2, 17, '08567770170', NULL, 1, NULL, '2', 'BREBES', NULL, '426', NULL, NULL, NULL, NULL, '$2y$10$UF.yFS8Ys7eZKDIb2jWWWOSY.N83C3AIDe93CIRy5e4XJpxDvRcYq', NULL, '0', 'BREBES', '1987-07-19', NULL, NULL),
(237, 'DA08160921', '-', NULL, 'ABU AZHAR, dr. Sp. B', '-', 2, 17, '085641802120', NULL, 1, NULL, '1', 'BREBES', NULL, '427', NULL, NULL, NULL, NULL, '$2y$10$DFgXqdEiITsdJpHAIuK3V.2TOyceeHnep54lekB43XPoWeBnx8FNW', NULL, '0', 'BREBES', '1982-03-29', NULL, NULL),
(238, 'DA08341121', '-', NULL, 'AMALIA ADE DIAMITA. dr, Sp.An', '-', 2, 17, '081215526964', NULL, 1, NULL, '2', 'BREBES', NULL, '428', NULL, NULL, NULL, NULL, '$2y$10$YXfYk3ND5Znragd8Y9seR.XEnA75lZQ7CZhqhRlrfxMG1hD02g7wu', NULL, '0', 'BREBES', '1988-01-28', NULL, NULL),
(239, 'DA09010722', '-', NULL, 'FATA PRIHATSARI, dr. Sp.N', '-', 2, 17, '082329175630', NULL, 1, NULL, '2', 'TEGAL', NULL, '429', NULL, NULL, NULL, NULL, '$2y$10$7qUIEyP4U0Hu4cOG/x7VcuQWz1Y8j9VZTnNWSnBIJklYTWqdzUo5m', NULL, '0', 'TEGAL', '1987-03-14', NULL, NULL),
(240, 'DA09200922', '-', NULL, 'RAHADIAN FAISAL, dr. MS.c.Sp.PK', '-', 2, 17, '0881022642319', NULL, 1, NULL, '1', 'CIREBON', NULL, '430', NULL, NULL, NULL, NULL, '$2y$10$HYUcDCTsVYABhlv2jea3yuBE.f89szBmfrvcNNnyGZZxAc25bLZki', NULL, '0', 'CIREBON', '1990-09-10', NULL, NULL),
(241, 'DA09211022', '-', NULL, 'DHANY IRVANDI, dr. Sp.A', '-', 2, 17, '085328796560', NULL, 1, NULL, '1', 'BREBES', NULL, '431', NULL, NULL, NULL, NULL, '$2y$10$LrQMtHRss1.5G6t8qqKwte0R8lV6i/h1YRj4906nLGo/G017i43MC', NULL, '0', 'BREBES', '1989-03-08', NULL, NULL),
(242, 'DA09790423', '-', NULL, 'REZKY WINDA SARASWATY, dr. Sp.OT', '-', 2, 17, '058743945622', NULL, 1, NULL, '2', 'BREBES', NULL, '432', NULL, NULL, NULL, NULL, '$2y$10$Jpgwm5QBC.ApZlpKLeJ7mOU3gvQo4CEABL9RPVIAeKzJ1nRgIAgVm', NULL, '0', 'BREBES', '1987-11-21', NULL, NULL),
(243, 'DA11000124', '-', NULL, 'RADIAN ANOM WIRALABDA, dr., Sp. N', '-', 2, 17, '083861166425', NULL, 1, NULL, '1', 'BREBES', NULL, '433', NULL, NULL, NULL, NULL, '$2y$10$gQf0oWAhjFb74CAugMb//O3vF0ifL/Ew/bPFWERBzq92cPcmgUodO', NULL, '0', 'BREBES', '1989-04-24', NULL, NULL),
(244, 'DA11050124', '-', NULL, 'TRISNA YULIATI SYAFIIE, dr. Sp.OG', '-', 2, 17, '081818673839', NULL, 1, NULL, '2', 'BREBES', NULL, '434', NULL, NULL, NULL, NULL, '$2y$10$1yhnVIaxJRWs08Y4jwmC2uBObzYMpDpj3xDB2rJG6QTDZszNVnzxu', NULL, '0', 'BREBES', '1970-07-05', NULL, NULL),
(245, 'DA11300224', '-', NULL, 'BONI ADITIA, dr. Sp. B', '-', 2, 17, '085801232420', NULL, 1, NULL, '1', 'TEGAL', NULL, '435', NULL, NULL, NULL, NULL, '$2y$10$swAE8Ot0KGRtGRHLG9bixe/0r/wIP2My5W/RaCpSK.B3T5VX0NWju', NULL, '0', 'TEGAL', '1987-03-05', NULL, NULL),
(246, 'DA11310224', '-', NULL, 'FANDY HAZZY ALFATA, dr, Sp. JP', '-', 2, 17, '081280007945', NULL, 1, NULL, '1', 'CIANJUR', NULL, '436', NULL, NULL, NULL, NULL, '$2y$10$QoyE51wdk6Hn46P3Iv8.H.e23Jm9fqNhbaJKz8.fBbiLbH/O/4JMS', NULL, '0', 'CIANJUR', '1989-03-23', NULL, NULL),
(247, 'DA11360224', '-', NULL, 'ADITYA ALFARIZI, dr., Sp. P', '-', 2, 17, '085225300509', NULL, 1, NULL, '1', 'PEMALANG', NULL, '437', NULL, NULL, NULL, NULL, '$2y$10$Nm9djsHN4k8pjcNIOa2ZRuwZ1NNLzyyWu6Cgkm5mHdzIkImhsa1QG', NULL, '0', 'PEMALANG', '1991-01-24', NULL, NULL),
(248, 'DA06080219', '-', NULL, 'MOHAMAD KHOLID SOFIYUDIN, dr', '-', 2, 17, '-', NULL, 1, NULL, '1', 'CILACAP', NULL, '438', NULL, NULL, NULL, NULL, '$2y$10$2yT9BQJujQY5yNKLA8IFjutOU.fvORv0fCwlL1Vp3gtrukvujcmD.', NULL, '0', 'CILACAP', '1971-05-19', NULL, NULL),
(249, 'DA06220519', '-', NULL, 'MUHAMAD SUBCHAN PRASETIO, dr', '-', 2, 17, '081289838252', NULL, 1, NULL, '1', 'BREBES', NULL, '439', NULL, NULL, NULL, NULL, '$2y$10$RgdWed1I29H.JsL6bRfm1.5GHEzExWWS07UjBZSPmmSp4zbNFpTPa', NULL, '0', 'BREBES', '1991-09-16', NULL, NULL),
(250, 'DA07220920', '-', NULL, 'FAQIH BAWAZIR SUDRAJAT, dr', '-', 2, 17, '083861329086', NULL, 1, NULL, '1', 'BREBES', NULL, '440', NULL, NULL, NULL, NULL, '$2y$10$fQEZNDkcDPqG63LvxxJpve8rf0nB36ewpLQ5OIfj0nBZSu8H5HH9i', NULL, '0', 'BREBES', '1994-07-01', NULL, NULL),
(251, 'DA08820522', '-', NULL, 'RARAS PUTRI PERTIWI, dr', '-', 2, 17, '085601888938', NULL, 1, NULL, '2', 'BREBES', NULL, '441', NULL, NULL, NULL, NULL, '$2y$10$vbwdhJLlrDmAmfGI2jhdn.Y74l3S1zg4Lde51RK1Xl8R66svNhxgu', NULL, '0', 'BREBES', '1996-08-19', NULL, NULL),
(252, 'DA09030722', '-', NULL, 'NITA ALVUN AMALIA,dr', '-', 2, 17, '089626025462', NULL, 1, NULL, '2', 'JAKARTA', NULL, '442', NULL, NULL, NULL, NULL, '$2y$10$gH9GC52EmvFr/i1huDwsaubQGyS73oheuEO7v0D4K0Ev7BsG3Pdw6', NULL, '0', 'JAKARTA', '1993-11-07', NULL, NULL),
(253, 'DA09760323', '-', NULL, 'EDO PHURBO WICAKSONO, drg', '-', 2, 17, '085742630835', NULL, 1, NULL, '1', 'TEGAL', NULL, '443', NULL, NULL, NULL, NULL, '$2y$10$pFpeXjL/aD22ccRItOlH9O.aYtp56g9ZSnlafzrIYd/PqQWd4fY1.', NULL, '0', 'TEGAL', '1996-07-09', NULL, NULL),
(254, 'DA10190823', '-', NULL, 'KIKI NILASARI, dr', '-', 2, 17, '0895386965887', NULL, 1, NULL, '2', 'PATI', NULL, '444', NULL, NULL, NULL, NULL, '$2y$10$AUJVaK0hTAKGYf2r1vJDbu50toGoY6NmPAFyIUIX43URz4DEaY9wy', NULL, '0', 'PATI', '1997-01-04', NULL, NULL),
(255, 'DA10701123', '-', NULL, 'RAYMON FEBRIANDO NAINGGOLAN, dr', '-', 2, 17, '085727108260', NULL, 1, NULL, '1', 'BREBES', NULL, '445', NULL, NULL, NULL, NULL, '$2y$10$liqzp31Q3x9Pfbudu6aoLu.09vCQ0UBC0fum5A/0YovpzvDLcfhy.', NULL, '0', 'BREBES', '1994-02-02', NULL, NULL),
(256, 'DA10990124', '-', NULL, 'ULFAYOSI SONIA, dr', '-', 2, 17, '082314530800', NULL, 1, NULL, '2', 'BREBES', NULL, '446', NULL, NULL, NULL, NULL, '$2y$10$Nm..0PiYX0LQ11Nva9D9dOl9l/Of3pJF9zu8pglDBrJDW8g6ZTW/u', NULL, '0', 'BREBES', '1991-08-16', NULL, NULL),
(257, 'DA00370908', '-', NULL, 'ERNI HIDAYAH, S. KEP, Ns', '-', 2, 17, '087814516884', NULL, 1, NULL, '2', 'BREBES', NULL, '447', NULL, NULL, NULL, NULL, '$2y$10$TbU14wjyQAohEHZGwEDNxuUXOl5rcKa98W9d1MY8nshKjkPjIIbmC', NULL, '0', 'BREBES', '1985-07-19', NULL, NULL),
(258, 'DA04330817', '-', NULL, 'SITI UMROH, S.Kep.,Ns', '-', 2, 17, '0895396346812', NULL, 1, NULL, '2', 'BREBES', NULL, '448', NULL, NULL, NULL, NULL, '$2y$10$Q7j.99CTh4Jk5S3B40PbL.VBB22LJT2iaaScQoBN/e5sSFoWnhGgu', NULL, '0', 'BREBES', '1993-08-02', NULL, NULL),
(259, 'DA05190518', '-', NULL, 'MERINTA CAHYA WULANDARI, AMK', '-', 2, 17, '08882881421', NULL, 1, NULL, '2', 'BREBES', NULL, '449', NULL, NULL, NULL, NULL, '$2y$10$FVB00rYi9b6usjt1cpVYo.iFAEgTjNjswROiv.5UQ5/8uDs2eiZl.', NULL, '0', 'BREBES', '1996-05-28', NULL, NULL),
(260, 'DA07391120', '-', NULL, 'KUSWANTO, Amd. Kep', '-', 2, 17, '083213922239', NULL, 1, NULL, '1', 'BREBES', NULL, '450', NULL, NULL, NULL, NULL, '$2y$10$OQh7UcwrZWrlINvUOglu.OvVJgMdXxBj0p5WyRIZWCbo4BJVFOuhC', NULL, '0', 'BREBES', '1991-05-12', NULL, NULL),
(261, 'DA07780321', '-', NULL, 'DESTIA SINTIA MAHARANI, Amd., Kep', '-', 2, 17, '085800119110', NULL, 1, NULL, '2', 'BREBES', NULL, '451', NULL, NULL, NULL, NULL, '$2y$10$588t14nFOP9Jz7GQQoaHYeMEdaUamkPp94cnOhKjlhcv8nGMcHpZy', NULL, '0', 'BREBES', '1998-05-15', NULL, NULL),
(262, 'DA09040722', '-', NULL, 'KURNIA RIYADI, Amd. Kep', '-', 2, 17, '081312379004', NULL, 1, NULL, '1', 'INDRAMAYU', NULL, '452', NULL, NULL, NULL, NULL, '$2y$10$Ow/Hxyl8MZKbvO4w1.ZWOe6/jFsNj.Gvr76ZfeE6K4Rl/ij3AOTO2', NULL, '0', 'INDRAMAYU', '2000-01-09', NULL, NULL),
(263, 'DA11810324', '-', NULL, 'SULISTIANA WORO SUGIARTO, AMK', '-', 2, 17, '085875957237', NULL, 1, NULL, '2', 'BREBES', NULL, '453', NULL, NULL, NULL, NULL, '$2y$10$gxJjfoFYpARHlgrNnF4L0ODG7opsTt0.dK6iK63CX4n/TDW.rkr8i', NULL, '0', 'BREBES', '2024-03-25', NULL, NULL),
(264, 'DA11820324', '-', NULL, 'PURNAMA ALAM SUPRAPTO, AMK', '-', 2, 17, '087802917927', NULL, 1, NULL, '1', 'BREBES', NULL, '454', NULL, NULL, NULL, NULL, '$2y$10$APO1auSniFoUwCrP0iJl0.vYnd9j0yawsbpKIL4dD1hZu.Ofhd5tO', NULL, '0', 'BREBES', '2024-03-05', NULL, NULL),
(265, 'DA11830324', '-', NULL, 'PURNOMO, S.Kep., Ns', '-', 2, 17, '87830375509', NULL, 1, NULL, '1', 'BREBES', NULL, '455', NULL, NULL, NULL, NULL, '$2y$10$XMd1iykTBohhAc3DgcpR5OaJYX6hKez1HPwvEszwkVKJJLb2K1CQ.', NULL, '0', 'BREBES', '2024-03-25', NULL, NULL),
(266, 'DA06940320', '-', NULL, 'HADI NURWANTO, Amd. Kep', '-', 2, 17, '087725876603', NULL, 1, NULL, '1', 'BREBES', NULL, '456', NULL, NULL, NULL, NULL, '$2y$10$j39iQfwBjaGkXnNS6WJr5uioXx6nwW.7tp6/nFuhLaYOtEgGILjNy', NULL, '0', 'BREBES', '1994-07-09', NULL, NULL),
(267, 'DA07080520', '-', NULL, 'RIDWAN TAUFIQ, Amd. Kep', '-', 2, 17, '087877580217', NULL, 1, NULL, '1', 'TEGAL', NULL, '457', NULL, NULL, NULL, NULL, '$2y$10$Fy.TkohBQ0DIhkTw3YDjeuGbkIzovZSm9WA2zcxlRGGITVeBKTdqC', NULL, '0', 'TEGAL', '1995-05-01', NULL, NULL),
(268, 'DA07170620', '-', NULL, 'RESTU PRASETYO, Amd. Kep', '-', 2, 17, '081319458558', NULL, 1, NULL, '1', 'BREBES', NULL, '458', NULL, NULL, NULL, NULL, '$2y$10$duydk3V1axS0wRm.mSc7j.Km8FMs3hKTi.1uUAaPLQRKrB./ZrtrO', NULL, '0', 'BREBES', '1997-01-27', NULL, NULL),
(269, 'DA07311020', '-', NULL, 'IDA SOPIYANA, S.Kep., Ns', '-', 2, 17, '087836155715', NULL, 1, NULL, '2', 'BREBES', NULL, '459', NULL, NULL, NULL, NULL, '$2y$10$7NuOtynOnuGxfUXjOP.z..3/W5lBcO7htnYSne4Ll5LW.1BT0TNOi', NULL, '0', 'BREBES', '1997-02-07', NULL, NULL),
(270, 'DA08311121', '-', NULL, 'AZZAM AL GHIFARI, Amd. Kep', '-', 2, 17, '-', NULL, 1, NULL, '1', 'JAKARTA', NULL, '460', NULL, NULL, NULL, NULL, '$2y$10$D9gyEzPrWJWngfcH/EpTiOXcnWV9Wm2NE/KnhfjioAOtKZ7DaZ5pi', NULL, '0', 'JAKARTA', '2000-08-23', NULL, NULL),
(271, 'DA08660322', '-', NULL, 'SASMIASIH MARYATI, AMD. Kep', '-', 2, 17, '-', NULL, 1, NULL, '2', 'JAKARTA', NULL, '461', NULL, NULL, NULL, NULL, '$2y$10$HHc01Cm5sJhoN/gIJOjf7uasKRWCLRE.AT.1xkSp4n2aR90s5LkUK', NULL, '0', 'JAKARTA', '2001-01-18', NULL, NULL),
(272, 'DA09060822', '-', NULL, 'ANINDYA IMANI FAJAR R, S. KEP. NS', '-', 2, 17, '083865533730', NULL, 1, NULL, '2', 'BREBES', NULL, '462', NULL, NULL, NULL, NULL, '$2y$10$cYSuM4pdgF1rsiDoQMjoC.M2xPJUj6lY1jEiUmNcJq8FHBGDo9LUS', NULL, '0', 'BREBES', '1998-01-15', NULL, NULL),
(273, 'DA09501122', '-', NULL, 'NUR KHOFIFAH, AMD. KEP', '-', 2, 17, '081392023299', NULL, 1, NULL, '2', 'TEGAL', NULL, '463', NULL, NULL, NULL, NULL, '$2y$10$9xVcjrcEYyb6vzvezanhg.rvbOfK3SqBj7o/gj6r6wO86qu81HZbK', NULL, '0', 'TEGAL', '1999-11-06', NULL, NULL),
(274, 'DA09710223', '-', NULL, 'NIMAS ASRIATI, S.KEP.Ns', '-', 2, 17, '0817 7009 0094', NULL, 1, NULL, '2', 'BREBES', NULL, '464', NULL, NULL, NULL, NULL, '$2y$10$r4a.Pe0fHJmAxTeAmaagHuwY1KqYv/2NiYi9s9K708Ieg7DcRMx3u', NULL, '0', 'BREBES', '1999-07-19', NULL, NULL),
(275, 'DA11100124', '-', NULL, 'OLA YUNITA, A.Md. Kep', '-', 2, 17, '-', NULL, 1, NULL, '2', 'BANYUMAS', NULL, '465', NULL, NULL, NULL, NULL, '$2y$10$5XlznBZffsSW4QAhHsqnPeybRTUHcexTeCCV7TYTts8SS63BnTjrW', NULL, '0', 'BANYUMAS', '2002-06-12', NULL, NULL),
(276, 'DA03580217', '-', NULL, 'LILIS MAY UTAMI, A.Md.Keb', '-', 2, 17, '-', NULL, 1, NULL, '2', 'BREBES', NULL, '466', NULL, NULL, NULL, NULL, '$2y$10$Rk8rr7f2kBj6oPFdXDHAJevLRdMiI8.oGhL0gFKpjf88tQamgarKS', NULL, '0', 'BREBES', '1995-05-27', NULL, NULL),
(277, 'DA03890417', '-', NULL, 'RENITA, A.Md.Keb', '-', 2, 17, '-', NULL, 1, NULL, '2', 'CIREBON', NULL, '467', NULL, NULL, NULL, NULL, '$2y$10$Ki3f9o82inM/ouHgtCkNzev0RGXuoUBg93EOhJ4gjM6Pz4mEx9ixW', NULL, '0', 'CIREBON', '1993-06-14', NULL, NULL),
(278, 'DA04890118', '-', NULL, 'RUBIATUL ADDAWIYAH, Amd.Keb', '-', 2, 17, '083829762309', NULL, 1, NULL, '2', 'BREBES', NULL, '468', NULL, NULL, NULL, NULL, '$2y$10$qYPQz2EkfPMl.4yAjHW6Kei6VXlO6e3hiwlc2TbgX4uXxlaUylUAS', NULL, '0', 'BREBES', '1995-01-11', NULL, NULL),
(279, 'DA05320618', '-', NULL, 'FIKA SEVALIANA UTAMI A.Md.Keb', '-', 2, 17, '082130232153', NULL, 1, NULL, '2', 'INDRAMAYU', NULL, '469', NULL, NULL, NULL, NULL, '$2y$10$U.QFfFvgCC872.M.3uq18ux6Ia.lR3mxgA6uHLOt9iyAA1EQ9auLS', NULL, '0', 'INDRAMAYU', '1991-09-21', NULL, NULL),
(280, 'DA06040219', '-', NULL, 'CAHYATI, A.Md.Keb', '-', 2, 17, '089682314199', NULL, 1, NULL, '2', 'GROBOGAN', NULL, '470', NULL, NULL, NULL, NULL, '$2y$10$.lnp/7dgGV8i438ibRRdF.gfidBQITBk0XpffTFXGvER9kQF3.IrW', NULL, '0', 'GROBOGAN', '1996-09-24', NULL, NULL),
(281, 'DA06250519', '-', NULL, 'VINA NAFSI KHASANAH, A.Md.Keb', '-', 2, 17, '085724348280', NULL, 1, NULL, '2', 'BREBES', NULL, '471', NULL, NULL, NULL, NULL, '$2y$10$hv26Lf1yDwa13dSw2hSj3u1NtnsCv.XKsQq2EUp0IbPpobvAZUtxq', NULL, '0', 'BREBES', '1996-08-23', NULL, NULL),
(282, 'DA06390719', '-', NULL, 'LISTIOWATI, Amd. Keb', '-', 2, 17, '087877993899', NULL, 1, NULL, '2', 'BREBES', NULL, '472', NULL, NULL, NULL, NULL, '$2y$10$82eEMVymrlPcr8vdgVWZ.e5eT5oE9dOHdlUVULuKrfiiUFuMBjBxu', NULL, '0', 'BREBES', '1995-04-03', NULL, NULL),
(283, 'DA06410719', '-', NULL, 'ROSTINAH, Amd. Keb', '-', 2, 17, '081280146919', NULL, 1, NULL, '2', 'JAKARTA', NULL, '473', NULL, NULL, NULL, NULL, '$2y$10$hjiUiv0AHN6kuEpmcqTrhOmFbG3N8/.UqUm/e9Rh1e3OduKcghGSa', NULL, '0', 'JAKARTA', '1993-03-20', NULL, NULL),
(284, 'DA06641119', '-', NULL, 'PUSPITA PANGESTI, Amd. Keb', '-', 2, 17, '085523518812', NULL, 1, NULL, '2', 'BREBES', NULL, '474', NULL, NULL, NULL, NULL, '$2y$10$alQHxUCsUktIMtyIMxZsI.1m4ptrOsIbQzS8sumNKrlPhhacZrqoC', NULL, '0', 'BREBES', '1996-04-09', NULL, NULL),
(285, 'DA06910320', '-', NULL, 'ELMA ADELINA NOVIYANTI, Amd., Keb', '-', 2, 17, '085921802787', NULL, 1, NULL, '2', 'BREBES', NULL, '475', NULL, NULL, NULL, NULL, '$2y$10$RMOCElDBJTZIxuKN.XbODe3YdzQi6QcAf.d92U0CKBFIJ/zbJMxX6', NULL, '0', 'BREBES', '1997-01-07', NULL, NULL),
(286, 'DA07540121', '-', NULL, 'IIS DAHLIA, S.S.T.Keb', '-', 2, 17, '085880321190', NULL, 1, NULL, '2', 'BREBES', NULL, '476', NULL, NULL, NULL, NULL, '$2y$10$O1UDVaSQiIkFB.CeSgFJ0exF.djZMivs72sJjmPZxxXue3KoUbSbC', NULL, '0', 'BREBES', '1991-09-27', NULL, NULL),
(287, 'DA07940621', '-', NULL, 'LINA HERAWATI, Amd. Keb', '-', 2, 17, '-', NULL, 1, NULL, '2', 'BREBES', NULL, '477', NULL, NULL, NULL, NULL, '$2y$10$mMbA2BYob2wzusIsJoQqAOLD4Y01gBmBqPBYwWx2Tevvnw1NtPtE2', NULL, '0', 'BREBES', '1990-01-01', NULL, NULL),
(288, 'DA09050722', '-', NULL, 'FITRIYANI, Amd. Keb', '-', 2, 17, '089607581888', NULL, 1, NULL, '2', 'BANYUMAS', NULL, '478', NULL, NULL, NULL, NULL, '$2y$10$d6sZKXpecxfCmconh1lOH.N7WazMDM/1DewRYBXHc4V5bAprlexLG', NULL, '0', 'BANYUMAS', '1999-04-28', NULL, NULL),
(289, 'DA09311022', '-', NULL, 'SITI AMINAH,Amd. Keb', '-', 2, 17, '087888433631', NULL, 1, NULL, '2', 'BREBES', NULL, '479', NULL, NULL, NULL, NULL, '$2y$10$6bBe4j4FLgweJFlGQAO2BOVgigWcSQ.GcrYKUbr2mP7pKG7qxt6q2', NULL, '0', 'BREBES', '1993-01-20', NULL, NULL),
(290, 'DA09890523', '-', NULL, 'KURNIAWAN SETIANINGSIH, Amd. Keb', '-', 2, 17, '085786201307', NULL, 1, NULL, '2', 'BREBES', NULL, '480', NULL, NULL, NULL, NULL, '$2y$10$WbozXqlMK0XIIWGjFspicucaX557k.fUyPfTVVRKELDDsuGGS7.g6', NULL, '0', 'BREBES', '1999-04-04', NULL, NULL),
(291, 'DA00700709', '-', NULL, 'AKHMAD SYATORI, S.Kep., Ns', '-', 2, 17, '-', NULL, 1, NULL, '1', 'SLEMAN', NULL, '481', NULL, NULL, NULL, NULL, '$2y$10$mIVkS.EaWao3D9LrfTT94.JY5/s9JYuLtecVPq0.hJ1DzoWgj3vzK', NULL, '0', 'SLEMAN', '1984-07-04', NULL, NULL),
(292, 'DA00820210', '-', NULL, 'ERNA KURNIAWATI, S.Kep.,Ns', '-', 2, 17, '087890433044', NULL, 1, NULL, '2', 'BREBES', NULL, '482', NULL, NULL, NULL, NULL, '$2y$10$OOqDFUO9Wx8JwJpM8tDIRONpzRHaZQCEWa3jW02HJuLYdnP7wOCHq', NULL, '0', 'BREBES', '1985-04-14', NULL, NULL),
(293, 'DA00990211', '-', NULL, 'H. DIDING ROSEU,AMK', '-', 2, 17, '083871441277', NULL, 1, NULL, '1', 'CIREBON', NULL, '483', NULL, NULL, NULL, NULL, '$2y$10$SsewF9js6ymnznQq6DaKF.ogsyg.3E9ROBXoos/4UQdfw9x3QGVfi', NULL, '0', 'CIREBON', '1954-11-13', NULL, NULL),
(294, 'DA03060816', '-', NULL, 'MOCHAMAD YUNUS, AMK', '-', 2, 17, '-', NULL, 1, NULL, '1', 'BREBES', NULL, '484', NULL, NULL, NULL, NULL, '$2y$10$snGXBVR5o5XeV2NNfTCz3.Lvb4JTmvrH3BHB/mEC6Qhz5BLIVGrJi', NULL, '0', 'BREBES', '1982-03-27', NULL, NULL),
(295, 'DA03210916', '-', NULL, 'NUR AMBIA, A.Md.Kep', '-', 2, 17, '0895617873796', NULL, 1, NULL, '2', 'BREBES', NULL, '485', NULL, NULL, NULL, NULL, '$2y$10$TZY1XpDVMx64DQ0FiqpGCeHYsEObjDryI0aajAVYG/3XPOl7QA.pu', NULL, '0', 'BREBES', '1994-04-04', NULL, NULL),
(296, 'DA06010219', '-', NULL, 'ARIES RIDHWAN RIDHO, Amd. Kep', '-', 2, 17, '-', NULL, 1, NULL, '1', 'BREBES', NULL, '486', NULL, NULL, NULL, NULL, '$2y$10$JXS4QhF0y6iNaVzD2555Q.sY6l9Ddrt9kkpuqPXBrNTIi/GndU1Fy', NULL, '0', 'BREBES', '1994-05-26', NULL, NULL),
(297, 'DA06340719', '-', NULL, 'AGUS FAHRURI, A.Md.Kep', '-', 2, 17, '085726081338', NULL, 1, NULL, '1', 'BREBES', NULL, '487', NULL, NULL, NULL, NULL, '$2y$10$712KmFTb2msRRk3pIvFntO48IgR8DH7fsHwrw.8nUDxjJu7m4QYVu', NULL, '0', 'BREBES', '1991-08-22', NULL, NULL),
(298, 'DA06420819', '-', NULL, 'ADE NATYO NUGROHO, S.Kep. Ns', '-', 2, 17, '087830422672', NULL, 1, NULL, '1', 'TEGAL', NULL, '488', NULL, NULL, NULL, NULL, '$2y$10$ppS9nB/bKPdMLNIYezkHnOrLp9qXvqV7vd5mQsHDPUM53/I2wiEj6', NULL, '0', 'TEGAL', '1993-12-25', NULL, NULL),
(299, 'DA06780120', '-', NULL, 'AYU NADIA, Amd., Kep', '-', 2, 17, '082323123646', NULL, 1, NULL, '2', 'TEGAL', NULL, '489', NULL, NULL, NULL, NULL, '$2y$10$lgpYH/3TpRlZ/HMfFyvrmevfNZg4nUsz0j0fSWh/1KXLRkSIVSx2K', NULL, '0', 'TEGAL', '1998-03-14', NULL, NULL),
(300, 'DA08180921', '-', NULL, 'NURUL HIKMAH, Amd.Kep', '-', 2, 17, '081902606736', NULL, 1, NULL, '2', 'BREBES', NULL, '490', NULL, NULL, NULL, NULL, '$2y$10$nOw5wlUMGsr0Q2n0LqnmQOy10ikTK1uUAJiKxkFqPStNwSZfFtCEy', NULL, '0', 'BREBES', '1998-07-15', NULL, NULL),
(301, 'DA08210921', '-', NULL, 'FATIHATUN RAHMAH PUTRI, Amd.Kep', '-', 2, 17, '083113636235', NULL, 1, NULL, '2', 'BREBES', NULL, '491', NULL, NULL, NULL, NULL, '$2y$10$Y/QDstuiHUaG6TH0nCCChOp6wAnxcWPPmRuL3QGE109.ZL5Y5oIAa', NULL, '0', 'BREBES', '2000-07-15', NULL, NULL),
(302, 'DA09250922', '-', NULL, 'IMAM FAHREZI, Amd. Kep', '-', 2, 17, '081281341998', NULL, 1, NULL, '1', 'BREBES', NULL, '492', NULL, NULL, NULL, NULL, '$2y$10$RLmOODpxhrCL/mBvqkNFrOq2R8e4IiBG93f5RcYqPWAerVVgY.5O.', NULL, '0', 'BREBES', '2000-01-28', NULL, NULL),
(303, 'DA09690223', '-', NULL, 'RIZKIAN CAHYANING SETIO.S.KEP.NS', '-', 2, 17, '083192357629', NULL, 1, NULL, '1', 'BREBES', NULL, '493', NULL, NULL, NULL, NULL, '$2y$10$SD769r/yiR0WM5yyHjZjJu8xHDnaEIEDjSOG1/8Btqr.vvnZKuePG', NULL, '0', 'BREBES', '1998-03-24', NULL, NULL),
(304, 'DA10541023', '-', NULL, 'MYLISA YUSTISIA, S.KEP.Ns', '-', 2, 17, '085869978161', NULL, 1, NULL, '2', 'BREBES', NULL, '494', NULL, NULL, NULL, NULL, '$2y$10$V8C0C728jqKwL2MEHJDm6OAARLQXFok9iut4jwv3s2acK6r/Txn6e', NULL, '0', 'BREBES', '2000-08-29', NULL, NULL),
(305, 'DA10621123', '-', NULL, 'TRIYANI, Amd. Kep', '-', 2, 17, '082324668352', NULL, 1, NULL, '2', 'BREBES', NULL, '495', NULL, NULL, NULL, NULL, '$2y$10$f/rfHy8mC5dVV5wR1lmDS.0kh9/aIG.hP1CAIklywndCxWKkN.12G', NULL, '0', 'BREBES', '2000-10-04', NULL, NULL),
(306, 'DA10711123', '-', NULL, 'WISNU AFI LAELA, Amd. Kep', '-', 2, 17, '085795342121', NULL, 1, NULL, '2', 'BREBES', NULL, '496', NULL, NULL, NULL, NULL, '$2y$10$vuAeZ4OvgVkCR52qBK80X.cEA3Zsui.jtD9c8J93NjgmnmK0Tp6UC', NULL, '0', 'BREBES', '2001-12-08', NULL, NULL),
(307, 'DA10731123', '-', NULL, 'MUHAMMAD SYAMANHUDI, Amd. Kep', '-', 2, 17, '085643141738', NULL, 1, NULL, '1', 'BREBES', NULL, '497', NULL, NULL, NULL, NULL, '$2y$10$VhlWmCH9MqKJfMN22acVNOgCg6ugU2dgupswkULwUjTKkNN3zPfsO', NULL, '0', 'BREBES', '2000-10-10', NULL, NULL),
(308, 'DA12000524', '-', NULL, 'YOGA ADZI SAPUTRA, S.Tr. Kes', '-', 2, 17, '083817977136', NULL, 1, NULL, '1', 'BREBS', NULL, '498', NULL, NULL, NULL, NULL, '$2y$10$DRizK8jIQCL0rkOxl5Z0zuY0LEMhmwGbDgWaDP08e4e4PxzsgB3bi', NULL, '0', 'BREBS', '2000-11-03', NULL, NULL),
(309, 'DA00290908', '-', NULL, 'TEGUH WIWIEK AGUSTAMA, S.Kep., Ns', '-', 2, 17, '085775519607', NULL, 1, NULL, '2', 'BREBES', NULL, '499', NULL, NULL, NULL, NULL, '$2y$10$pWqF.fJIojv9bItIyQnF/uHBwzXVpJnXuJJSycVm1Gk4yrziXxxPO', NULL, '0', 'BREBES', '1980-08-15', NULL, NULL),
(310, 'DA01480214', '-', NULL, 'MAHMUDAH, S.KEP,. Ns', '-', 2, 17, '083136094473', NULL, 1, NULL, '2', 'BREBES', NULL, '500', NULL, NULL, NULL, NULL, '$2y$10$bibN220hl7Fpa4vsV1uIQeOK14qZG0BuIZSWUjL.sOhFCtm9Xebhu', NULL, '0', 'BREBES', '1988-06-02', NULL, NULL),
(311, 'DA03820317', '-', NULL, 'ASEP MAULANA, A.Md.Kep', '-', 2, 17, '081542067468', NULL, 1, NULL, '1', 'BREBES', NULL, '501', NULL, NULL, NULL, NULL, '$2y$10$N2FgzUlhXKvygTQ9gPLnV.oED0vPKduj6DJPrsTx9uRk6oD2RPFS6', NULL, '0', 'BREBES', '1993-04-22', NULL, NULL),
(312, 'DA07710321', '-', NULL, 'NUR HALIMAH, Amd. Keb', '-', 2, 17, '087782817595', NULL, 1, NULL, '2', 'BREBES', NULL, '502', NULL, NULL, NULL, NULL, '$2y$10$DGUS1ygSrUUpC9XrV8CW1Oz5IyX4SPSxsALMAojVFKOUFK1LYADjC', NULL, '0', 'BREBES', '1988-05-02', NULL, NULL),
(313, 'DA08420122', '-', NULL, 'RESTIKA YULI ASTUTI, Amd,Keb', '-', 2, 17, '08122991120', NULL, 1, NULL, '2', 'YOGYAKARTA', NULL, '503', NULL, NULL, NULL, NULL, '$2y$10$aRI5O9LH5FQ8qpjtSLz7NOKpo1tfTj0Y2O9Q37Uui8TWhXXN5Hup.', NULL, '0', 'YOGYAKARTA', '1992-07-06', NULL, NULL),
(314, 'DA08630322', '-', NULL, 'SRI WULANDARI, Amd. Keb', '-', 2, 17, '085742150760', NULL, 1, NULL, '2', 'BREBES', NULL, '504', NULL, NULL, NULL, NULL, '$2y$10$36ZKe/fnXdUeJAP5qvLt4u2IM8jweqKbdKsOBocN.twMPdldVW/Am', NULL, '0', 'BREBES', '1991-04-21', NULL, NULL),
(315, 'DA05600918', '-', NULL, 'ANDI LALA, Amd. Kep', '-', 2, 17, '085724259022', NULL, 1, NULL, '1', 'BREBES', NULL, '505', NULL, NULL, NULL, NULL, '$2y$10$Nm9FCf7umDMyWTnnNAlKre3BepN1XB4fxNaWAFs32WKfDCne1rwxe', NULL, '0', 'BREBES', '1994-06-18', NULL, NULL),
(316, 'DA07200720', '-', NULL, 'WARSINI, S. Kep., Ns', '-', 2, 17, '085747518791', NULL, 1, NULL, '2', 'BREBES', NULL, '506', NULL, NULL, NULL, NULL, '$2y$10$8mJfCTMGBMhNg2.rmf35r.Qe7Z5IonSBme5GsJjU.SBLBXVIEK6ou', NULL, '0', 'BREBES', '1989-09-27', NULL, NULL),
(317, 'DA07401120', '-', NULL, 'NUR YULIATI, S.Kep., Ns', '-', 2, 17, '081323842334', NULL, 1, NULL, '2', 'PEKALONGAN', NULL, '507', NULL, NULL, NULL, NULL, '$2y$10$UeVVId6ILTybV2iF0bf.aOTSRgFnGqqD20kFh5q2XNYlt50wWkl6e', NULL, '0', 'PEKALONGAN', '1997-07-29', NULL, NULL),
(318, 'DA09780423', '-', NULL, 'APRIANI YULIANTI, S.Kep.Ns', '-', 2, 17, '085726878604', NULL, 1, NULL, '2', 'BREBES', NULL, '508', NULL, NULL, NULL, NULL, '$2y$10$TQX2j15hD.8IEt5wSXcjcuAT1jjZCTjC55.KMN/4hwKadfeKNinAG', NULL, '0', 'BREBES', '1997-11-17', NULL, NULL),
(319, 'DA10320923', '-', NULL, 'MUHAMMAD FARHAN NAVIS, AMD. KEP', '-', 2, 17, '81902028763', NULL, 1, NULL, '1', 'BREBES', NULL, '509', NULL, NULL, NULL, NULL, '$2y$10$eAZEfUuUUI27gdF9/E1pbOTY0Rszj9GYRj9nqrj1yEaluS4q/uprG', NULL, '0', 'BREBES', '1999-09-04', NULL, NULL),
(320, 'DA10531023', '-', NULL, 'IDA FATMAWATI, S.KEP.Ns', '-', 2, 17, '-', NULL, 1, NULL, '2', 'BREBES', NULL, '510', NULL, NULL, NULL, NULL, '$2y$10$mz1duyl7s/eEnBXhyTq0bODb9EEce6FF01cxeODAM6m7OLOdJ./Ui', NULL, '0', 'BREBES', '1999-11-01', NULL, NULL),
(321, 'DA10561123', '-', NULL, 'NADIA ADHISA, Amd. Kep', '-', 2, 17, '085702609805', NULL, 1, NULL, '2', 'PEKALONGAN', NULL, '511', NULL, NULL, NULL, NULL, '$2y$10$7/2/tapq5P0GBMFGxg75aON8xPp6LE7aanGxAEMtK3aWxdWb3rrlW', NULL, '0', 'PEKALONGAN', '2002-10-01', NULL, NULL),
(322, 'DA10801223', '-', NULL, 'LIYUSRO AHMAD KENEDI, A.Md. Kep', '-', 2, 17, '085722843516', NULL, 1, NULL, '1', 'BANYUMAS', NULL, '512', NULL, NULL, NULL, NULL, '$2y$10$YfKybudvb./UHvMwy9PAue.R75FQS15wj/UovMu1DsD9n7eNcMFY6', NULL, '0', 'BANYUMAS', '2002-09-03', NULL, NULL),
(323, 'DA10970124', '-', NULL, 'ZAMZAM FAHLAPI, S. Kep., Ns', '-', 2, 17, '083176700206', NULL, 1, NULL, '1', 'BREBES', NULL, '513', NULL, NULL, NULL, NULL, '$2y$10$mpP8dUVilAcQaCzIezO1Ou.npxV1d641MqzfaFQkzmqkXtU.AzKCu', NULL, '0', 'BREBES', '2000-03-25', NULL, NULL),
(324, 'DA11080124', '-', NULL, 'SEPTYA NURFASIKHAH, A.Md. Kep', '-', 2, 17, '083870397766', NULL, 1, NULL, '2', 'BREBES', NULL, '514', NULL, NULL, NULL, NULL, '$2y$10$KeWLplg8fxHm/MxmdhyiY.WgMSj.Lx4GQVsgLtWqsEBzUHJ4UBdZO', NULL, '0', 'BREBES', '1999-09-13', NULL, NULL),
(325, 'DA11150124', '-', NULL, 'MOH. ALIF FATKHUROZAK, A.Md. Kep', '-', 2, 17, '081809199108', NULL, 1, NULL, '1', 'BREBES', NULL, '515', NULL, NULL, NULL, NULL, '$2y$10$lO6ITabBy7rFWCXAmwoAr.mVWIXrG7n2.Ih4CtH.d6nX28iANGtJ6', NULL, '0', 'BREBES', '2001-12-30', NULL, NULL),
(326, 'DA11290224', '-', NULL, 'INDRA SUTISNA, S. Kep., Ns', '-', 2, 17, '-', NULL, 1, NULL, '1', 'BREBES', NULL, '516', NULL, NULL, NULL, NULL, '$2y$10$YVFZvPOgEcKGMtVebXSKj.BmFf4oACQHpAcMuabu/dQlIRrZZJEqO', NULL, '0', 'BREBES', '1989-12-21', NULL, NULL),
(327, 'DA11930424', '-', NULL, 'TAUFIK NUR HIDAYAT Amd. Kep', '-', 2, 17, '-', NULL, 1, NULL, '1', 'JAKARTA', NULL, '517', NULL, NULL, NULL, NULL, '$2y$10$/Tjo/1eiV77bUiFsJbn9rePnW9RTfqRL93aEqhB5A0pR2O2OzGPY2', NULL, '0', 'JAKARTA', '1987-12-16', NULL, NULL),
(328, 'DA02510815', '-', NULL, 'PANDU DWI NUROHMAN, AMK', '-', 2, 17, '08955379197482', NULL, 1, NULL, '1', 'TEGAL', NULL, '518', NULL, NULL, NULL, NULL, '$2y$10$RjmE7TJhMFvXOkFM37hF5./eAXkY6PLBomzks1YKH856eiRd2R332', NULL, '0', 'TEGAL', '1992-02-22', NULL, NULL),
(329, 'DA08060721', '-', NULL, 'NUR LAELI, AMK', '-', 2, 17, '082116219217', NULL, 1, NULL, '2', 'Brebes', NULL, '519', NULL, NULL, NULL, NULL, '$2y$10$OddIBBjm4oFgqd.nr3dqcexMXcA63ttIJePROHW2dc4YEC29B4wNO', NULL, '0', 'Brebes', '1982-11-26', NULL, NULL),
(330, 'DA09080822', '-', NULL, 'RISA ASPIA, AMD. KEP', '-', 2, 17, '085601093020', NULL, 1, NULL, '2', 'CILACAP', NULL, '520', NULL, NULL, NULL, NULL, '$2y$10$/XT3b4F4wB8zg3cas31XsesGP0.XsWKAcftlLPba1sAZhH2aftBRq', NULL, '0', 'CILACAP', '2000-04-19', NULL, NULL),
(331, 'DA09120822', '-', NULL, 'LILIS RAHAYU, AMD. KEP', '-', 2, 17, '-', NULL, 1, NULL, '2', 'BANTUL', NULL, '521', NULL, NULL, NULL, NULL, '$2y$10$LIDjSrQICyS6Zk65FPIDP.MGBeRcsSsdGgxMf75PYNSVhouYOYN3u', NULL, '0', 'BANTUL', '1999-06-28', NULL, NULL),
(332, 'DA10080723', '-', NULL, 'NINING WINARTI, STr.Keb', '-', 2, 17, '08817652179', NULL, 1, NULL, '2', 'TEGAL', NULL, '522', NULL, NULL, NULL, NULL, '$2y$10$cWD1n/8y6k/iJ2B3TcxA0eNuFZQKVEYU2Uby5M6ZEAMCdZMijHd46', NULL, '0', 'TEGAL', '1993-12-11', NULL, NULL),
(333, 'DA10110723', '-', NULL, 'RINTHO ADE RAHARJO, S,KEP, Ns', '-', 2, 17, '085710016336', NULL, 1, NULL, '1', 'BREBES', NULL, '523', NULL, NULL, NULL, NULL, '$2y$10$l3.EXXsyCithdWD5wl93EOcsVtVfZAgB1dPLhZ7dHIUvcArtmyYFi', NULL, '0', 'BREBES', '1991-11-18', NULL, NULL),
(334, 'DA10350923', '-', NULL, 'AGNA KHOIRUNNISYA, A.Md.Keb', '-', 2, 17, '081214795380', NULL, 1, NULL, '2', 'KUNINGAN', NULL, '524', NULL, NULL, NULL, NULL, '$2y$10$WOiU6c6/U0WDDsDwb0I8Y.0euw5hMBlQfNDzNtVRR06gw4dOrsDmG', NULL, '0', 'KUNINGAN', '2001-05-29', NULL, NULL),
(335, 'DA10581123', '-', NULL, 'VITA SEKARWATI, Amd, Kep', '-', 2, 17, '081526100758', NULL, 1, NULL, '2', 'BREBES', NULL, '525', NULL, NULL, NULL, NULL, '$2y$10$q0nzKTWybnasd7FVLtp/RuZGMKbeQat32jhkCxrEfChlHU2fmIhCu', NULL, '0', 'BREBES', '2002-07-13', NULL, NULL),
(336, 'DA10591123', '-', NULL, 'MOH. ARDI IRVANTO, Amd. Kep', '-', 2, 17, '-', NULL, 1, NULL, '1', 'BREBES', NULL, '526', NULL, NULL, NULL, NULL, '$2y$10$5cewsj4vlf1fpBx88H6CeerIcUda.vc/dPyTRtfNCe89UdSXUX5Ha', NULL, '0', 'BREBES', '2001-06-18', NULL, NULL),
(337, 'DA10611123', '-', NULL, 'A. RIZQI MUBAROK, Amd. Kep', '-', 2, 17, '085602354633', NULL, 1, NULL, '1', 'BREBES', NULL, '527', NULL, NULL, NULL, NULL, '$2y$10$b2eMAnSZwUOa3usb97vzMOEBV8XOsEcLVz91uh.xg7NW.ipCjbIVm', NULL, '0', 'BREBES', '2002-05-04', NULL, NULL),
(338, 'DA10841223', '-', NULL, 'PUTRI LUTFIATUL ULUM, S. Kep., Ns', '-', 2, 17, '083115444155', NULL, 1, NULL, '2', 'BREBES', NULL, '528', NULL, NULL, NULL, NULL, '$2y$10$xqgJVmiI5706Tp4r7Zz7UuxYurG5XPeR2/8abKxDzFEuSRS.B0D7a', NULL, '0', 'BREBES', '1998-12-04', NULL, NULL),
(339, 'DA11070124', '-', NULL, 'SEFITA AYU MAHARANI, A.MD. KEP', '-', 2, 17, '083804170069', NULL, 1, NULL, '2', 'BREBES', NULL, '529', NULL, NULL, NULL, NULL, '$2y$10$gnCAAsDTu7mzU72YDKXSI.Y1BXLBxw/Xlxact0X31xpuPjK1jpnhu', NULL, '0', 'BREBES', '2002-09-30', NULL, NULL),
(340, 'DA11250124', '-', NULL, 'NOVA LAGARINDA KOTO, A.Md. Kep', '-', 2, 17, '083822034993', NULL, 1, NULL, '1', 'BREBES', NULL, '530', NULL, NULL, NULL, NULL, '$2y$10$Qu/NC3ra8Id4wgmN5WrPiu3BCg0/lGzrlbHbFHbuLBvsNBxcIhy6m', NULL, '0', 'BREBES', '2000-11-02', NULL, NULL),
(341, 'DA11350224', '-', NULL, 'SAFINAH SAADAH, S. Kep.Ns', '-', 2, 17, '083824339670', NULL, 1, NULL, '2', 'BREBES', NULL, '531', NULL, NULL, NULL, NULL, '$2y$10$5uRO4uvzKvS2VoIUDPxLsuC6Zu/O5mVDe5tN3MHo5VBTCgt4Og0Ne', NULL, '0', 'BREBES', '2000-03-03', NULL, NULL),
(342, 'DA11380224', '-', NULL, 'JOHAN AVIV MIFTAHUDIN, S. Kep., Ns', '-', 2, 17, '081542462137', NULL, 1, NULL, '1', 'BREBES', NULL, '532', NULL, NULL, NULL, NULL, '$2y$10$3iBv6Ic1pwLsWD0P3RVqHu8Vy5M23FmraI35dxAHYPoCzCgTps8Qq', NULL, '0', 'BREBES', '1997-10-03', NULL, NULL),
(343, 'DA11890424', '-', NULL, 'INTAN KUSUMAWARDHANI, Amd. Kep', '-', 2, 17, '0895340783257', NULL, 1, NULL, '2', 'BREBES', NULL, '533', NULL, NULL, NULL, NULL, '$2y$10$lOit5ZOovAesu9SbBvz1XODRMyCexADnWpxy6ofwUReVWzsUpS4zy', NULL, '0', 'BREBES', '2000-04-21', NULL, NULL),
(344, 'DA11990524', '-', NULL, 'DINDA SEPTIANINGRUM, S.Kep.,Ns', '-', 2, 17, '085643134750', NULL, 1, NULL, '2', 'BREBES', NULL, '534', NULL, NULL, NULL, NULL, '$2y$10$tY6eCvN0eaIsauER7uGKVey4KhnlSrMxCuVtToBTm2/eoAtH9kun.', NULL, '0', 'BREBES', '2000-09-16', NULL, NULL),
(345, 'DA12010524', '-', NULL, 'SITI NURHIDAYATI, AMK', '-', 2, 17, '085327335147', NULL, 1, NULL, '2', 'TEGAL', NULL, '535', NULL, NULL, NULL, NULL, '$2y$10$OtgWJXQA8IP5qlcdD.b7E.U4jII1GHK1ZJtGauUQZVn8HqjdN5Yma', NULL, '0', 'TEGAL', '1996-07-02', NULL, NULL),
(346, 'DA05140418', '-', NULL, 'NINA KHOIRUNNISA, A.Md.Keb', '-', 2, 17, '087890480491', NULL, 1, NULL, '2', 'BANDA ACEH', NULL, '536', NULL, NULL, NULL, NULL, '$2y$10$csys3XRqpyK3.gDgLcwRb.y6wKCrojeuPg1o9od3NXLcTKQnZu0Ii', NULL, '0', 'BANDA ACEH', '1989-04-13', NULL, NULL),
(347, 'DA05160418', '-', NULL, 'DEDEH WINARTI, Amd.Keb', '-', 2, 17, '087829527297', NULL, 1, NULL, '2', 'BREBES', NULL, '537', NULL, NULL, NULL, NULL, '$2y$10$QwFkOPxVMfmIAeqF.AtmtOH2MN8bMihqdfsHaqQfFMJMbI9ab9cYe', NULL, '0', 'BREBES', '1995-09-01', NULL, NULL),
(348, 'DA05450718', '-', NULL, 'NIKI TRI DEA, A.Md.Keb', '-', 2, 17, '085694249910', NULL, 1, NULL, '2', 'BREBES', NULL, '538', NULL, NULL, NULL, NULL, '$2y$10$UW5ynzdUdLxs0tbGVG9tourx7MtPiHi1gh9ZuW/VGk.Yv0fBVPaOS', NULL, '0', 'BREBES', '1994-08-02', NULL, NULL),
(349, 'DA06030219', '-', NULL, 'EKA SUCILAWATI, A.Md.Keb', '-', 2, 17, '081931438334', NULL, 1, NULL, '2', 'JAKARTA', NULL, '539', NULL, NULL, NULL, NULL, '$2y$10$iZYrZXU80b43CRCJHPpPuufFVYSvQkr.TzGX9pnRScHkIuq6R5/tm', NULL, '0', 'JAKARTA', '1994-02-24', NULL, NULL),
(350, 'DA06870220', '-', NULL, 'ELA FELAWATI, Amd. Keb', '-', 2, 17, '081803994518', NULL, 1, NULL, '2', 'BREBES', NULL, '540', NULL, NULL, NULL, NULL, '$2y$10$yZH7lIr0VSEE.sNdJcEsZOd0/cP4z4CfVQ742WnCnYgsR2Fn8yHMG', NULL, '0', 'BREBES', '1997-04-08', NULL, NULL),
(351, 'DA06960420', '-', NULL, 'DIAH NUR FITRI, Amd. Keb', '-', 2, 17, '-', NULL, 1, NULL, '2', 'FSG', NULL, '541', NULL, NULL, NULL, NULL, '$2y$10$bbJNIA3dEpatjp4KXn8kouIQN7JckqLo.nfHLrE/SXAyBY1P3tI1m', NULL, '0', 'FSG', '1994-03-18', NULL, NULL),
(352, 'DA07960621', '-', NULL, 'DEA KENNITA, Amd. Keb', '-', 2, 17, '085727023019', NULL, 1, NULL, '2', 'BREBES', NULL, '542', NULL, NULL, NULL, NULL, '$2y$10$JbYdi66qV9neI4CdMqkrd.1/ROR0szu0kqvjfNj8NUyqQNj/RzVmi', NULL, '0', 'BREBES', '1995-12-17', NULL, NULL),
(353, 'DA07970621', '-', NULL, 'RINDU SUSILOWATI, Amd. Keb', '-', 2, 17, '082240102615', NULL, 1, NULL, '2', 'BREBES', NULL, '543', NULL, NULL, NULL, NULL, '$2y$10$McaqH0oQO7SIXKHlmC4zF.5mOKJCKz5Lx8sOkq67N7rd/pC3Mz5KO', NULL, '0', 'BREBES', '1994-01-24', NULL, NULL),
(354, 'DA08140821', '-', NULL, 'SRI NUR LAELI, Amd., Keb', '-', 2, 17, '085727553230', NULL, 1, NULL, '2', 'BREBES', NULL, '544', NULL, NULL, NULL, NULL, '$2y$10$Ho7D20MuZK4v3bzeD5Iym.MqLo294xi2QRNKfK07mPWt2YQRRQcoG', NULL, '0', 'BREBES', '1998-07-02', NULL, NULL),
(355, 'DA08560222', '-', NULL, 'FATIN AFIFAH, Amd.Keb', '-', 2, 17, '083824720431', NULL, 1, NULL, '2', 'BREBES', NULL, '545', NULL, NULL, NULL, NULL, '$2y$10$tfcL/CJ7aG8Ekl1Yjfwq/.Iqbb34RcH813By2DBHkrCWPHIfB4OHK', NULL, '0', 'BREBES', '2001-01-08', NULL, NULL),
(356, 'DA08740322', '-', NULL, 'ADELIA, AMD. KEB', '-', 2, 17, '089658057813', NULL, 1, NULL, '2', 'BREBES', NULL, '546', NULL, NULL, NULL, NULL, '$2y$10$gY2wIFa6NP11OyVq6ysia.6A0.czNQqp3pjNNLdLNhHXL/Hs4POce', NULL, '0', 'BREBES', '2000-01-15', NULL, NULL),
(357, 'DA08950622', '-', NULL, 'ISTY NUR RAYSA, AMD. KEB', '-', 2, 17, '087700078335', NULL, 1, NULL, '2', 'BREBES', NULL, '547', NULL, NULL, NULL, NULL, '$2y$10$oe8yL.0kBqBW8XEVM2.NzuSTm24Zuti.uiS0vNgUgMp499MJk3qb6', NULL, '0', 'BREBES', '1991-04-12', NULL, NULL),
(358, 'DA09220922', '1545151', NULL, 'ANDINI AGUSTIN, Amd. Keb', '-', 2, 1, '08124554', NULL, 1, NULL, '2', 'PURWOREJO', NULL, '548', NULL, NULL, NULL, NULL, '$2y$10$70NP9MZfj5IJqwyQS6vuqu7G91alTgrAarpL6JdeYi/zaSwo39xi2', NULL, '0', 'PURWOREJO', '2001-08-28', '2024-07-02', 12),
(359, 'DA09571222', '-', NULL, 'IDA, AMD.KEB', '-', 2, 17, '0895320076266', NULL, 1, NULL, '2', 'BREBES', NULL, '549', NULL, NULL, NULL, NULL, '$2y$10$txmcn75B5uffFHzOZ2jdKOQsDvU8VZgXxP8krtENngTO0U70zeNyS', NULL, '0', 'BREBES', '1996-08-09', NULL, NULL),
(360, 'DA09581222', '-', NULL, 'KARMILAH, AMD. KEB', '-', 2, 17, '083839258010', NULL, 1, NULL, '2', 'BREBES', NULL, '550', NULL, NULL, NULL, NULL, '$2y$10$15YDDHY.Jv3rf0fWGWcP6.H95vNTrbIcQ5nndTcu.cx/0f1X40KeS', NULL, '0', 'BREBES', '1998-06-28', NULL, NULL),
(361, 'DA09800423', '-', NULL, 'ELOK FAUZIAH, S.Kep', '-', 2, 17, '085227263242', NULL, 1, NULL, '2', 'BREBES', NULL, '551', NULL, NULL, NULL, NULL, '$2y$10$ZSED3JeHnyT6cJcuSEY3hOQgka/48.m8ikqewAOUgXNqDKshnRC4y', NULL, '0', 'BREBES', '1998-10-12', NULL, NULL),
(362, 'DA10210923', '-', NULL, 'FIQY ARISTA JUNIAR, AMD. KEB', '-', 2, 17, '088239243287', NULL, 1, NULL, '2', 'BREBES', NULL, '552', NULL, NULL, NULL, NULL, '$2y$10$7dHNX1jQu9CtbLPrx0NWy.vNkAqKFR/X6UCIY2jFBvTuWHuU4h1dC', NULL, '0', 'BREBES', '2001-05-31', NULL, NULL),
(363, 'DA10250923', '-', NULL, 'FIRDA AMELIA,AMD. KEB', '-', 2, 17, '081567815651', NULL, 1, NULL, '2', 'BREBES', NULL, '553', NULL, NULL, NULL, NULL, '$2y$10$ug6bQ8ITLK7f/ZGk8RrIMeGlA3Q5xxa5ff/8S8SESM6RvJrzKGkxK', NULL, '0', 'BREBES', '2000-03-02', NULL, NULL),
(364, 'DA10260923', '-', NULL, 'ISNA NUR FAUZIYAH, AMD.KEB', '-', 2, 17, '081257877200', NULL, 1, NULL, '2', 'SURABAYA', NULL, '554', NULL, NULL, NULL, NULL, '$2y$10$OYBPS6IEWkOji1UeH3JgSeT8QGvhlxeVRxiWTDGvl6WM3pefqDYyW', NULL, '0', 'SURABAYA', '2001-03-04', NULL, NULL),
(365, 'DA10721123', '-', NULL, 'RINA AULIYA, Amd. Kep', '-', 2, 17, '081904492431', NULL, 1, NULL, '2', 'TEGAL', NULL, '555', NULL, NULL, NULL, NULL, '$2y$10$3yjhTWizEwrFDUJ6NgtYZO3Uc7Mf89POLmX/04UDGlcP1k1lg7a0C', NULL, '0', 'TEGAL', '2002-09-23', NULL, NULL),
(366, 'DA11160124', '-', NULL, 'RISA SETIANI, S.I.P', '-', 2, 17, '082191111411', NULL, 1, NULL, '2', 'MAKALE', NULL, '556', NULL, NULL, NULL, NULL, '$2y$10$UZqN17vXoSFuD7Sb5DTEDuICRv7/xD5JONvL.eSB9vv4N9sCl4Er.', NULL, '0', 'MAKALE', '1998-09-29', NULL, NULL),
(367, 'DA11170124', '-', NULL, 'TIKA HARTIKA, S.M', '-', 2, 17, '083822781617', NULL, 1, NULL, '2', 'BREBES', NULL, '557', NULL, NULL, NULL, NULL, '$2y$10$777aQa818U3dsXrbcHvBY.kvTLobo3HFZ7siLclESLOX3BDeMW4Tu', NULL, '0', 'BREBES', '1998-10-27', NULL, NULL),
(368, 'DA11410224', '-', NULL, 'LULUT MUTIARA', '-', 2, 17, '087845775867', NULL, 1, NULL, '2', 'BREBES', NULL, '558', NULL, NULL, NULL, NULL, '$2y$10$wHe.8Kk2paplab9Y7NPW2OWgMaJhIMNjyKdzRY9nDm5mXMEffKK8C', NULL, '0', 'BREBES', '2000-04-03', NULL, NULL),
(369, 'DA06820220', '-', NULL, 'EKA ALFINITA MULYANTO, Amd. Kep', '-', 2, 17, '083822880349', NULL, 1, NULL, '2', 'BREBES', NULL, '559', NULL, NULL, NULL, NULL, '$2y$10$4Mf6wAtVSxZWWMyCV/FKjeP2zC6MrYa7LT2sCh3aToE1J2PwN2mTS', NULL, '0', 'BREBES', '1997-03-16', NULL, NULL),
(370, 'DA08530222', '-', NULL, 'NURFITASARI, Amd. Keb', '-', 2, 17, '083113848436', NULL, 1, NULL, '2', 'BREBES', NULL, '560', NULL, NULL, NULL, NULL, '$2y$10$zwJrb3qzKFrP0FwrK6b7hOj3khQhit2G.HcC5ef3CJgalYc8GYuMq', NULL, '0', 'BREBES', '1996-04-24', NULL, NULL),
(371, 'DA09471122', '-', NULL, 'FEBY TIARA RISNA, AMD. KEP', '-', 2, 17, '088806098061', NULL, 1, NULL, '2', 'TEGAL', NULL, '561', NULL, NULL, NULL, NULL, '$2y$10$bXI/2Zt6oyM7MsE/fDNdBexgz.3qSy58gEbEN0KcsneWCkekTcLPe', NULL, '0', 'TEGAL', '2001-02-24', NULL, NULL),
(372, 'DA09561222', '-', NULL, 'HESTI OKTAVIANI, S.Kep.,Ns', '-', 2, 17, '085820162991', NULL, 1, NULL, '2', 'BREBES', NULL, '562', NULL, NULL, NULL, NULL, '$2y$10$yZBdAgDgKFuTG/HR90S2f.p0MghI0MKmTwJ/NQpaaVKGg9qDlI2hO', NULL, '0', 'BREBES', '1998-10-25', NULL, NULL),
(373, 'DA09670223', '-', NULL, 'NANI ALFINA,AMD.KEP', '-', 2, 17, '085293909872', NULL, 1, NULL, '2', 'PEKALONGAN', NULL, '563', NULL, NULL, NULL, NULL, '$2y$10$leO29SbTtaBjHWQtWvHwou6OHaXH9GPBE2QQ6POAEGTOngUlmEMZO', NULL, '0', 'PEKALONGAN', '2000-11-26', NULL, NULL),
(374, 'DA10120723', '-', NULL, 'FERA NINDI NOVIANA, AMD. KEB', '-', 2, 17, '087877969289', NULL, 1, NULL, '2', 'BREBES', NULL, '564', NULL, NULL, NULL, NULL, '$2y$10$wBd9Auhnj4eYyuXgx/lmdOg41G0cS9BnaAcHwLZFqLGqfzC9kurr6', NULL, '0', 'BREBES', '1990-11-29', NULL, NULL),
(375, 'DA10371023', '-', NULL, 'DHEA NUR ALFIAN, S.KEP.Ns', '-', 2, 17, '087750143430', NULL, 1, NULL, '1', 'BREBES', NULL, '565', NULL, NULL, NULL, NULL, '$2y$10$jl5F0hWUlqUBwh7LVQ..8u0UAWo9Zc.rL3u1PsroP/F1ZOV2Sd/qq', NULL, '0', 'BREBES', '2000-12-04', NULL, NULL),
(376, 'DA10381023', '-', NULL, 'CITA UTAMI,S.KEP.Ns', '-', 2, 17, '082314813139', NULL, 1, NULL, '2', 'TEGAL', NULL, '566', NULL, NULL, NULL, NULL, '$2y$10$LiyhiFtm3.rKiWWgskw5H.1txnT7QbH6Hga/SORnXTGaekR3J/jy2', NULL, '0', 'TEGAL', '2000-04-18', NULL, NULL),
(377, 'DA10571123', '-', NULL, 'BERLIANA RIRY RAHMAWATY, Amd. Kep', '-', 2, 17, '087730211661', NULL, 1, NULL, '2', 'CIREBON', NULL, '567', NULL, NULL, NULL, NULL, '$2y$10$NZg/YLkRo/kTNFLiSyt2quErfudXjSCttoh2810jvP6XyokhLQbKu', NULL, '0', 'CIREBON', '2002-10-04', NULL, NULL),
(378, 'DA10661123', '-', NULL, 'MELA YULI WIJAYANTI, Amd. Kep', '-', 2, 17, '083834648642', NULL, 1, NULL, '2', 'BREBES', NULL, '568', NULL, NULL, NULL, NULL, '$2y$10$SZRwA5kjSRWqohI5K9vtceZTUnssHr7GeqqtPIRBWY7a6qB8H6l/C', NULL, '0', 'BREBES', '1999-07-24', NULL, NULL),
(379, 'DA10821223', '-', NULL, 'ADLY AFRIAN, A.Md. Kep', '-', 2, 17, '085742806530', NULL, 1, NULL, '1', 'BREBES', NULL, '569', NULL, NULL, NULL, NULL, '$2y$10$QkyI3J.T/4/WZiNQvXU.4uf5Ar7Ea9nEGg50g.WtphBJ1498Wo7gC', NULL, '0', 'BREBES', '2002-01-25', NULL, NULL),
(380, 'DA10861223', '-', NULL, 'FARHAN DWI YULIANTO, S. Kep., Ns', '-', 2, 17, '082120855770', NULL, 1, NULL, '1', 'BREBES', NULL, '570', NULL, NULL, NULL, NULL, '$2y$10$a2Z5xZbt68hpm3H6vhLrmeaKQP2AkJMzj4sI6ytweLUuCQmmSmhVa', NULL, '0', 'BREBES', '2000-07-19', NULL, NULL);
INSERT INTO `t_ptk` (`id_ptk`, `nip`, `nik`, `nuptk`, `nama_ptk`, `nama_panggilan`, `id_jenis_ptk`, `id_divisi`, `no_hp`, `email`, `status_ptk`, `kode_tahun_ajaran`, `kd_jenis_kelamin`, `alamat`, `nomor_rfid`, `nomor_absensi`, `token_chat`, `urut`, `nominal`, `photo`, `password`, `KETERANGAN_ABSEN`, `status_absensi`, `tempat_lahir`, `tgl_lahir`, `tgl_join`, `batas_cuti`) VALUES
(381, 'DA11020124', '-', NULL, 'RANGGA KURNIAWAN, A. Md. Kep', '-', 2, 17, '083187637004', NULL, 1, NULL, '1', 'BREBES', NULL, '571', NULL, NULL, NULL, NULL, '$2y$10$VTSYSYfXtZbA1v3U42/wkODcKK0BqXF5L9YT40aB1dL9X.BDtxF0.', NULL, '0', 'BREBES', '2000-06-29', NULL, NULL),
(382, 'DA11060124', '-', NULL, 'DESTIANA PUTRI MUNINGTYAS, S. KEP., NS', '-', 2, 17, '08976519697', NULL, 1, NULL, '2', 'TEGAL', NULL, '572', NULL, NULL, NULL, NULL, '$2y$10$hfLk3tTc9dgAZurIwaB9YOYaUEztwGMjObS7/6ebYhsNQK7TR/8pa', NULL, '0', 'TEGAL', '1995-12-27', NULL, NULL),
(383, 'DA11110124', '-', NULL, 'MEGI SARI ANGGRAYNI, A.Md. Kep', '-', 2, 17, '087830333297', NULL, 1, NULL, '2', 'PEMALANG', NULL, '573', NULL, NULL, NULL, NULL, '$2y$10$2fbtPQFMmyk4iWPs8EEquuDGLfe0rWHwcGnGI0U40IWWAPKX5p626', NULL, '0', 'PEMALANG', '2001-05-30', NULL, NULL),
(384, 'DA11120124', '-', NULL, 'NUR UMAMUL FAHROZI, A.Md. Kep', '-', 2, 17, '0859138548703', NULL, 1, NULL, '1', 'BREBES', NULL, '574', NULL, NULL, NULL, NULL, '$2y$10$dAdfcD6KJN6q/VSK1P6eE..pHXbhYdoQqcb4U1iCfuSmy0Tja6h56', NULL, '0', 'BREBES', '2002-09-05', NULL, NULL),
(385, 'DA11210124', '-', NULL, 'RINGGI AULIA, A.Md. Kep', '-', 2, 17, '082327304091', NULL, 1, NULL, '2', 'PEKALONGAN', NULL, '575', NULL, NULL, NULL, NULL, '$2y$10$TbFrLgSGEk/GpwLN5MuWU.Y98B5obVT3HsMSeJLuCyVWEEy5VtAqu', NULL, '0', 'PEKALONGAN', '2002-08-12', NULL, NULL),
(386, 'DA11220124', '-', NULL, 'FATIA RAHMA, A.Md. Kep', '-', 2, 17, '083839075323', NULL, 1, NULL, '2', 'BREBES', NULL, '576', NULL, NULL, NULL, NULL, '$2y$10$PYp.CiARrVlbjPKOHGx2seVX.13BgOL5N8gA.WqhMf58qQopGveKG', NULL, '0', 'BREBES', '2002-02-03', NULL, NULL),
(387, 'DA11910424', '-', NULL, 'AGUS SUBANDI, Amd. Kep', '-', 2, 17, '083147485711', NULL, 1, NULL, '1', 'BREBES', NULL, '577', NULL, NULL, NULL, NULL, '$2y$10$efpno8iA6ns5QK3YCls2UuYpom/.xTFhBABx2YWS2nrp0tkUuSXL2', NULL, '0', 'BREBES', '1995-08-03', NULL, NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `t_setting_aplikasi`
--

CREATE TABLE `t_setting_aplikasi` (
  `id_setting` int(2) NOT NULL,
  `nm_aplikasi` varchar(50) NOT NULL,
  `jam_lembur` int(11) DEFAULT NULL,
  `jml_cuti` int(11) DEFAULT NULL,
  `file` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `t_setting_aplikasi`
--

INSERT INTO `t_setting_aplikasi` (`id_setting`, `nm_aplikasi`, `jam_lembur`, `jml_cuti`, `file`) VALUES
(1, 'APLIKASI ABSENSI', 1, 0, '1716632106_676258bb35bd681f16da.png');

-- --------------------------------------------------------

--
-- Struktur dari tabel `t_total_point`
--

CREATE TABLE `t_total_point` (
  `id_total_point` int(11) NOT NULL,
  `id_ptk` int(11) NOT NULL,
  `bln` int(11) NOT NULL,
  `thn` int(11) NOT NULL,
  `jml_point` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `t_total_point`
--

INSERT INTO `t_total_point` (`id_total_point`, `id_ptk`, `bln`, `thn`, `jml_point`) VALUES
(2, 5, 10, 2023, 20),
(3, 6, 10, 2023, 10);

-- --------------------------------------------------------

--
-- Struktur dari tabel `t_user`
--

CREATE TABLE `t_user` (
  `id_user` int(5) NOT NULL,
  `username` varchar(30) NOT NULL,
  `password` varchar(300) NOT NULL,
  `nama` varchar(50) NOT NULL,
  `level` int(2) NOT NULL,
  `foto` varchar(300) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `t_user`
--

INSERT INTO `t_user` (`id_user`, `username`, `password`, `nama`, `level`, `foto`) VALUES
(1, 'andi@gmail.com', '$2y$10$c9y4bSQgqFfSuABXTQEF4OPuT1QAlfyvTLHDgSQ2O8wTtdUXbVASO', 'Andik Susatyo', 1, '1705974609_c8dee4e5d28cffe90094.png');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `absen_mengajar`
--
ALTER TABLE `absen_mengajar`
  ADD PRIMARY KEY (`id_mengajar`);

--
-- Indeks untuk tabel `ajuan_ganti_shift`
--
ALTER TABLE `ajuan_ganti_shift`
  ADD PRIMARY KEY (`id_ajuan`);

--
-- Indeks untuk tabel `ajuan_ijin`
--
ALTER TABLE `ajuan_ijin`
  ADD PRIMARY KEY (`id_ajuan`);

--
-- Indeks untuk tabel `ajuan_ijin_jamkerja`
--
ALTER TABLE `ajuan_ijin_jamkerja`
  ADD PRIMARY KEY (`id_ajuan`);

--
-- Indeks untuk tabel `ajuan_lembur`
--
ALTER TABLE `ajuan_lembur`
  ADD PRIMARY KEY (`id_ajuan`);

--
-- Indeks untuk tabel `cuti`
--
ALTER TABLE `cuti`
  ADD PRIMARY KEY (`id_cuti`);

--
-- Indeks untuk tabel `gaji`
--
ALTER TABLE `gaji`
  ADD PRIMARY KEY (`id_gaji`),
  ADD UNIQUE KEY `id_ptk` (`id_ptk`,`id_kat_gaji`,`bln`,`thn`);

--
-- Indeks untuk tabel `gaji_approve`
--
ALTER TABLE `gaji_approve`
  ADD PRIMARY KEY (`id_approve`),
  ADD UNIQUE KEY `id_ptk` (`id_ptk`,`bln`,`thn`);

--
-- Indeks untuk tabel `jadwal_absen`
--
ALTER TABLE `jadwal_absen`
  ADD PRIMARY KEY (`id_jadwal`),
  ADD UNIQUE KEY `id_ptk` (`id_ptk`,`tgl_jadwal`);

--
-- Indeks untuk tabel `kontrak`
--
ALTER TABLE `kontrak`
  ADD PRIMARY KEY (`id_kontrak`);

--
-- Indeks untuk tabel `libur`
--
ALTER TABLE `libur`
  ADD PRIMARY KEY (`id_libur`);

--
-- Indeks untuk tabel `libur_besar`
--
ALTER TABLE `libur_besar`
  ADD PRIMARY KEY (`id_liburbesar`);

--
-- Indeks untuk tabel `manajer`
--
ALTER TABLE `manajer`
  ADD PRIMARY KEY (`id_manajer`);

--
-- Indeks untuk tabel `manajer_line`
--
ALTER TABLE `manajer_line`
  ADD PRIMARY KEY (`id_line`);

--
-- Indeks untuk tabel `r_divisi`
--
ALTER TABLE `r_divisi`
  ADD PRIMARY KEY (`id_divisi`);

--
-- Indeks untuk tabel `r_hari`
--
ALTER TABLE `r_hari`
  ADD PRIMARY KEY (`id_hari`);

--
-- Indeks untuk tabel `r_jenis_kontrak`
--
ALTER TABLE `r_jenis_kontrak`
  ADD PRIMARY KEY (`id_jenis_kontrak`);

--
-- Indeks untuk tabel `r_jenis_ptk`
--
ALTER TABLE `r_jenis_ptk`
  ADD PRIMARY KEY (`id_jenis_ptk`);

--
-- Indeks untuk tabel `r_kat_gaji`
--
ALTER TABLE `r_kat_gaji`
  ADD PRIMARY KEY (`id_kat_gaji`);

--
-- Indeks untuk tabel `r_kondisi`
--
ALTER TABLE `r_kondisi`
  ADD PRIMARY KEY (`id_kondisi`);

--
-- Indeks untuk tabel `r_lokasi`
--
ALTER TABLE `r_lokasi`
  ADD PRIMARY KEY (`id_lokasi`);

--
-- Indeks untuk tabel `r_shift`
--
ALTER TABLE `r_shift`
  ADD PRIMARY KEY (`id_shift`);

--
-- Indeks untuk tabel `r_tapel`
--
ALTER TABLE `r_tapel`
  ADD PRIMARY KEY (`id_tapel`);

--
-- Indeks untuk tabel `tweb_command_adms`
--
ALTER TABLE `tweb_command_adms`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `tweb_log_command_adms`
--
ALTER TABLE `tweb_log_command_adms`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `tweb_mesin`
--
ALTER TABLE `tweb_mesin`
  ADD PRIMARY KEY (`ID`);

--
-- Indeks untuk tabel `tweb_pegawai_absen`
--
ALTER TABLE `tweb_pegawai_absen`
  ADD PRIMARY KEY (`NO_INDUK`,`TANGGAL_ABSEN`,`STATUS`);

--
-- Indeks untuk tabel `tweb_pegawai_hadir`
--
ALTER TABLE `tweb_pegawai_hadir`
  ADD PRIMARY KEY (`NO_INDUK`,`TANGGAL`,`STATUS`) USING BTREE;

--
-- Indeks untuk tabel `t_anggota_shift`
--
ALTER TABLE `t_anggota_shift`
  ADD PRIMARY KEY (`id_anggota_shift`);

--
-- Indeks untuk tabel `t_lembur`
--
ALTER TABLE `t_lembur`
  ADD PRIMARY KEY (`id_lembur`),
  ADD UNIQUE KEY `id_ptk` (`id_ptk`,`tgl_lembur`);

--
-- Indeks untuk tabel `t_point`
--
ALTER TABLE `t_point`
  ADD PRIMARY KEY (`id_point`),
  ADD UNIQUE KEY `id_ptk` (`id_ptk`,`tgl_point`);

--
-- Indeks untuk tabel `t_ptk`
--
ALTER TABLE `t_ptk`
  ADD PRIMARY KEY (`id_ptk`);

--
-- Indeks untuk tabel `t_setting_aplikasi`
--
ALTER TABLE `t_setting_aplikasi`
  ADD PRIMARY KEY (`id_setting`);

--
-- Indeks untuk tabel `t_total_point`
--
ALTER TABLE `t_total_point`
  ADD PRIMARY KEY (`id_total_point`);

--
-- Indeks untuk tabel `t_user`
--
ALTER TABLE `t_user`
  ADD PRIMARY KEY (`id_user`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `absen_mengajar`
--
ALTER TABLE `absen_mengajar`
  MODIFY `id_mengajar` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `ajuan_ganti_shift`
--
ALTER TABLE `ajuan_ganti_shift`
  MODIFY `id_ajuan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `ajuan_ijin`
--
ALTER TABLE `ajuan_ijin`
  MODIFY `id_ajuan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT untuk tabel `ajuan_ijin_jamkerja`
--
ALTER TABLE `ajuan_ijin_jamkerja`
  MODIFY `id_ajuan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `ajuan_lembur`
--
ALTER TABLE `ajuan_lembur`
  MODIFY `id_ajuan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT untuk tabel `cuti`
--
ALTER TABLE `cuti`
  MODIFY `id_cuti` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT untuk tabel `gaji`
--
ALTER TABLE `gaji`
  MODIFY `id_gaji` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=81;

--
-- AUTO_INCREMENT untuk tabel `gaji_approve`
--
ALTER TABLE `gaji_approve`
  MODIFY `id_approve` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT untuk tabel `jadwal_absen`
--
ALTER TABLE `jadwal_absen`
  MODIFY `id_jadwal` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=767;

--
-- AUTO_INCREMENT untuk tabel `kontrak`
--
ALTER TABLE `kontrak`
  MODIFY `id_kontrak` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT untuk tabel `libur`
--
ALTER TABLE `libur`
  MODIFY `id_libur` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `libur_besar`
--
ALTER TABLE `libur_besar`
  MODIFY `id_liburbesar` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT untuk tabel `manajer`
--
ALTER TABLE `manajer`
  MODIFY `id_manajer` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `manajer_line`
--
ALTER TABLE `manajer_line`
  MODIFY `id_line` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT untuk tabel `r_divisi`
--
ALTER TABLE `r_divisi`
  MODIFY `id_divisi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `r_hari`
--
ALTER TABLE `r_hari`
  MODIFY `id_hari` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `r_jenis_kontrak`
--
ALTER TABLE `r_jenis_kontrak`
  MODIFY `id_jenis_kontrak` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `r_jenis_ptk`
--
ALTER TABLE `r_jenis_ptk`
  MODIFY `id_jenis_ptk` tinyint(4) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT untuk tabel `r_kat_gaji`
--
ALTER TABLE `r_kat_gaji`
  MODIFY `id_kat_gaji` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT untuk tabel `r_kondisi`
--
ALTER TABLE `r_kondisi`
  MODIFY `id_kondisi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `r_lokasi`
--
ALTER TABLE `r_lokasi`
  MODIFY `id_lokasi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `r_shift`
--
ALTER TABLE `r_shift`
  MODIFY `id_shift` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `r_tapel`
--
ALTER TABLE `r_tapel`
  MODIFY `id_tapel` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `tweb_command_adms`
--
ALTER TABLE `tweb_command_adms`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT untuk tabel `tweb_log_command_adms`
--
ALTER TABLE `tweb_log_command_adms`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2642;

--
-- AUTO_INCREMENT untuk tabel `tweb_mesin`
--
ALTER TABLE `tweb_mesin`
  MODIFY `ID` smallint(6) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT untuk tabel `t_anggota_shift`
--
ALTER TABLE `t_anggota_shift`
  MODIFY `id_anggota_shift` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT untuk tabel `t_lembur`
--
ALTER TABLE `t_lembur`
  MODIFY `id_lembur` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT untuk tabel `t_point`
--
ALTER TABLE `t_point`
  MODIFY `id_point` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- AUTO_INCREMENT untuk tabel `t_ptk`
--
ALTER TABLE `t_ptk`
  MODIFY `id_ptk` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=388;

--
-- AUTO_INCREMENT untuk tabel `t_setting_aplikasi`
--
ALTER TABLE `t_setting_aplikasi`
  MODIFY `id_setting` int(2) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `t_total_point`
--
ALTER TABLE `t_total_point`
  MODIFY `id_total_point` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `t_user`
--
ALTER TABLE `t_user`
  MODIFY `id_user` int(5) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
