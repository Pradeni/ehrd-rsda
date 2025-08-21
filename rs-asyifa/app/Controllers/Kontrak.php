<?php

namespace App\Controllers;
use App\Models\Kontrak_model;
use App\Models\Pegawai_model;
use App\Models\Jeniskontrak_model;

use CodeIgniter\Controller;

class Kontrak extends Controller
{
    public function index()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Kontrak_model;
        $m_pegawai = new Pegawai_model;
        $m_jenis = new Jeniskontrak_model;
        
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Kontrak Kerja',
            'nav' => 'Kontrak'
        );
 
        $data = array(
            'getKontrak' => $model->getKontrakbaru(),
            'getJenis' => $m_jenis->getJenis(),
            'getPegawai' => $m_pegawai->getPegawaikontrak()
        );

        
        echo view('index/sidebar');
        echo view('func');
        echo view('index/navbar',  $datanav);
        echo view('master/kontrak', $data);
        echo view('index/footer');
    }
    public function perpanjangan()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Kontrak_model;
        $m_pegawai = new Pegawai_model;
        $m_jenis = new Jeniskontrak_model;
        
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Perpanjangan Kontrak Kerja',
            'nav' => 'Kontrak/perpanjangan'
        );
 
        $data = array(
            'getKontrak' => $model->getKontrakperpanjangan(),
            'getJenis' => $m_jenis->getJenis(),
            'getPegawai' => $m_pegawai->getPegawaiudahkontrak()
        );

        
        echo view('index/sidebar');
        echo view('func');
        echo view('index/navbar',  $datanav);
        echo view('master/kontrakperpanjangan', $data);
        echo view('index/footer');
    }
    public function history()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Kontrak_model;
        $m_pegawai = new Pegawai_model;
        $m_jenis = new Jeniskontrak_model;
        $id_ptk = $this->request->getPost('id_ptk');

        //nama pegawai
        $db = \Config\Database::connect();
        $query = $db->query("SELECT nama_ptk FROM t_ptk where id_ptk='$id_ptk'");
        $row = $query->getRow();

        if(empty($this->request->getPost('id_ptk'))){
            $nm= "";
        }else{
            $nm= $row->nama_ptk;
        }
        
        
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Perpanjangan Kontrak Kerja',
            'nav' => 'Kontrak/history'
        );
 
        $data = array(
            'getKontrak' => $model->getKontrakdetail($id_ptk),
            'getPegawai' => $m_pegawai->getPegawaiall(),
            'nm' => $nm
        );

        
        echo view('index/sidebar');
        echo view('func');
        echo view('index/navbar',  $datanav);
        echo view('master/kontrakhistory', $data);
        echo view('index/footer');
    }
    public function add()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Kontrak_model;
        $id_ptk = $this->request->getPost('id_ptk');

        //kontrak ke
        $db = \Config\Database::connect();
        $query = $db->query("SELECT max(kontrak_ke) as kodeTerbesar FROM kontrak where id_ptk='$id_ptk'");
        $row = $query->getRow();
        $kode_pilihan= $row->kodeTerbesar;
        $kontrak = $kode_pilihan+1;
            
        $data = array(
            'id_ptk' => $id_ptk,
            'sts_kontrak' => $this->request->getPost('jenis'),
            'mulai_kontrak' => $this->request->getPost('tgl_mulai'),
            'akhir_kontrak' => $this->request->getPost('tgl_akhir'),
            'salary' => $this->request->getPost('salary'),
            'rapelan' => $this->request->getPost('rapelan'),
            'kontrak_ke' => $kontrak,
            'sts_aktif' => 1
        );


        $success = $model->saveKontrak($data);
        if($success){
                session()->setFlashdata('success','Ditambahkan');
                return redirect()->to('/Kontrak');
        }else{
                session()->setFlashdata('error','Ditambahkan');
                return redirect()->to('/Kontrak');
        }
        
    }
    public function addpanjang()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Kontrak_model;
        $id_ptk = $this->request->getPost('id_ptk');

        //kontrak ke
        $db = \Config\Database::connect();
        $query = $db->query("SELECT max(kontrak_ke) as kodeTerbesar FROM kontrak where id_ptk='$id_ptk'");
        $row = $query->getRow();
        $kode_pilihan= $row->kodeTerbesar;
        $kontrak = $kode_pilihan+1;
            
        $data = array(
            'id_ptk' => $id_ptk,
            'sts_kontrak' => $this->request->getPost('jenis'),
            'mulai_kontrak' => $this->request->getPost('tgl_mulai'),
            'akhir_kontrak' => $this->request->getPost('tgl_akhir'),
            'salary' => $this->request->getPost('salary'),
            'rapelan' => $this->request->getPost('rapelan'),
            'kontrak_ke' => $kontrak,
            'sts_aktif' => 1
        );

        $datastsaktif = array(
            'sts_aktif' => 0
        );

 
        $success = $model->saveKontrak($data);
        //update data
        $successedit = $model->editKontrakaktif($datastsaktif, $id_ptk, $kode_pilihan);
        if($success){
                session()->setFlashdata('success','Ditambahkan');
                return redirect()->to('/Kontrak/perpanjangan');
        }else{
                session()->setFlashdata('error','Ditambahkan');
                return redirect()->to('/Kontrak/perpanjangan');
        }
        
    }
    public function update()
    {
        $model = new Kontrak_model;
        $id = $this->request->getPost('id');
        $data = array(
            'mulai_kontrak' => $this->request->getPost('tgl_mulai'),
            'akhir_kontrak' => $this->request->getPost('tgl_akhir'),
            'salary' => $this->request->getPost('salary'),
            'rapelan' => $this->request->getPost('rapelan')
        );

        //update data
        $success = $model->editKontrak($data, $id);
        if($success){
            session()->setFlashdata('success','Diupdate');
            return redirect()->to('/Kontrak');
        }else{
            session()->setFlashdata('error','Diupdate');
            return redirect()->to('/Kontrak');
        }
    }
    public function updatepanjang()
    {
        $model = new Kontrak_model;
        $id = $this->request->getPost('id');
        $data = array(
            'mulai_kontrak' => $this->request->getPost('tgl_mulai'),
            'akhir_kontrak' => $this->request->getPost('tgl_akhir'),
            'salary' => $this->request->getPost('salary'),
            'rapelan' => $this->request->getPost('rapelan')
        );

        //update data
        $success = $model->editKontrak($data, $id);
        if($success){
            session()->setFlashdata('success','Diupdate');
            return redirect()->to('/Kontrak/perpanjangan');
        }else{
            session()->setFlashdata('error','Diupdate');
            return redirect()->to('/Kontrak/perpanjangan');
        }
    }
    public function hapus()
    {
        $model = new Kontrak_model;
        $id = $this->request->getPost('id');
        if (isset($id)) {
            //hapus data
            $success = $model->hapusKontrak($id);
            if($success){
                session()->setFlashdata('success','Dihapus');
                return redirect()->to('/Kontrak');
            }else{
                session()->setFlashdata('error','Dihapus');
                return redirect()->to('/Kontrak');
            }
        } else {

            session()->setFlashdata('error','Dihapus, id data tidak di temukan');
            return redirect()->to('/Kontrak');
        }
    }
    public function hapuspanjang()
    {
        $model = new Kontrak_model;
        $id = $this->request->getPost('id');
        if (isset($id)) {
            //hapus data
            $success = $model->hapusKontrak($id);
            if($success){
                session()->setFlashdata('success','Dihapus');
                return redirect()->to('/Kontrak/perpanjangan');
            }else{
                session()->setFlashdata('error','Dihapus');
                return redirect()->to('/Kontrak/perpanjangan');
            }
        } else {

            session()->setFlashdata('error','Dihapus, id data tidak di temukan');
            return redirect()->to('/Kontrak/perpanjangan');
        }
    }
}
