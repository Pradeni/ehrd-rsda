<?php

namespace App\Controllers;
use App\Models\Pengembalian_model;
use App\Models\Peminjaman_model;
use App\Models\Pegawai_model;

use CodeIgniter\Controller;

class Pengembalian extends Controller
{
    public function index()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Pengembalian_model;
        $m_pinjam = new Peminjaman_model;
        $m_pegawai = new Pegawai_model;
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Pengembalian',
            'nav' => 'Pengembalian'
        ); 
  
        $data = array(
            'getPengembalian' => $model->getPengembalian(),
            'getPeminjaman' => $m_pinjam->getPeminjamanblmkembali(),
            'getKondisi' => $model->getKondisi()
        );

        echo view('index/sidebar');
        echo view('func');
        echo view('index/navbar', $datanav);
        echo view('master/pengembalian', $data);
        echo view('index/footer');
    }

    public function add()
    {
        
        $model = new Pengembalian_model;
        echo view('func');
        $id = $this->request->getPost('id_transaksi');
        $jmlpinjam = jmlbarangpinjam($id);
        $jmlkembali = $this->request->getPost('jml');

        //ambil data peminjam
        $db = \Config\Database::connect();
        $query = $db->query("SELECT id_barang,id_peminjam FROM t_transaksi where id_transaksi='$id'");
        $row = $query->getRow();

        if($jmlkembali>$jmlpinjam){
            session()->setFlashdata('error','Ditambahkan, Jumlah melebihi yang di pinjam');
            return redirect()->to('/Pengembalian');
        }else{
            $data = array(
                'id_barang' => $row->id_barang,
                'id_peminjam' => $row->id_peminjam,
                'keterangan' => $this->request->getPost('ket'),
                'sts_transaksi' => 3,
                'tgl_transaksi' => date('Y-m-d'),
                'jml_kembali' => $this->request->getPost('jml'),
                'id_user' => session()->get('id_user')
            );
        }

        $data1 = array(
            'id_pengembalian' => 2
        );

        $success = $model->saveTransaksi($data);

        //cek apakah jumlah pinjam sama dengan jumlah yang di kembalikan
        if($jmlkembali==$jmlpinjam){
        $success2 = $model->editPengembalian($data1, $id);
        }

        if($success){
            session()->setFlashdata('success','Ditambahkan');
            return redirect()->to('/Pengembalian');
        }else{
            session()->setFlashdata('error','Ditambahkan');
            return redirect()->to('/Pengembalian');
        }

    }

    public function update()
    {
        $model = new Pengembalian_model;
        $id = $this->request->getPost('id');
        $data = array(
            'keterangan' => $this->request->getPost('ket'),
            'tgl_transaksi' => $this->request->getPost('tgl')
        );

        //update data
        $success = $model->editPengembalian($data, $id);
        if($success){
            session()->setFlashdata('success','Diupdate');
            return redirect()->to('/Pengembalian');
        }else{
            session()->setFlashdata('error','Diupdate');
            return redirect()->to('/Pengembalian');
        }
    }

    
    public function hapus()
    {
        $model = new Pengembalian_model;
        $id = $this->request->getPost('id');
        $id_barang = $this->request->getPost('id_asset');
        $id_peminjam = $this->request->getPost('id_peminjam');
        $data = array(
            'id_pengembalian' => 1
        );

        $success1 = $model->editPengembalianstspinjam($data, $id_barang, $id_peminjam);
        if (isset($id)) {
            //hapus data
            $success = $model->hapusPengembalian($id);
            if($success){
                session()->setFlashdata('success','Dihapus');
                return redirect()->to('/Pengembalian');
            }else{
                session()->setFlashdata('error','Dihapus');
                return redirect()->to('/Pengembalian');
            }
        } else {

            session()->setFlashdata('error','Dihapus, id data tidak di temukan');
            return redirect()->to('/Pengembalian');
        }
    }
}
