<?php

namespace App\Controllers;
use App\Models\Ajuanijin_model;
use App\Models\Ajuanijinjamkerja_model;

use CodeIgniter\Controller;
date_default_timezone_set('Asia/Jakarta');
class Pengajuanijin extends Controller
{
    public function index()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Ajuanijin_model;
        $id = session()->get('id_user');
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Pengajuan Ijin',
            'nav' => 'Pengajuanijin'
        );

        $data = array(
            'getIjin' => $model->getAjuanijin($id)
        );
      
        echo view('index/sidebar');
        echo view('func');
        echo view('index/navbar',  $datanav);
        echo view('master/pengajuanijin', $data);
        echo view('index/footer');
    }
    public function report()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Ajuanijin_model;
        $id = session()->get('id_user');
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Daftar Ijin',
            'nav' => 'Pengajuanijin/report'
        );

        $data = array(
            'getIjin' => $model->getAjuanijinperpegawai($id)
        );
        
        echo view('index/sidebar');
        echo view('func');
        echo view('index/navbar',  $datanav);
        echo view('report/daftarijin', $data);
        echo view('index/footer');
    }
    public function approveman()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Ajuanijin_model;
        echo view('func');
        $id = session()->get('id_user');
        $idmanajer = idmanajer($id);
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Daftar Ijin',
            'nav' => 'Pengajuan Ijin'
        );

        $data = array(
            'getIjin' => $model->getAjuanijinapproveman($idmanajer)
        );
      
        echo view('index/sidebar');
         
        echo view('index/navbar',  $datanav);
        echo view('master/approveijinman', $data);
        echo view('index/footer');
    }
    public function prosesapprove()
    {
        $model = new Ajuanijin_model;
        $id = $this->request->getPost('id');
        $data = array(
            'sts_approve_line' => 2,
            'tgl_approve_line' => date('Y-m-d H:i:s')
        );

        //update data
        $success = $model->editAjuanijin($data, $id);
        if($success){
            session()->setFlashdata('success','Diupdate');
            return redirect()->to('/PengAjuanijin/approveman');
        }else{
            session()->setFlashdata('error','Diupdate');
            return redirect()->to('/PengAjuanijin/approveman');
        }
    }
    public function prosesreject()
    {
        $model = new Ajuanijin_model;
        $id = $this->request->getPost('id');
        $data = array(
            'sts_approve_line' => 3
        );

        //update data
        $success = $model->editAjuanijin($data, $id);
        if($success){
            session()->setFlashdata('success','Diupdate');
            return redirect()->to('/PengAjuanijin/approveman');
        }else{
            session()->setFlashdata('error','Diupdate');
            return redirect()->to('/PengAjuanijin/approveman');
        }
    }
    public function add()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Ajuanijin_model;
        $file = $this->request->getFile('file');
        $fileName = $file->getRandomName();
        $extension = $file->guessExtension();
        $id_ptk = session()->get('id_user');
        $nm_pegawai = session()->get('nama');

        //cek apakah dia manajer
        $level = session()->get('level');
        if($level==4){
            $data = array(
                'id_ptk' => session()->get('id_user'),
                'tgl_pengajuan' => $this->request->getPost('tgl'),
                'alasan' => $this->request->getPost('alasan'),
                'tgl_approve_line' => date('Y-m-d H:i:s'),
                'sts_ajuan' => 1,
                'sts_approve_line' => 2,
                'sts_ijin' => $this->request->getPost('sts_ijin'),
                'file' => $fileName
            );
        }else{
            
            $data = array(
                'id_ptk' => session()->get('id_user'),
                'tgl_pengajuan' => $this->request->getPost('tgl'),
                'alasan' => $this->request->getPost('alasan'),
                'sts_ajuan' => 1,
                'sts_approve_line' => 1,
                'sts_ijin' => $this->request->getPost('sts_ijin'),
                'file' => $fileName
            );
        }


        if($extension=='pdf'){ 
            $file->move('file', $fileName);
        }else{
            session()->setFlashdata('error','Ditambahkan, File terdeteksi bukan pdf');
            return redirect()->to('/Pengajuanijin');
        }

        if($level!=4){
            echo view('func');
            //cek apakah dia punya manajer lin
            $db = \Config\Database::connect();
            $builder_ptk = $db->table('manajer_line');
            $builder_ptk->where('id_ptk', $id_ptk);
            $all_ptk =  $builder_ptk->countAllResults();
            if($all_ptk>0){
                $builder_ptk->select('t_ptk.no_hp as no_hp');
                $builder_ptk->join('manajer', 'manajer.id_manajer = manajer_line.id_manajer');
                $builder_ptk->join('t_ptk', 't_ptk.id_ptk = manajer.id_ptk');
                $builder_ptk->where('manajer_line.id_ptk', $id_ptk);
                $query_ptk =  $builder_ptk->get();
                $result_ptk = $query_ptk->getRow();

                //notif wa
$token = '$2y$10$lY352lbyZPSJNNDi25wm/OYoRmCf3EZUSMUPf274QTnwpNRdfhoVS';
$target = $result_ptk->no_hp;

$getPesan = 'Ada pengajuan ijin dari anggota line anda atas nama, '.$nm_pegawai.'

Tanggal : *'.formatTanggal($this->request->getPost('tgl')).'*
Alasan : *'.$this->request->getPost('alasan').'*

Mohon kiranya untuk dapat meninjau dan menindaklanjuti permohonan tersebut melalui sistem pada tautan berikut:  
*https://hrd-rsda.com*

*Terima Kasih*
*HRD RS DERA AS-SYIFA*';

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
            }
        }

        $success = $model->saveAjuanijin($data);
       
        if($success){
                session()->setFlashdata('success','Ditambahkan');
                return redirect()->to('/Pengajuanijin');
        }else{
                session()->setFlashdata('error','Ditambahkan');
                return redirect()->to('/Pengajuanijin');
        }
        
    }
    public function update()
    {
        $model = new Ajuanijin_model;
        $id = $this->request->getPost('id');
        $file = $this->request->getFile('file');
       

        if($this->request->getFile('file')->isValid()){
            $fileName = $file->getRandomName();
            $extension = $file->guessExtension();
            if($extension=='pdf'){ 
                $file->move('file', $fileName);
            }else{
                session()->setFlashdata('error','Ditambahkan, File terdeteksi bukan pdf');
                return redirect()->to('/Pengajuanijin');
            }

            $data = array(
                'tgl_pengajuan' => $this->request->getPost('tgl'),
                'alasan' => $this->request->getPost('alasan'),
                'file' => $fileName
            );
        }else{
            $data = array(
                'tgl_pengajuan' => $this->request->getPost('tgl'),
                'alasan' => $this->request->getPost('alasan')
            );
        }
        
        //update data
        $success = $model->editAjuanijin($data, $id);
        if($success){
            session()->setFlashdata('success','Diupdate');
            return redirect()->to('/Pengajuanijin');
        }else{
            session()->setFlashdata('error','Diupdate');
            return redirect()->to('/Pengajuanijin');
        }
    }
    public function approve()
    {
        $model = new Ajuanijin_model;
        $id = $this->request->getPost('id');
        $data = array(
            'tgl_approve' => date('Y-m-d'),
            'sts_ajuan' => $this->request->getPost('sts')
        );

        //update data
        $success = $model->editAjuanijin($data, $id);
        if($success){
            session()->setFlashdata('success','Diupdate');
            return redirect()->to('/Lembur/pengajuan');
        }else{
            session()->setFlashdata('error','Diupdate');
            return redirect()->to('/Lembur/pengajuan');
        }
    }
    public function jamkerja()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Ajuanijinjamkerja_model;
        $id = session()->get('id_user');
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Pengajuan Ijin Jam Kerja',
            'nav' => 'Pengajuanijin/jamkerja'
        );
 
        $data = array(
            'getIjin' => $model->getAjuanjamkerjakaryawan($id)
        );
      
        echo view('index/sidebar');
        echo view('func');
        echo view('index/navbar', $datanav);
        echo view('master/pengajuanijinjamkerja', $data);
        echo view('index/footer');
    } 
    public function addjamkerja()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Ajuanijinjamkerja_model;
       
        //cek apakah dia manajer
        $level = session()->get('level');
        if($level==4){
            $data = array(
                'id_ptk' => session()->get('id_user'),
                'tgl_ajuan' => $this->request->getPost('tgl'),
                'alasan' => $this->request->getPost('alasan'),
                'jam1' => $this->request->getPost('jam1'),
                'jam2' => $this->request->getPost('jam2'),
                'sts_approve' => 1,
                'sts_approve_line' => 2
            );
        }else{
            $data = array(
                'id_ptk' => session()->get('id_user'),
                'tgl_ajuan' => $this->request->getPost('tgl'),
                'alasan' => $this->request->getPost('alasan'),
                'jam1' => $this->request->getPost('jam1'),
                'jam2' => $this->request->getPost('jam2'),
                'sts_approve' => 1,
                'sts_approve_line' => 1
            );
        }

        $success = $model->saveAjuanijinjamkerja($data);
       
        if($success){
                session()->setFlashdata('success','Ditambahkan');
                return redirect()->to('/Pengajuanijin/jamkerja');
        }else{
                session()->setFlashdata('error','Ditambahkan');
                return redirect()->to('/Pengajuanijin/jamkerja');
        }
        
    }
    public function updatejamkerja()
    {
        $model = new Ajuanijinjamkerja_model;
        $id = $this->request->getPost('id');
       

        $data = array(
            'tgl_ajuan' => $this->request->getPost('tgl'),
            'alasan' => $this->request->getPost('alasan'),
            'jam1' => $this->request->getPost('jam1'),
            'jam2' => $this->request->getPost('jam2')
        );
        
        //update data
        $success = $model->editAjuanijinjamkerja($data, $id);
        if($success){
            session()->setFlashdata('success','Diupdate');
            return redirect()->to('/Pengajuanijin/jamkerja');
        }else{
            session()->setFlashdata('error','Diupdate');
            return redirect()->to('/Pengajuanijin/jamkerja');
        }
    }
    public function approvemanjk()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Ajuanijinjamkerja_model;
        echo view('func');
        $id = session()->get('id_user');
        $idmanajer = idmanajer($id);
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Daftar Ijin Jam Kerja',
            'nav' => 'Pengajuan Ijin Jam Kerja'
        );

        $data = array(
            'getIjin' => $model->getAjuanjamkerjaline($idmanajer)
        );
      
        echo view('index/sidebar');
        
        echo view('index/navbar',  $datanav);
        echo view('master/approveijinmanjk', $data);
        echo view('index/footer');
    }
    public function prosesapprovejk()
    {
        $model = new Ajuanijinjamkerja_model;
        $id = $this->request->getPost('id');
        $data = array(
            'sts_approve_line' => 2
        );

        //update data
        $success = $model->editAjuanijinjamkerja($data, $id);
        if($success){
            session()->setFlashdata('success','Diupdate');
            return redirect()->to('/PengAjuanijin/approvemanjk');
        }else{
            session()->setFlashdata('error','Diupdate');
            return redirect()->to('/PengAjuanijin/approvemanjk');
        }
    }
    public function prosesrejectjk()
    {
        $model = new Ajuanijinjamkerja_model;
        $id = $this->request->getPost('id');
        $data = array(
            'sts_approve_line' => 3
        );

        //update data
        $success = $model->editAjuanijinjamkerja($data, $id);
        if($success){
            session()->setFlashdata('success','Diupdate');
            return redirect()->to('/PengAjuanijin/approvemanjk');
        }else{
            session()->setFlashdata('error','Diupdate');
            return redirect()->to('/PengAjuanijin/approvemanjk');
        }
    }
}
