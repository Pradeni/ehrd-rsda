<?php

namespace App\Controllers;
use App\Models\Cuti_model;
use App\Models\Jadwalabsen_model;
use App\Models\Ajuangantishift_model;
use App\Models\Shift_model;
use CodeIgniter\Controller;

class Pengajuanshift extends Controller
{
    public function index()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Shift_model;
        $m_ajuan = new Ajuangantishift_model;
  
        $id_ptk = session()->get('id_user');
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Pengajuan Shift',
            'nav' => 'Pengajuanshift'
        );
        echo view('func');
        $data = array(
            'getShift' => $model->getShift(),
            'getAjuan' => $m_ajuan->getAjuangantishiftkaryawan($id_ptk),
            'Id_ptk' => $id_ptk
        );
 
        echo view('index/sidebar');
        echo view('index/navbar', $datanav);
        echo view('master/pengajuanshift', $data);
        echo view('index/footer');
    } 
    public function approveman()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Ajuangantishift_model;
        $id = session()->get('id_user');
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Approve Pengajuan Ganti Shift',
            'nav' => 'Pengajuanshift/approveman'
        );

        echo view('func');
        $id_manajer = idmanajer($id);

        $data = array(
            'getAjuan' => $model->getAjuangantishiftline($id_manajer)
        );
   
        echo view('index/sidebar');
        
        echo view('index/navbar', $datanav);
        echo view('master/approveshiftman', $data);
        echo view('index/footer');
    }
    public function add()
    {
        $model = new Ajuangantishift_model;
        $id_ptk = session()->get('id_user');
    
        // Cek apakah user memiliki manajer line
        $db = \Config\Database::connect();
        $builder = $db->table('manajer');
        $builder->where('id_ptk', $id_ptk);
        $all = $builder->countAllResults();
    
        // Jika user memiliki manajer line, tentukan status approval
        if ($all > 0) {
            $sts = 2;
    
            // Ambil nomor telepon manajer
            $builder->select('t_ptk.no_hp as no_hp');
            $builder->join('manajer_line', 'manajer_line.id_manajer = manajer.id_manajer');
            $builder->join('t_ptk', 't_ptk.id_ptk = manajer.id_ptk');
            $builder->where('manajer_line.id_ptk', $id_ptk);
            $query = $builder->get();
            $result = $query->getRow();
    
            if ($result) {
                $target = $result->no_hp; // Nomor HP tujuan
                $nm_pegawai = session()->get('nama'); // Nama pegawai
                $token = '$2y$10$lY352lbyZPSJNNDi25wm/OYoRmCf3EZUSMUPf274QTnwpNRdfhoVS';
    
                // Pesan notifikasi WhatsApp
                $getPesan = 'Assalamualaikum wr.wb,
    
    Kami informasikan bahwa ada pengajuan ganti shift dari anggota unit Anda atas nama, ' . $nm_pegawai . '.
    
    Tanggal : *' . formatTanggal($this->request->getPost('tgl')) . '*
    Alasan : *' . $this->request->getPost('alasan') . '*
    
    Mohon kiranya untuk dapat meninjau dan menindaklanjuti permohonan tersebut melalui sistem pada tautan berikut:  
    *https://hrd-rsda.com*
                                 
    *Terima Kasih*
    *HRD RS DERA AS-SYIFA*';
    
                // Kirim notifikasi WhatsApp
                $curl = curl_init();
    
                curl_setopt_array($curl, array(
                    CURLOPT_URL => 'https://notificationwa.com/api/send',
                    CURLOPT_RETURNTRANSFER => true,
                    CURLOPT_ENCODING => '',
                    CURLOPT_MAXREDIRS => 10,
                    CURLOPT_TIMEOUT => 0,
                    CURLOPT_FOLLOWLOCATION => true,
                    CURLOPT_HTTP_VERSION => CURL_HTTP_VERSION_1_1,
                    CURLOPT_CUSTOMREQUEST => 'POST',
                    CURLOPT_POSTFIELDS => array(
                        'isi_pesan' => $getPesan,
                        'nomor_recieved' => $target
                    ),
                    CURLOPT_HTTPHEADER => array(
                        "Authorization: $token"
                    ),
                ));
    
                $response = curl_exec($curl);
                curl_close($curl);
    
                // Log untuk debug jika diperlukan
                log_message('info', 'WA Notification Response: ' . $response);
            }
        } else {
            $sts = 1; // Jika tidak ada manajer, status approval line adalah 1
        }
    
        // Ambil nilai id_shift dari form, jika libur (misalnya) set id_shift = 99
        $id_shift = $this->request->getPost('id_shift');
        if ($id_shift == 'libur') {
            $id_shift = 99; // Jika libur, set id_shift ke 99
        }
    
        // Simpan data pengajuan
        $data = [
            'tgl_ajuan' => $this->request->getPost('tgl'),
            'id_shift' => $id_shift,  // Pastikan id_shift sudah diubah jika memilih libur
            'alasan' => $this->request->getPost('alasan'),
            'sts_approve' => 1,
            'sts_approve_line' => $sts,
            'id_ptk' => $id_ptk,
            'tgl_entri' => date('Y-m-d')
        ];
    
        // Simpan data ke database
        $success = $model->saveAjuangantishift($data);
    
        if ($success) {
            session()->setFlashdata('success', 'Ditambahkan');
            return redirect()->to('/Pengajuanshift');
        } else {
            session()->setFlashdata('error', 'Gagal ditambahkan');
            return redirect()->to('/Pengajuanshift');
        }
    }
    

    public function update()
    {
        $model = new Ajuangantishift_model;
        $id = $this->request->getPost('id');
        $data = array(
            'tgl_ajuan' => $this->request->getPost('tgl'),
            'alasan' => $this->request->getPost('alasan')
        );

        //update data
        $success = $model->editAjuangantishift($data, $id);
        if($success){
            session()->setFlashdata('success','Diupdate');
            return redirect()->to('/Pengajuanshift');
        }else{
            session()->setFlashdata('error','Diupdate');
            return redirect()->to('/Pengajuanshift');
        }
    }
    public function prosesapprove()
    {
        date_default_timezone_set("Asia/Bangkok");
        $model = new Ajuangantishift_model;
        $m_jadwal = new Jadwalabsen_model;
        $id = $this->request->getPost('id');
        $id_ptk = $this->request->getPost('id_ptk');
        $tgl = $this->request->getPost('tgl');
        $data = array(
            'sts_approve_line' => 2
        );

        //update data
        $success = $model->editAjuangantishift($data, $id);
        
        if($success){
            session()->setFlashdata('success','Diupdate');
            return redirect()->to('/Pengajuanshift/approveman');
        }else{
            session()->setFlashdata('error','Diupdate');
            return redirect()->to('/Pengajuanshift/approveman');
        }
    }
    public function prosesreject()
    {
        date_default_timezone_set("Asia/Bangkok");
        $model = new Ajuangantishift_model;
        $id = $this->request->getPost('id');
        $data = array(
            'sts_approve_manajer' => 3
        );

        //update data
        $success = $model->editAjuangantishift($data, $id);
        if($success){
            session()->setFlashdata('success','Diupdate');
            return redirect()->to('/Pengajuanshift/approveman');
        }else{
            session()->setFlashdata('error','Diupdate');
            return redirect()->to('/Pengajuanshift/approveman');
        }
    }

    public function hapus()
    {
        $model = new Ajuangantishift_model;
        $id = $this->request->getPost('id');

        if (isset($id)) {
            //hapus data
            $success = $model->hapusAjuangantishift($id);
            if($success){
                session()->setFlashdata('success','Dihapus');
                return redirect()->to('/Pengajuanshift');
            }else{
                session()->setFlashdata('error','Dihapus');
                return redirect()->to('/Pengajuanshift');
            }
        } else {

            session()->setFlashdata('error','Dihapus, id data tidak di temukan');
            return redirect()->to('/Pengajuanshift');
        }
    }
    public function approve()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Ajuangantishift_model;
        $id = session()->get('id_user');
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Approve Pengajuan Ganti Shift',
            'nav' => 'Pengajuanshift/approve'
        );

        echo view('func');

        $data = array(
            'getAjuan' => $model->getAjuangantishiftapprove()
        );
   
        echo view('index/sidebar');
        
        echo view('index/navbar', $datanav);
        echo view('master/approveshift', $data);
        echo view('index/footer');
    }
    public function prosesapproveadmin()
    {
        date_default_timezone_set("Asia/Bangkok");
        $model = new Ajuangantishift_model;
        $m_jadwal = new Jadwalabsen_model;
        $id = $this->request->getPost('id');
        $id_ptk = $this->request->getPost('id_ptk');
        $tgl = $this->request->getPost('tgl');
        $data = array(
            'sts_approve' => 2
        );

        $datajadwal = array(
            'id_ptk' => $id_ptk,
            'tgl_jadwal' => $tgl,
            'bulan' => date('m', strtotime($tgl)),
            'id_shift' => $this->request->getPost('id_shift')
        );

        //update data
        $success = $model->editAjuangantishift($data, $id);

        //cek apakah sudha ada datanya
        $db = \Config\Database::connect();
        $builder = $db->table('jadwal_absen');
        $builder->where('id_ptk', $id_ptk);
        $builder->where('tgl_jadwal', $tgl);
        $all =  $builder->countAllResults();
        if($all>0){
            $success1 = $m_jadwal->editJadwalimport($datajadwal, $id_ptk, $tgl);
        }else{
            $success1 = $m_jadwal->saveJadwal($datajadwal);
        }
        
        if($success){
            session()->setFlashdata('success','Diupdate');
            return redirect()->to('/Pengajuanshift/approve');
        }else{
            session()->setFlashdata('error','Diupdate');
            return redirect()->to('/Pengajuanshift/approve');
        }
    }
    public function prosesrejectadmin()
    {
        date_default_timezone_set("Asia/Bangkok");
        $model = new Ajuangantishift_model;
        $id = $this->request->getPost('id');
        $data = array(
            'sts_approve' => 3
        );

        //update data
        $success = $model->editAjuangantishift($data, $id);
        if($success){
            session()->setFlashdata('success','Diupdate');
            return redirect()->to('/Pengajuanshift/approveman');
        }else{
            session()->setFlashdata('error','Diupdate');
            return redirect()->to('/Pengajuanshift/approveman');
        }
    }
}
