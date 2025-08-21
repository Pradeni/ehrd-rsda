<?php

namespace App\Controllers;
use App\Models\Jeniskontrak_model;

use CodeIgniter\Controller;
 
class Jeniskontrak extends Controller
{
    public function index()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Jeniskontrak_model;
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Jenis Kontrak',
            'nav' => 'Jeniskontrak'
        );

        $data = array(
            'getJeniskontrak' => $model->getJenis()
        );

        echo view('index/sidebar');
        echo view('func');
        echo view('index/navbar', $datanav);
        echo view('master/jeniskontrak', $data);
        echo view('index/footer');
    }

    public function add()
    {
        
        $model = new Jeniskontrak_model;
        $data = array(
            'nm_jenis_kontrak' => $this->request->getPost('nm_jenis')
        );

        //validasi input
        if(!$this->validate([
            "nm_jenis" => 'required|is_unique[r_jenis_kontrak.nm_jenis_kontrak]'
        ])){
            session()->setFlashdata('validation','Jenis Asset tidak boleh sama');
            return redirect()->to('/Jeniskontrak');
        }

       
        $success = $model->saveJenis($data);
        if($success){
            session()->setFlashdata('success','Ditambahkan');
            return redirect()->to('/Jeniskontrak');
        }else{
            session()->setFlashdata('error','Ditambahkan');
            return redirect()->to('/Jeniskontrak');
        }
       
        
        
    }

    public function update()
    {
        $model = new Jeniskontrak_model;
        $id = $this->request->getPost('id');
        $data = array(
            'nm_jenis_kontrak' => $this->request->getPost('nm_jenis')
        );

        //update data
        $success = $model->editJenis($data, $id);
        if($success){
            session()->setFlashdata('success','Diupdate');
            return redirect()->to('/Jeniskontrak');
        }else{
            session()->setFlashdata('error','Diupdate');
            return redirect()->to('/Jeniskontrak');
        }
    }

    
    public function hapus()
    {
        $model = new Jeniskontrak_model;
        $id = $this->request->getPost('id');
        if (isset($id)) {
            //hapus data
            $success = $model->hapusJenis($id);
            if($success){
                session()->setFlashdata('success','Dihapus');
                return redirect()->to('/Jeniskontrak');
            }else{
                session()->setFlashdata('error','Dihapus');
                return redirect()->to('/Jeniskontrak');
            }
        } else {

            session()->setFlashdata('error','Dihapus, id data tidak di temukan');
            return redirect()->to('/Jeniskontrak');
        }
    }
}
