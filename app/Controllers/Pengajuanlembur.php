<?php

namespace App\Controllers;
use App\Models\Ajuanlembur_model;
use App\Models\Lembur_model;

use CodeIgniter\Controller;
date_default_timezone_set('Asia/Jakarta');
class Pengajuanlembur extends Controller
{
    public function index()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Ajuanlembur_model;
        $id = session()->get('id_user');
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Pengajuan Lembur',
            'nav' => 'Pengajuanlembur'
        );

        $data = array(
            'getLembur' => $model->getAjuanlembur($id)
        );
        
        echo view('index/sidebar');
        echo view('func');
        echo view('index/navbar',  $datanav);
        echo view('master/pengajuanlembur', $data);
        echo view('index/footer');
    }
    public function report()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Ajuanlembur_model;
        $id = session()->get('id_user');
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Daftar lembur',
            'nav' => 'Pengajuanlembur'
        );

        $data = array(
            'getLembur' => $model->getAjuanlemburperpegawai($id)
        );
      
        echo view('index/sidebar');
        echo view('func');
        echo view('index/navbar',  $datanav);
        echo view('report/daftarlembur', $data);
        echo view('index/footer');
    }
    public function approveman()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        date_default_timezone_set("Asia/Bangkok");
        $model = new Ajuanlembur_model;
        $id = session()->get('id_user');
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Daftar lembur',
            'nav' => 'Pengajuanlembur'
        );

        $data = array(
            'getLembur' => $model->getAjuanlemburapproveman()
        );
       
        echo view('index/sidebar');
        echo view('func');
        echo view('index/navbar',  $datanav);
        echo view('master/approvelemburman', $data);
        echo view('index/footer');
    }
    public function prosesapprove()
    {
        date_default_timezone_set("Asia/Bangkok");
        $model = new Ajuanlembur_model;
        $id = $this->request->getPost('id');
        $data = array(
            'sts_approve_manajer' => 2,
            'tgl_approve_line' => date('Y-m-d H:i:s'),
            'id_user_line' => session()->get('id_user')
        );
 
        //update data
        $success = $model->editAjuanlembur($data, $id);
        if($success){
            session()->setFlashdata('success','Diupdate');
            return redirect()->to('/Pengajuanlembur/approveman');
        }else{
            session()->setFlashdata('error','Diupdate');
            return redirect()->to('/Pengajuanlembur/approveman');
        }
    }
    public function prosesreject()
    {
        date_default_timezone_set("Asia/Bangkok");
        $model = new Ajuanlembur_model;
        $id = $this->request->getPost('id');
        $data = array(
            'sts_approve_manajer' => 3
        );

        //update data
        $success = $model->editAjuanlembur($data, $id);
        if($success){
            session()->setFlashdata('success','Diupdate');
            return redirect()->to('/Pengajuanlembur/approveman');
        }else{
            session()->setFlashdata('error','Diupdate');
            return redirect()->to('/Pengajuanlembur/approveman');
        }
    }
    public function add()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Ajuanlembur_model;
        $tglpil = strtotime($this->request->getPost('tgl'));
        $tglnow = strtotime(date('Y-m-d'));
        $id_ptk = session()->get('id_user');
        $nm_pegawai = session()->get('nama');

        if($tglpil<$tglnow){
            session()->setFlashdata('error','Ditambahkan,Tidak boleh mengajukan untuk tanggal yang sudah lewat');
            return redirect()->to('/Pengajuanlembur');
        }

        $file = $this->request->getFile('file');
        $fileName = $file->getRandomName();
        $file->move('file', $fileName);

        //validasi input
        $db = \Config\Database::connect();
        $builder_ajuan = $db->table('ajuan_lembur');
        $builder_ajuan->where('id_ptk', session()->get('id_user'));
        $builder_ajuan->where('tgl_pengajuan', $this->request->getPost('tgl'));
        $all_ajuan =  $builder_ajuan->countAllResults();
        if($all_ajuan>0){
            session()->setFlashdata('error','Ditambahkan,Tanggal pengajuan sudah terdaftar');
            return redirect()->to('/Pengajuanlembur');
        }

        //cek apakah dia manajer line
        $db = \Config\Database::connect();
        $builder = $db->table('manajer');
        $builder->where('id_ptk', session()->get('id_user'));
        $all =  $builder->countAllResults();
        if($all>0){ 
            $sts = 2;
            $tgl = date('Y-m-d H:i:s');
        }else{
            $sts = 1;
            $tgl = '';
        }

        $data = array(
            'id_ptk' => session()->get('id_user'),
            'tgl_pengajuan' => $this->request->getPost('tgl'),
            'jam1' => $this->request->getPost('jam1'),
            'jam2' => $this->request->getPost('jam2'),
            'alasan' => $this->request->getPost('alasan'),
            'sts_ajuan' => 1,
            'sts_approve_manajer' => $sts,
            'file' => $fileName
        );
 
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

$getPesan = 'Ada pengajuan lembur dari anggota line anda atas nama, '.$nm_pegawai.'

Tanggal Lembur : *'.formatTanggal($this->request->getPost('tgl')).'*
Dari Jam : *'.$this->request->getPost('jam1').'*
Sampai Jam : *'.$this->request->getPost('jam2').'*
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

        $success = $model->saveAjuanlembur($data);
        if($success){
                session()->setFlashdata('success','Ditambahkan');
                return redirect()->to('/Pengajuanlembur');
        }else{
                session()->setFlashdata('error','Ditambahkan');
                return redirect()->to('/Pengajuanlembur');
        }
        
    }


    public function update()
    {
        $model = new Ajuanlembur_model;
        $id = $this->request->getPost('id');
        $data = array(
            'tgl_pengajuan' => $this->request->getPost('tgl'),
            'alasan' => $this->request->getPost('alasan')
        );

        //update data
        $success = $model->editAjuanlembur($data, $id);
        if($success){
            session()->setFlashdata('success','Diupdate');
            return redirect()->to('/Pengajuanlembur');
        }else{
            session()->setFlashdata('error','Diupdate');
            return redirect()->to('/Pengajuanlembur');
        }
    }

    public function delete($id_ajuan)
{
    $model = new Ajuanlembur_model();
    
    // Cek apakah data ditemukan dan belum di-approve
    $db = \Config\Database::connect();
    $pengajuan = $db->table('ajuan_lembur')->where('id_ajuan', $id_ajuan)->get()->getRow();

    if (!$pengajuan) {
        session()->setFlashdata('error', 'Data tidak ditemukan.');
        return redirect()->to('/Pengajuanlembur');
    }

    if ($pengajuan->sts_ajuan != 1) {
        session()->setFlashdata('error', 'Tidak dapat menghapus pengajuan yang sudah disetujui.');
        return redirect()->to('/Pengajuanlembur');
    }

    // Hapus data
    if ($model->deleteAjuanlembur($id_ajuan)) {
        session()->setFlashdata('success', 'Pengajuan lembur berhasil dihapus.');
    } else {
        session()->setFlashdata('error', 'Gagal menghapus pengajuan lembur.');
    }

    return redirect()->to('/Pengajuanlembur');
}

    public function approve()
    {
        date_default_timezone_set("Asia/Bangkok");
        $model = new Ajuanlembur_model;
        $id = $this->request->getPost('id');
        $data = array(
            'tgl_approve' => date('Y-m-d H:i:s'),
            'sts_ajuan' => $this->request->getPost('sts'),
            'id_user' => session()->get('id_user')
        );

        //update data
        $success = $model->editAjuanlembur($data, $id);
        if($success){
            session()->setFlashdata('success','Diupdate');
            return redirect()->to('/Lembur/pengajuan');
        }else{
            session()->setFlashdata('error','Diupdate');
            return redirect()->to('/Lembur/pengajuan');
        }
    }
    public function reject()
    {
        date_default_timezone_set("Asia/Bangkok");
        $model = new Ajuanlembur_model;
        $id = $this->request->getPost('id');
        $data = array(
            'tgl_approve' => date('Y-m-d H:i:s'),
            'sts_ajuan' => $this->request->getPost('sts'),
            'id_user' => session()->get('id_user')
        );

        //update data
        $success = $model->editAjuanlembur($data, $id);
        if($success){
            session()->setFlashdata('success','Diupdate');
            return redirect()->to('/Lembur/pengajuan');
        }else{
            session()->setFlashdata('error','Diupdate');
            return redirect()->to('/Lembur/pengajuan');
        }
    }
   
}
