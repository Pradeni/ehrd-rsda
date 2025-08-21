<?php

namespace App\Controllers;
use App\Models\Lokasi_model;

use CodeIgniter\Controller;

class Lokasi extends Controller
{
    public function index()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Lokasi_model;
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Lokasi Asset',
            'nav' => 'Lokasi asset'
        );

        $data = array(
            'getLokasi' => $model->getLokasi()
        );

        echo view('index/sidebar');
        echo view('func');
        echo view('index/navbar', $datanav);
        echo view('master/lokasi', $data);
        echo view('index/footer');
    }

    public function add()
    {
        
        $model = new Lokasi_model;
        $data = array(
            'nm_lokasi' => $this->request->getPost('nm_lokasi')
        );

        //validasi input
        if(!$this->validate([
            "nm_lokasi" => 'required|is_unique[r_lokasi.nm_lokasi]'
        ])){
            session()->setFlashdata('validation','Nama Lokasi Asset tidak boleh sama');
            return redirect()->to('/Lokasi');
        }

       
        $success = $model->saveLokasi($data);
        if($success){
            session()->setFlashdata('success','Ditambahkan');
            return redirect()->to('/Lokasi');
        }else{
            session()->setFlashdata('error','Ditambahkan');
            return redirect()->to('/Lokasi');
        }
       
        
        
    }

    public function update()
    {
        $model = new Lokasi_model;
        $id = $this->request->getPost('id');
        $data = array(
            'nm_lokasi' => $this->request->getPost('nm_lokasi')
        );

        //update data
        $success = $model->editLokasi($data, $id);
        if($success){
            session()->setFlashdata('success','Diupdate');
            return redirect()->to('/Lokasi');
        }else{
            session()->setFlashdata('error','Diupdate');
            return redirect()->to('/Lokasi');
        }
    }

    
    public function hapus()
    {
        $model = new Lokasi_model;
        $id = $this->request->getPost('id');
        if (isset($id)) {
            //hapus data
            $success = $model->hapusLokasi($id);
            if($success){
                session()->setFlashdata('success','Dihapus');
                return redirect()->to('/Lokasi');
            }else{
                session()->setFlashdata('error','Dihapus');
                return redirect()->to('/Lokasi');
            }
        } else {

            session()->setFlashdata('error','Dihapus, id data tidak di temukan');
            return redirect()->to('/Lokasi');
        }
    }
}
