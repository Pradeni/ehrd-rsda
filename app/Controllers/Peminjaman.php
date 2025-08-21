<?php

namespace App\Controllers;
use App\Models\Peminjaman_model;
use App\Models\Pegawai_model;

use CodeIgniter\Controller;

class Peminjaman extends Controller
{
    public function index()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Peminjaman_model;
        $m_pegawai = new Pegawai_model;
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Approve Peminjaman',
            'nav' => 'Peminjaman'
        );
  
        $data = array(
            'getPeminjaman' => $model->getPeminjaman(),
            'getPeminjamanapprove' => $model->getPeminjamanapprove(),
            'getAsset' => $model->getAsset(),
            'getPegawai' => $m_pegawai->getPegawai()
        );

        echo view('index/sidebar');
        echo view('func');
        echo view('index/navbar', $datanav);
        echo view('master/peminjaman', $data);
        echo view('index/footer');
    }

    public function add()
    {
        
        $model = new Peminjaman_model;
        echo view('func');
        $id = $this->request->getPost('id_asset');
        $sisa = jmlasset($id);
        $jml = $this->request->getPost('jml');

        if($sisa<$jml){
            session()->setFlashdata('errorpinjam','Ditambahkan, Jumlah dipinjam melebihi sisa asset');
            return redirect()->to('/Peminjaman');
        }else{
            $data = array(
                'id_barang' => $this->request->getPost('id_asset'),
                'id_peminjam' => $this->request->getPost('id_peminjam'),
                'approve_pinjam' => 2,
                'keterangan' => $this->request->getPost('ket'),
                'sts_transaksi' => 2,
                'tgl_transaksi' => date('Y-m-d'),
                'id_user' => session()->get('id_user'),
                'jml_pinjam' => $this->request->getPost('jml'),
                'id_pengembalian' => 1
            );
    
            $success = $model->saveTransaksi($data);
        }
        
        if($success){
            session()->setFlashdata('successpinjam','Ditambahkan');
            return redirect()->to('/Peminjaman');
        }else{
            session()->setFlashdata('errorpinjam','Ditambahkan');
            return redirect()->to('/Peminjaman');
        }

    }

    public function update()
    {
        $model = new Peminjaman_model;
        $id = $this->request->getPost('id');
        $data = array(
            'id_peminjam' => $this->request->getPost('id_peminjam'),
            'keterangan' => $this->request->getPost('ket'),
            'tgl_transaksi' => $this->request->getPost('tgl'),
            'jml_pinjam' => $this->request->getPost('jml')
        );

        //update data
        $success = $model->editPeminjaman($data, $id);
        if($success){
            session()->setFlashdata('successpinjam','Diupdate');
            return redirect()->to('/Peminjaman');
        }else{
            session()->setFlashdata('errorpinjam','Diupdate');
            return redirect()->to('/Peminjaman');
        }
    }

    public function approve()
    {
        $model = new Peminjaman_model;
        $id = $this->request->getPost('id');
        $data = array(
            'approve_pinjam' => 2
        );

        //update data
        $success = $model->editPeminjaman($data, $id);
        if($success){
            session()->setFlashdata('successapprove','Approve');
            return redirect()->to('/Peminjaman');
        }else{
            session()->setFlashdata('errorapprove','Approve');
            return redirect()->to('/Peminjaman');
        }
    }
 
    
    public function hapus()
    {
        $model = new Peminjaman_model;
        $id = $this->request->getPost('id');
        $id_asset = $this->request->getPost('id_asset');
        $data = array(
            'sts_barang' => 1
        );
        $success1 = $model->editBarang($data, $id_asset);
        if (isset($id)) {
            //hapus data
            $success = $model->hapusPeminjaman($id);
            if($success){
                session()->setFlashdata('success','Dihapus');
                return redirect()->to('/Peminjaman');
            }else{
                session()->setFlashdata('error','Dihapus');
                return redirect()->to('/Peminjaman');
            }
        } else {

            session()->setFlashdata('error','Dihapus, id data tidak di temukan');
            return redirect()->to('/Peminjaman');
        }
    }
}
