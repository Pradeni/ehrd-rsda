<?php

namespace App\Controllers;
use App\Models\Mesin_model;
use App\Models\Jenisketenagaan_model;

use CodeIgniter\Controller;

class Mesin extends Controller
{
    public function index()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Mesin_model;
        $m_jenis = new Jenisketenagaan_model;
        
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Setting Mesin',
            'nav' => 'Mesin'
        );

        $data = array(
            'getMesin' => $model->getMesin(),
            'getJenis' => $m_jenis->getJenis()
        );

         
        echo view('index/sidebar');
        echo view('func');
        echo view('index/navbar',  $datanav);
        echo view('setting/mesin', $data);
        echo view('index/footer');
    }
   
    public function add()
    {
        
        $model = new Mesin_model;
        $data = array(
            'NOMOR_IP' => $this->request->getPost('ip'),
            'NAMA' => $this->request->getPost('nama'),
            'SERIAL_NUMBER' => $this->request->getPost('sn'),
            'ERRORDELAY' => 60,
            'DELAY' => 60
        );

        //validasi input
        if(!$this->validate([
            "sn" => 'required|is_unique[tweb_mesin.SERIAL_NUMBER]'
        ])){
            session()->setFlashdata('error','Ditambahkan, Serial Number tidak boleh sama');
            return redirect()->to('/Mesin');
        }

        $success = $model->saveMesin($data);
        if($success){
                session()->setFlashdata('success','Ditambahkan');
                return redirect()->to('/Mesin');
        }else{
                session()->setFlashdata('error','Ditambahkan');
                return redirect()->to('/Mesin');
        }
        
    }

    public function upload()
    {
        
        $model = new Mesin_model;
        $ip = $this->request->getPost('ip');
        $jenis = $this->request->getPost('jenis');

        //ambil data ptk
        $db = \Config\Database::connect();
        if($jenis=='all'){
            $query = $db->query("SELECT nomor_absensi,nama_panggilan FROM t_ptk where status_ptk=1");
        }elseif($jenis==1){
            $query = $db->query("SELECT nomor_absensi,nama_panggilan FROM t_ptk where status_ptk=1 and id_jenis_ptk=1");
        }elseif($jenis==2){
            $query = $db->query("SELECT nomor_absensi,nama_panggilan FROM t_ptk where status_ptk=1 and id_jenis_ptk=2");
        }
        
        foreach ($query->getResult() as $row) {
            $PIN = $row->nomor_absensi;
            $Name = $row->nama_panggilan;
            $Password = "123456789";

            $isi_command = "DATA UPDATE USERINFO PIN=$PIN\tName=$Name\tPassword=$Password\n";
            $data = array(
                'isi_command' => $isi_command,
                'id_user' => session()->get('id_user'),
                'ip_mesin' => $ip,
                'tanggal_input' => date('Y-m-d H:i:s')
            );
        
            $success = $model->saveCommand($data);
        }
          
        if($success){
                session()->setFlashdata('successupload','Upload');
                return redirect()->to('/Mesin');
        }else{
                session()->setFlashdata('errorupload','Upload');
                return redirect()->to('/Mesin');
        }
        
    }
    public function update()
    {
        $model = new Mesin_model;
        $id = $this->request->getPost('id');
        $data = array(
            'NOMOR_IP' => $this->request->getPost('ip'),
            'SERIAL_NUMBER' => $this->request->getPost('sn'),
            'NAMA' => $this->request->getPost('nama')
        );

        //update data
        $success = $model->editMesin($data, $id);
        if($success){
            session()->setFlashdata('success','Diupdate');
            return redirect()->to('/Mesin');
        }else{
            session()->setFlashdata('error','Diupdate');
            return redirect()->to('/Mesin');
        }
    }
    public function hapus()
    {
        $model = new Mesin_model;
        $id = $this->request->getPost('id');
        if (isset($id)) {
            //hapus data
            $success = $model->hapusMesin($id);
            if($success){
                session()->setFlashdata('success','Dihapus');
                return redirect()->to('/Mesin');
            }else{
                session()->setFlashdata('error','Dihapus');
                return redirect()->to('/Mesin');
            }
        } else {

            session()->setFlashdata('error','Dihapus, id data tidak di temukan');
            return redirect()->to('/Mesin');
        }
    }
}
