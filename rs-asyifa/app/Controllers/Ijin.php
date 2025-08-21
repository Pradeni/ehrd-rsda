<?php

namespace App\Controllers;
use App\Models\Absensi_model;
use App\Models\Ajuanijinjamkerja_model;
use App\Models\Pegawai_model;
use App\Models\Shift_model;
use App\Models\Ajuanijin_model;

use CodeIgniter\Controller;

class Ijin extends Controller
{
    public function index()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }

        $m_ajuan = new Ajuanijin_model;
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Approve Ijin',
            'nav' => 'Ijin/approve'
        );

        
        $data = array(
            'getijin' => $m_ajuan->getAjuanijinapprove()
        );

        echo view('index/sidebar');
        echo view('func');
        echo view('index/navbar',  $datanav);
        echo view('master/ijin', $data);
        echo view('index/footer');
    }
    public function report()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Ajuanijin_model;
       
        if(empty($this->request->getPost('tgl1'))){
            $tgl1 = date('Y-m-d');
            $tgl2 = date('Y-m-d');
        }else{
            $tgl1 = $this->request->getPost('tgl1');
            $tgl2 = $this->request->getPost('tgl2');
        }
        
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Report Ijin',
            'nav' => 'ijin/report'
        );

        $data = array(
            'getIjin' => $model->getAjuanijintgl($tgl1,$tgl2),
            'getTanggal1' => $tgl1,
            'getTanggal2' => $tgl2
        );

        echo view('index/sidebar');
        echo view('func');
        echo view('index/navbar',  $datanav);
        echo view('report/daftarijinadmin', $data);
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
        $model = new Ajuanijin_model;
        $id = session()->get('id_user');
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Approve Pengajuan Ijin',
            'nav' => 'Ijin/pengajuan'
        );

        $data = array(
            'getIjin' => $model->getAjuan()
        );
         
        echo view('index/sidebar');
        echo view('func');
        echo view('index/navbar',  $datanav);
        echo view('master/approveajuanijin', $data);
        echo view('index/footer');
    }
    public function approve()
    {
        $model = new Ajuanijin_model;
        $m_absen = new Absensi_model;
        $id = $this->request->getPost('id');
        $id_ptk = $this->request->getPost('id_ptk');
        $nm = $this->request->getPost('nm');
        $data = array(
            'tgl_approve' => date('Y-m-d'),
            'sts_ajuan' => 2
        );
 
        $dataijin = array(
            'NO_INDUK' => $this->request->getPost('nomor_absensi'),
            'ID_PEGAWAI' => $this->request->getPost('id_ptk'),
            'TANGGAL_ABSEN' => $this->request->getPost('tgl'),
            'STATUS' => $this->request->getPost('sts'),
            'KETERANGAN' => $this->request->getPost('alasan'),
            'TANGGAL_AKSES' => date('Y-m-d H:i:s')
        );
        //insert data
        $success = $m_absen->saveAbsensinon($dataijin);

        //update data
        $success = $model->editAjuanijin($data, $id);

        //notif wa
        $token = '$2y$10$fAS58y5mea1x58i9x1WSfutoWt45yZ9zHOI6p66Vpu.WVe8jMLtUy';
        $target = $this->request->getPost('hp');

$getPesan = 'Selamat, '.$nm.'

Pengajuan ijin kamu telah di setujui
Tanggal Ijin : *'.$this->request->getPost('tgl1').'*
Alasan : *'.$this->request->getPost('alasan').'*
                                         
*Terima Kasih*';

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
            'isi_pesan'     => $getPesan,
            'nomor_recieved'   => $target
        ),
        CURLOPT_HTTPHEADER => array(
            "Authorization: $token" //change TOKEN to your actual token
        ),
        ));
         
        $response = curl_exec($curl);
         
        curl_close($curl);

        if($success){
            session()->setFlashdata('success','Diupdate');
            return redirect()->to('/Ijin/pengajuan');
        }else{
            session()->setFlashdata('error','Diupdate');
            return redirect()->to('/Ijin/pengajuan');
        }
    }
    public function reject()
    {
        $model = new Ajuanijin_model;

        $id = $this->request->getPost('id');
        $data = array(
            'tgl_approve' => date('Y-m-d'),
            'sts_ajuan' => 3
        );

       
        //update data
        $success = $model->editAjuanijin($data, $id);
        if($success){
            session()->setFlashdata('success','Diupdate');
            return redirect()->to('/Ijin/pengajuan');
        }else{
            session()->setFlashdata('error','Diupdate');
            return redirect()->to('/Ijin/pengajuan');
        }
    }
    public function pengajuanjk()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Ajuanijinjamkerja_model;
        $id = session()->get('id_user');
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Approve Pengajuan Jam Kerja',
            'nav' => 'Ijin/pengajuanjk'
        );

        $data = array(
            'getIjin' => $model->getAjuanjamkerjaapprove()
        );
         
        echo view('index/sidebar');
        echo view('func');
        echo view('index/navbar',  $datanav);
        echo view('master/approveajuanijinjk', $data);
        echo view('index/footer');
    }
    public function approvejk()
    {
        $model = new Ajuanijinjamkerja_model;
        $id = $this->request->getPost('id');
        $data = array(
            'sts_approve' => 2
        );

        //update data
        $success = $model->editAjuanijinjamkerja($data, $id);
        if($success){
            session()->setFlashdata('success','Diupdate');
            return redirect()->to('/Ijin/pengajuanjk');
        }else{
            session()->setFlashdata('error','Diupdate');
            return redirect()->to('/Ijin/pengajuanjk');
        }
    }
    public function rejectjk()
    {
        $model = new Ajuanijinjamkerja_model;
        $id = $this->request->getPost('id');
        $data = array(
            'sts_approve' => 3
        );

        //update data
        $success = $model->editAjuanijinjamkerja($data, $id);
        if($success){
            session()->setFlashdata('success','Diupdate');
            return redirect()->to('/Ijin/pengajuanjk');
        }else{
            session()->setFlashdata('error','Diupdate');
            return redirect()->to('/Ijin/pengajuanjk');
        }
    }
    public function reportjk()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Ajuanijinjamkerja_model;
       
        if(empty($this->request->getPost('tgl1'))){
            $tgl1 = date('Y-m-d');
            $tgl2 = date('Y-m-d');
        }else{
            $tgl1 = $this->request->getPost('tgl1');
            $tgl2 = $this->request->getPost('tgl2');
        }
        
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Report Ijin Jam Kerja',
            'nav' => 'Ijin/reportjk'
        );

        $data = array(
            'getIjin' => $model->getAjuanjamkerjatgl($tgl1,$tgl2),
            'getTanggal1' => $tgl1,
            'getTanggal2' => $tgl2
        );

        echo view('index/sidebar');
        echo view('func');
        echo view('index/navbar',  $datanav);
        echo view('report/ijinjk', $data);
        echo view('index/footer');
    }
}
