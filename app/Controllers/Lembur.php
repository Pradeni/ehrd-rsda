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

    // Validasi dan atur tanggal awal dan akhir
    $tgl1 = $this->request->getPost('tgl1');
    $tgl2 = $this->request->getPost('tgl2');

    if (!$tgl1 || !\DateTime::createFromFormat('Y-m-d', $tgl1)) {
        $tgl1 = (new \DateTime('first day of last month'))->modify('25 day')->format('Y-m-d');
    }

    if (!$tgl2 || !\DateTime::createFromFormat('Y-m-d', $tgl2)) {
        $tgl2 = date('Y-m-t'); // Akhir bulan ini
    }

    // Query untuk mendapatkan data lembur
    $builder = $db->table('ajuan_lembur a')
        ->select('p.nip, p.nama_ptk, r.nama_jenis_ptk, a.jam1, a.jam2')
        ->join('t_ptk p', 'a.id_ptk = p.id_ptk')
        ->join('r_jenis_ptk r', 'p.id_jenis_ptk = r.id_jenis_ptk', 'left')
        ->where('a.tgl_pengajuan >=', $tgl1)
        ->where('a.tgl_pengajuan <=', $tgl2)
        ->where('a.sts_ajuan', 2); // Hanya yang sudah disetujui

    $dataLembur = $builder->get()->getResultArray();

    // Inisialisasi array hasil rekap
    $rekapData = [];

    foreach ($dataLembur as $data) {
        // Validasi jam masuk dan jam keluar
        if (!$data['jam1'] || !$data['jam2']) {
            continue; // Lewati jika ada data yang kosong
        }

        try {
            $jam1 = new \DateTime($data['jam1']);
            $jam2 = new \DateTime($data['jam2']);

            // Jika jam2 lebih kecil dari jam1, berarti lembur melewati tengah malam
            if ($jam2 < $jam1) {
                $jam2->modify('+1 day'); // Tambahkan satu hari ke jam selesai
            }

            $selisih = $jam1->diff($jam2);

            // Hitung total jam dan menit
            $jam = (int) $selisih->h;
            $menit = (int) $selisih->i;

            // Kurangi 1 jam jika lebih dari 1 jam
            if ($jam > 0) {
                $jam -= 1;
            }

            // Pastikan tidak negatif
            if ($jam < 0) $jam = 0;

            $nip = $data['nip'];

            // Jika belum ada data, inisialisasi
            if (!isset($rekapData[$nip])) {
                $rekapData[$nip] = [
                    'nip' => $data['nip'],
                    'nama_ptk' => $data['nama_ptk'],
                    'jabatan' => $data['nama_jenis_ptk'] ?? '-',
                    'totalJam' => 0,
                    'totalMenit' => 0
                ];
            }

            // Akumulasi total jam dan menit
            $rekapData[$nip]['totalJam'] += $jam;
            $rekapData[$nip]['totalMenit'] += $menit;

            // Konversi menit menjadi jam jika >= 60
            if ($rekapData[$nip]['totalMenit'] >= 60) {
                $rekapData[$nip]['totalJam'] += floor($rekapData[$nip]['totalMenit'] / 60);
                $rekapData[$nip]['totalMenit'] %= 60;
            }
        } catch (\Exception $e) {
            continue; // Lewati jika ada error parsing waktu
        }
    }

    // Data navigasi untuk tampilan
    $datanav = [
        'menu' => 'Lembur',
        'submenu' => 'Rekap Lembur',
        'user' => 'Admin'
    ];

    // Data yang dikirim ke view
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
