<?php

namespace App\Controllers;
use App\Models\Pegawai_model;
use App\Models\Jenisketenagaan_model;
use App\Models\Divisi_model;
use App\Models\Pendidikan_model;
use PhpOffice\PhpSpreadsheet\Spreadsheet;
use PhpOffice\PhpSpreadsheet\Writer\Xlsx;

use CodeIgniter\Controller;

class Pegawai extends Controller
{
    public function index()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Pegawai_model;
        $m_jenis = new Jenisketenagaan_model;
        $m_divisi = new Divisi_model;
        $m_pendidikan = new Pendidikan_model; // Model Pendidikan
        
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Data Pegawai',
            'nav' => 'Pegawai'
        );

        $data = array(
            'getPegawai' => $model->getPegawai(),
            'getJenis' => $m_jenis->getJenis(),
            'getDivisi' => $m_divisi->getDivisi(),
            'getPendidikan' => $m_pendidikan->getPendidikan() // Data Pendidikan

        );

        echo view('index/sidebar');
        echo view('func');
        echo view('index/navbar',  $datanav);
        echo view('master/pegawai', $data);
        echo view('index/footer');
    }

    public function exportPegawai()
    {
        $db = \Config\Database::connect();

        // Ambil data pegawai dari tabel t_ptk dan join dengan r_jenis_ptk dan r_divisi
        $builder = $db->table('t_ptk p');
        $builder->select('p.nip, p.nama_ptk, p.nama_panggilan, d.nm_divisi, j.nama_jenis_ptk, p.no_hp, p.tgl_join, p.batas_cuti, p.status_ptk');
        $builder->join('r_divisi d', 'p.id_divisi = d.id_divisi', 'left');
        $builder->join('r_jenis_ptk j', 'p.id_jenis_ptk = j.id_jenis_ptk', 'left');
        $query = $builder->get();
        $pegawaiData = $query->getResultArray();

        // Buat file spreadsheet
        $spreadsheet = new Spreadsheet();
        $sheet = $spreadsheet->getActiveSheet();

        // Buat header kolom
        $sheet->setCellValue('A1', 'No');
        $sheet->setCellValue('B1', 'NIP');
        $sheet->setCellValue('C1', 'Nama Pegawai');
        $sheet->setCellValue('D1', 'Nama Panggilan');
        $sheet->setCellValue('E1', 'Divisi');
        $sheet->setCellValue('F1', 'Jabatan');
        $sheet->setCellValue('G1', 'Nomor HP');
        $sheet->setCellValue('H1', 'Tanggal Join');
        $sheet->setCellValue('I1', 'Batas Cuti');
        $sheet->setCellValue('J1', 'Status Pegawai');

        // Tambahkan data pegawai ke dalam file
        $rowNumber = 2;
        $no = 1;
        foreach ($pegawaiData as $data) {
            $sheet->setCellValue('A' . $rowNumber, $no++);
            $sheet->setCellValue('B' . $rowNumber, $data['nip']);
            $sheet->setCellValue('C' . $rowNumber, $data['nama_ptk']);
            $sheet->setCellValue('D' . $rowNumber, $data['nama_panggilan']);
            $sheet->setCellValue('E' . $rowNumber, $data['nm_divisi']);
            $sheet->setCellValue('F' . $rowNumber, $data['nama_jenis_ptk']);
            $sheet->setCellValue('G' . $rowNumber, $data['no_hp']);
            $sheet->setCellValue('H' . $rowNumber, $data['tgl_join']);
            $sheet->setCellValue('I' . $rowNumber, $data['batas_cuti']);
            $sheet->setCellValue('J' . $rowNumber, ($data['status_ptk'] == 1 ? 'Aktif' : 'Tidak Aktif'));
            $rowNumber++;
        }

        // Atur header untuk unduh file
        $filename = 'Data_Pegawai_' . date('Y-m-d_H-i-s') . '.xlsx';

        header('Content-Type: application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        header('Content-Disposition: attachment;filename="' . $filename . '"');
        header('Cache-Control: max-age=0');

        // Buat file Excel dan kirim ke browser
        $writer = new Xlsx($spreadsheet);
        $writer->save('php://output');
        exit;
    }
   
    public function add()
    {
        
        $model = new Pegawai_model;
        $data = array(
            'nip' => $this->request->getPost('nip'),
            'nik' => $this->request->getPost('nik'),
            'nama_ptk' => $this->request->getPost('nama'),
            'nama_panggilan' => $this->request->getPost('nm_panggilan'),
            'id_divisi' => $this->request->getPost('divisi'),
            'id_jenis_ptk' => $this->request->getPost('jenis'),
            'no_hp' => $this->request->getPost('hp'),
            'status_ptk' => $this->request->getPost('sts'),
            'kd_jenis_kelamin' => $this->request->getPost('jk'),
            'alamat' => $this->request->getPost('alamat'),
            'nomor_absensi' => $this->request->getPost('no_finger'),
            'password' => password_hash(($this->request->getPost('password')),PASSWORD_DEFAULT),
            'status_absensi' => 1,
            'tempat_lahir' => $this->request->getPost('tempat_lahir'),
            'tgl_lahir' => $this->request->getPost('tgl_lahir'),
            'tgl_join' => $this->request->getPost('tgl_join'),
            'batas_cuti' => $this->request->getPost('maks_cuti'),
            'id_pendidikan' => $this->request->getPost('pendidikan') // Menambahkan id_pendidikan
        );

        //validasi input
        if(!$this->validate([
            "no_finger" => 'required|is_unique[t_ptk.nomor_absensi]'
        ])){
            session()->setFlashdata('error','Ditambahkan, Nomor finger tidak boleh sama');
            return redirect()->to('/Pegawai');
        }

        $success = $model->savePegawai($data);
        if($success){
                session()->setFlashdata('success','Ditambahkan');
                return redirect()->to('/Pegawai');
        }else{
                session()->setFlashdata('error','Ditambahkan');
                return redirect()->to('/Pegawai');
        }
        
    }
    public function update()
    {
        $model = new Pegawai_model;
        $id = $this->request->getPost('id');
        $data = array(
            'nip' => $this->request->getPost('nip'),
            'nik' => $this->request->getPost('nik'),
            'nama_ptk' => $this->request->getPost('nama'),
            'nama_panggilan' => $this->request->getPost('nm_panggilan'),
            'id_jenis_ptk' => $this->request->getPost('jenis'),
            'no_hp' => $this->request->getPost('hp'),
            'status_ptk' => $this->request->getPost('sts'),
            'kd_jenis_kelamin' => $this->request->getPost('jk'),
            'alamat' => $this->request->getPost('alamat'),
            'id_divisi' => $this->request->getPost('divisi'),
            'nomor_absensi' => $this->request->getPost('no_finger'),
            'tempat_lahir' => $this->request->getPost('tempat_lahir'),
            'tgl_lahir' => $this->request->getPost('tgl_lahir'),
            'tgl_join' => $this->request->getPost('tgl_join'),
            'batas_cuti' => $this->request->getPost('maks_cuti'),
            'id_pendidikan' => $this->request->getPost('pendidikan'), // Menambahkan id_pendidikan
        );
       
        //update data
        $success = $model->editPegawai($data, $id);
        if($success){
            session()->setFlashdata('success','Diupdate');
            return redirect()->to('/Pegawai');
        }else{
            session()->setFlashdata('error','Diupdate');
            return redirect()->to('/Pegawai');
        }
    }
    public function updatepassword()
    {
        $model = new Pegawai_model;
        $id = $this->request->getPost('id');
        $pass1=$this->request->getPost('password1');
        $pass2=$this->request->getPost('password2');

        if($pass1==$pass2)
        {
            $data = array(
                'password' => password_hash($pass1,PASSWORD_DEFAULT)
            );

            //update data
            $success = $model->editPegawai($data, $id);
            if($success){
                session()->setFlashdata('success','Diupdate');
                return redirect()->to('/Pegawai');
            }else{
                session()->setFlashdata('error','Diupdate');
                return redirect()->to('/Pegawai');
            }
        }else
        {
            session()->setFlashdata('error','Diupadete, terdeteksi password tidak sama');
            return redirect()->to('/Pegawai');
        }
    }
    public function hapus()
    {
        $model = new Pegawai_model;
        $id = $this->request->getPost('id');
        if (isset($id)) {
            //hapus data
            $success = $model->hapusPegawai($id);
            if($success){
                session()->setFlashdata('success','Dihapus');
                return redirect()->to('/Pegawai');
            }else{
                session()->setFlashdata('error','Dihapus');
                return redirect()->to('/Pegawai');
            }
        } else {

            session()->setFlashdata('error','Dihapus, id data tidak di temukan');
            return redirect()->to('/Pegawai');
        }
    }
    public function reportshift()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Pegawai_model;
        $id_pilih = $this->request->getPost('id_pilih');
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Data Pegawai Shift/Non Shift',
            'nav' => 'Pegawai/reportshift'
        );

        if(empty($id_pilih)){
            $data = array(
                'pilih' => 0,
                'nmshift' => ""
            ); 
        }elseif($id_pilih==1){
            $data = array(
                'getPegawai' => $model->getPegawaisihft(),
                'pilih' => 1,
                'nmshift' => "Shift"
            );
        }else{
            $data = array(
                'getPegawai' => $model->getPegawainonsihft(),
                'pilih' => 1,
                'nmshift' => "Non Shift"
            );
        }

        echo view('index/sidebar');
        echo view('func');
        echo view('index/navbar',  $datanav);
        echo view('report/pegawaishift', $data);
        echo view('index/footer');
    }
}
