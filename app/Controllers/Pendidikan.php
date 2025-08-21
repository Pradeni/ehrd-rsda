<?php

namespace App\Controllers;
use App\Models\Pendidikan_model;

use CodeIgniter\Controller;

class Pendidikan extends Controller
{
    public function index()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        
        $model = new Pendidikan_model;
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Pendidikan',
            'nav' => 'Pendidikan'
        );

        $data = array(
            'getPendidikan' => $model->getPendidikan()
        );

        echo view('index/sidebar');
        echo view('func');
        echo view('index/navbar', $datanav);
        echo view('master/pendidikan', $data);
        echo view('index/footer');
    }

    public function add()
    {
        $model = new Pendidikan_model;
        $data = array(
            'nm_jenjang' => $this->request->getPost('nm_jenjang')
        );

        //validasi input
        if(!$this->validate([
            "nm_jenjang" => 'required|is_unique[pendidikan.nm_jenjang]'
        ])){
            session()->setFlashdata('validation','Jenjang pendidikan tidak boleh sama');
            return redirect()->to('/Pendidikan');
        }

        $success = $model->savePendidikan($data);
        if($success){
            session()->setFlashdata('success','Ditambahkan');
            return redirect()->to('/Pendidikan');
        }else{
            session()->setFlashdata('error','Gagal Ditambahkan');
            return redirect()->to('/Pendidikan');
        }
    }

    public function update()
    {
        $model = new Pendidikan_model;
        $id = $this->request->getPost('id');
        $data = array(
            'nm_jenjang' => $this->request->getPost('nm_jenjang')
        );

        //update data
        $success = $model->editPendidikan($data, $id);
        if($success){
            session()->setFlashdata('success','Diupdate');
            return redirect()->to('/Pendidikan');
        }else{
            session()->setFlashdata('error','Gagal Diupdate');
            return redirect()->to('/Pendidikan');
        }
    }

    public function hapus()
    {
        $model = new Pendidikan_model;
        $id = $this->request->getPost('id');
        if (isset($id)) {
            //hapus data
            $success = $model->hapusPendidikan($id);
            if($success){
                session()->setFlashdata('success','Dihapus');
                return redirect()->to('/Pendidikan');
            }else{
                session()->setFlashdata('error','Gagal Dihapus');
                return redirect()->to('/Pendidikan');
            }
        } else {
            session()->setFlashdata('error','Gagal Dihapus, ID data tidak ditemukan');
            return redirect()->to('/Pendidikan');
        }
    }
}
