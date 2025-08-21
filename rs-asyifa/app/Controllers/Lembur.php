<?php

namespace App\Controllers;
use App\Models\Absensi_model;
use App\Models\Jenisketenagaan_model;
use App\Models\Pegawai_model;
use App\Models\Shift_model;
use App\Models\Lembur_model;
use App\Models\Ajuanlembur_model;

use CodeIgniter\Controller;

class Lembur extends Controller
{
    public function index()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }

        $m_ajuan = new Ajuanlembur_model;
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Approve Lembur',
            'nav' => 'Lembur'
        );

        //ambil data batas lembur
        $db = \Config\Database::connect();
        $query = $db->query("SELECT jam_lembur FROM t_setting_aplikasi");
        $row = $query->getRow();
        $jam = $row->jam_lembur;

        $data = array(
            'getLembur' => $m_ajuan->getAjuanlemburapprove(),
            'getBatasjam' => $jam
        );

        echo view('index/sidebar');
        echo view('func');
        echo view('index/navbar',  $datanav);
        echo view('master/lembur', $data);
        echo view('index/footer');
    }
    public function rekap()
{
    $db = \Config\Database::connect();

    // Validasi input tanggal
    $tgl1 = $this->request->getPost('tgl1');
    $tgl2 = $this->request->getPost('tgl2');

    // Jika tanggal mulai tidak diberikan atau tidak valid, set ke tanggal 26 bulan sebelumnya
    if (!$tgl1 || !\DateTime::createFromFormat('Y-m-d', $tgl1)) {
        $tgl1 = (new \DateTime('first day of last month'))->modify('25 day')->format('Y-m-d');
    }

    // Jika tanggal selesai tidak diberikan atau tidak valid, set ke akhir bulan ini
    if (!$tgl2 || !\DateTime::createFromFormat('Y-m-d', $tgl2)) {
        $tgl2 = date('Y-m-t'); // Set ke tanggal terakhir bulan ini
    }

    // Query untuk mendapatkan data lembur
    $builder = $db->table('ajuan_lembur a');
    $builder->select('p.nip, p.nama_ptk, r.nama_jenis_ptk, a.jam1, a.jam2');
    $builder->join('t_ptk p', 'a.id_ptk = p.id_ptk');
    $builder->join('r_jenis_ptk r', 'p.id_jenis_ptk = r.id_jenis_ptk', 'left'); // LEFT JOIN untuk tabel r_jenis_ptk
    $builder->where('a.tgl_pengajuan >=', $tgl1);
    $builder->where('a.tgl_pengajuan <=', $tgl2);
    $builder->where('a.sts_ajuan', 2); // Pastikan sudah disetujui
    $query = $builder->get();

    $dataLembur = $query->getResultArray();

    // Menghitung total jam dan menit lembur yang sudah dikurangi 1 jam per pengajuan
    $rekapData = [];
    foreach ($dataLembur as $data) {
        $jam1 = strtotime($data['jam1']);
        $jam2 = strtotime($data['jam2']);
        $selisih = $jam2 - $jam1;

        $jam = floor($selisih / 3600); // Hitung jam
        $menit = floor(($selisih % 3600) / 60); // Hitung menit yang tersisa

        // Mengurangi 1 jam per pengajuan
        $jam -= 1;
        if ($jam < 0) $jam = 0; // Pastikan jam tidak negatif

        // Menyimpan hasil total jam dan menit per pegawai
        $key = $data['nip']; // Menggunakan NIP sebagai kunci unik
        if (!isset($rekapData[$key])) {
            $rekapData[$key] = [
                'nip' => $data['nip'],
                'nama_ptk' => $data['nama_ptk'],
                'jabatan' => $data['nama_jenis_ptk'],
                'totalJam' => 0,
                'totalMenit' => 0
            ];
        }

        // Akumulasi jam dan menit
        $rekapData[$key]['totalJam'] += $jam;
        $rekapData[$key]['totalMenit'] += $menit;

        // Jika menit mencapai 60, konversi menjadi jam tambahan
        if ($rekapData[$key]['totalMenit'] >= 60) {
            $rekapData[$key]['totalJam'] += floor($rekapData[$key]['totalMenit'] / 60);
            $rekapData[$key]['totalMenit'] %= 60;
        }
    }

    // Data navigasi untuk template
    $datanav = [
        'menu' => 'Lembur',
        'submenu' => 'Rekap Lembur',
        'user' => 'Admin'
    ];

    // Data yang akan dikirim ke view
    $data = [
        'title' => 'Rekap Lembur',
        'nav' => 'Rekap Lembur',
        'getTanggal1' => $tgl1,
        'getTanggal2' => $tgl2,
        'rekapLembur' => $rekapData
    ];

    // Render view
    echo view('index/sidebar');
    echo view('func');
    echo view('index/navbar', $datanav);
    echo view('report/rekaplembur', $data);
    echo view('index/footer');
}

    public function report()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Ajuanlembur_model;
       
        if(empty($this->request->getPost('tgl1'))){
            $tgl1 = date('Y-m-d');
            $tgl2 = date('Y-m-d');
        }else{
            $tgl1 = $this->request->getPost('tgl1');
            $tgl2 = $this->request->getPost('tgl2');
        }
        
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Report Lembur',
            'nav' => 'Lembur'
        );

        $data = array(
            'getLembur' => $model->getAjuanlemburtgl($tgl1,$tgl2),
            'getTanggal1' => $tgl1,
            'getTanggal2' => $tgl2
        );

        echo view('index/sidebar');
        echo view('func');
        echo view('index/navbar',  $datanav);
        echo view('report/lembur', $data);
        echo view('index/footer');
    }
   
    public function add()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Lembur_model;
        $id_ptk = $this->request->getPost('approve');
        $ket = $this->request->getPost('ket');
        $tgl = $this->request->getPost('tgl');
        $jml_data=count($id_ptk);

        for ($i = 0; $i < $jml_data; $i++){
            $data = [
                
                [
                    'id_ptk' => $id_ptk[$i],
                    'tgl_lembur' =>  $tgl[$i],
                    'tgl_approve' => date('Y-m-d'),
                    'keterangan' => $ket[$i],
                    'id_user' => session()->get('id_user')
                ],
                
            ];

        //insert data
        $success = $model->saveLembur($data);
        }

        if($success){
                session()->setFlashdata('success','Ditambahkan');
                return redirect()->to('/Lembur');
        }else{
                session()->setFlashdata('error','Ditambahkan');
                return redirect()->to('/Lembur');
        }
        
    }
    public function pengajuan()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Ajuanlembur_model;
        $id = session()->get('id_user');
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Approve Pengajuan Lembur',
            'nav' => 'Lembur/pengajuan'
        );

        $data = array(
            'getLembur' => $model->getAjuan()
        );
        
        echo view('index/sidebar');
        echo view('func');
        echo view('index/navbar',  $datanav);
        echo view('master/approveajuan', $data);
        echo view('index/footer');
    }
     
}
