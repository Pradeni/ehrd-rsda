<?php

namespace App\Controllers;
use App\Models\Manajer_model;
use App\Models\Pegawai_model;
use App\Models\Line_model;

use CodeIgniter\Controller;

class Manajer extends Controller
{
    public function index()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Manajer_model;
        $m_pegawai = new Pegawai_model;
        
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Data Manajer',
            'nav' => 'Manajer'
        );

        $data = array(
            'getManajer' => $model->getManajer(),
            'getPegawai' => $m_pegawai->getPegawaimanajer(),
            'getPegawailine' => $m_pegawai->getPegawailine()
        );

        
        echo view('index/sidebar');
        echo view('func');
        echo view('index/navbar',  $datanav);
        echo view('master/manajer', $data);
        echo view('index/footer');
    }
    public function detail()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Manajer_model;
        $m_line = new Line_model;
        $id = $this->request->getPost('id');
        $nm = $this->request->getPost('nm');

        //ambil nama shift
        
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Detail Anggota Shift',
            'nav' => 'Shift/detail'
        );

        $data = array(
            'getNama' => $nm,
            'getManajer' => $model->getManajer(),
            'getAnggota' => $m_line->getLine($id)
        );

        
        echo view('index/sidebar');
        echo view('func');
        echo view('index/navbar',  $datanav);
        echo view('master/detailline', $data);
        echo view('index/footer');
    }
   
    public function add()
    {
        
        $model = new Manajer_model;
        $data = array(
            'id_ptk' => $this->request->getPost('id_ptk')
        );

        //validasi input
        if(!$this->validate([
            "id_ptk" => 'required|is_unique[manajer.id_ptk]'
        ])){
            session()->setFlashdata('error','Ditambahkan, Nama Pegawai Sudah Masuk ke Manajer');
            return redirect()->to('/Manajer');
        }

        $success = $model->saveManajer($data);
        if($success){
                session()->setFlashdata('success','Ditambahkan');
                return redirect()->to('/Manajer');
        }else{
                session()->setFlashdata('error','Ditambahkan');
                return redirect()->to('/Manajer');
        }
        
    }
    public function addanggota()
    {
        
        $model = new Line_model;
        $id_ptk = $this->request->getPost('ptk');
        $id_manajer = $this->request->getPost('id_manajer');
        $jml_data=count($id_ptk);

        for ($i = 0; $i < $jml_data; $i++){
            $data = [
                
                [
                    'id_ptk' => $id_ptk[$i],
                    'id_manajer' => $id_manajer[$i]
                ],
                
            ];

        //insert data
        $success = $model->saveLine($data);
        $hapus = $model->hapusLinekosong();
        }

        if($success){
                session()->setFlashdata('success1','Ditambahkan');
                return redirect()->to('/Manajer');
        }else{
                session()->setFlashdata('error1','Ditambahkan');
                return redirect()->to('/Manajer');
        }
        
    }
   
    public function updateanggota()
    {
        $model = new Line_model;
        $id = $this->request->getPost('id');
        $id_manajer = $this->request->getPost('id_manajer');
        $jml_data=count($id);

        for ($i = 0; $i < $jml_data; $i++){
            $id_anggota = $id[$i];
            $data = array(
                'id_manajer' => $id_manajer[$i]
            );
            //update data
            $success = $model->editLine($data, $id_anggota);
        }

        if($success){
            session()->setFlashdata('success','Diupdate');
            return redirect()->to('/Manajer');
        }else{
            session()->setFlashdata('error','Diupdate');
            return redirect()->to('/Manajer');
        }
    }
    public function hapus()
    {
        $model = new Manajer_model;
        $m_line = new Line_model;
        $id = $this->request->getPost('id');
        if (isset($id)) { 
            //hapus data
            $success = $model->hapusManajer($id);
            $successhps = $m_line->hapusManajerlineall($id);
            if($success){
                session()->setFlashdata('success','Dihapus');
                return redirect()->to('/Manajer');
            }else{
                session()->setFlashdata('error','Dihapus');
                return redirect()->to('/Manajer');
            }
        } else {

            session()->setFlashdata('error','Dihapus, id data tidak di temukan');
            return redirect()->to('/Shift');
        }
    }
}
