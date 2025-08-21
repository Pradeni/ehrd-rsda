<?php

namespace App\Controllers;

use CodeIgniter\Controller;
use PhpOffice\PhpSpreadsheet\Spreadsheet;  // Untuk Spreadsheet
use PhpOffice\PhpSpreadsheet\Writer\Xlsx;  // Untuk menulis file Excel

class Rekap extends Controller
{
    public function export()
    {
        $db = \Config\Database::connect();

        // Ambil data dari form
        $tgl1 = $this->request->getPost('tgl1');
        $tgl2 = $this->request->getPost('tgl2');

        // Query untuk mendapatkan data lembur sesuai dengan tanggal dengan pengelompokan per pegawai
        $builder = $db->table('ajuan_lembur a');
        $builder->select('p.nip, p.nama_ptk, r.nama_jenis_ptk, 
            SUM(TIMESTAMPDIFF(MINUTE, a.jam1, a.jam2) - 60) as totalMenitLembur');
        $builder->join('t_ptk p', 'a.id_ptk = p.id_ptk');
        $builder->join('r_jenis_ptk r', 'p.id_jenis_ptk = r.id_jenis_ptk', 'left');
        $builder->where('a.tgl_pengajuan >=', $tgl1);
        $builder->where('a.tgl_pengajuan <=', $tgl2);
        $builder->where('a.sts_ajuan', 2); // Pastikan sudah disetujui
        $builder->groupBy('p.nip, p.nama_ptk, r.nama_jenis_ptk'); // Mengelompokkan per pegawai
        $query = $builder->get();
        $dataLembur = $query->getResultArray();

        // Buat spreadsheet baru
        $spreadsheet = new Spreadsheet();
        $sheet = $spreadsheet->getActiveSheet();

        // Set header kolom
        $sheet->setCellValue('A1', 'NIP');
        $sheet->setCellValue('B1', 'Nama Pegawai');
        $sheet->setCellValue('C1', 'Jabatan');
        $sheet->setCellValue('D1', 'Total Jam Lembur');

        // Tulis data lembur per kolom
        $row = 2; // Mulai dari baris kedua karena baris pertama adalah header
        foreach ($dataLembur as $data) {
            // Konversi total menit lembur ke format jam:menit
            $totalJam = floor($data['totalMenitLembur'] / 60);
            $totalMenit = $data['totalMenitLembur'] % 60;
            $totalLembur = sprintf('%02d:%02d', $totalJam, $totalMenit);

            // Tulis data ke baris
            $sheet->setCellValue('A' . $row, $data['nip']); // NIP
            $sheet->setCellValue('B' . $row, $data['nama_ptk']); // Nama Pegawai
            $sheet->setCellValue('C' . $row, $data['nama_jenis_ptk']); // Jabatan
            $sheet->setCellValue('D' . $row, $totalLembur); // Total Jam Lembur dalam format jam:menit

            $row++;
        }

        // Simpan ke file Excel (XLSX)
        $writer = new Xlsx($spreadsheet);

        // Nama file Excel
        $filename = 'rekap_lembur_' . date('Ymd') . '.xlsx';

        // Kirim file ke browser untuk di-download
        header('Content-Type: application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        header('Content-Disposition: attachment; filename="' . $filename . '"');
        header('Cache-Control: max-age=0');

        $writer->save('php://output');
        exit;
    }
}
