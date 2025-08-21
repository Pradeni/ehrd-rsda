<?php

namespace App\Controllers;
use App\Models\Penghapusan_model;

use CodeIgniter\Controller;

class Penghapusan extends Controller
{
    public function index()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Penghapusan_model;
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Penghapusan',
            'nav' => 'Penghapusan'
        );
 
        $data = array(
            'getPenghapusan' => $model->getPenghapusan(),
            'getAsset' => $model->getAsset()
        );

        echo view('index/sidebar');
        echo view('func');
        echo view('index/navbar', $datanav);
        echo view('master/penghapusan', $data);
        echo view('index/footer');
    }

    public function add()
    {
        
        $model = new Penghapusan_model; 
        $id = $this->request->getPost('id_asset');
        $jml_hapus = $this->request->getPost('jml');
        echo view('func');
        $sisa = jmlasset($id);

        if($sisa<$jml_hapus){
            session()->setFlashdata('error','Ditambahkan, Jumlah asset dihapus melebihi sisa asset');
            return redirect()->to('/Penghapusan');
        }else{
            $data = array(
                'id_barang' => $this->request->getPost('id_asset'),
                'keterangan' => $this->request->getPost('ket'),
                'jml_hapus' => $jml_hapus,
                'sts_transaksi' => 4,
                'tgl_transaksi' => date('Y-m-d'),
                'id_user' => session()->get('id_user')
            );

            //cek apakah ada asset terpinjam
            $db = \Config\Database::connect();
            $builder = $db->table('t_transaksi');
            $builder->where('id_barang', $id);
            $builder->where('sts_transaksi', 2);
            $builder->where('approve_pinjam', 2);
            $builder->where('id_pengembalian', 1);
            $all =  $builder->countAllResults();

            $data1 = array(
                'sts_barang' => 4
            );

            if($all==0 AND ($sisa==$jml_hapus)){
                $success1 = $model->editBarang($data1, $id);
            }
            
            $success = $model->saveTransaksi($data);
            if($success){
                session()->setFlashdata('success','Ditambahkan');
                return redirect()->to('/Penghapusan');
            }else{
                session()->setFlashdata('error','Ditambahkan');
                return redirect()->to('/Penghapusan');
            }
        }

    }

    public function update()
    {
        $model = new Penghapusan_model;
        $id = $this->request->getPost('id');
        $data = array(
            'keterangan' => $this->request->getPost('ket'),
            'tgl_transaksi' => $this->request->getPost('tgl')
        );

        //update data
        $success = $model->editPenghapusan($data, $id);
        if($success){
            session()->setFlashdata('success','Diupdate');
            return redirect()->to('/Penghapusan');
        }else{
            session()->setFlashdata('error','Diupdate');
            return redirect()->to('/Penghapusan');
        }
    }

    
    public function hapus()
    {
        $model = new Penghapusan_model;
        $id = $this->request->getPost('id');
        $id_barang = $this->request->getPost('id_asset');
        $data = array(
            'sts_barang' => 1
        );

        $success1 = $model->editBarang($data, $id_barang);

        if (isset($id)) {
            //hapus data
            $success = $model->hapusPenghapusan($id);
            if($success){
                session()->setFlashdata('success','Dihapus');
                return redirect()->to('/Penghapusan');
            }else{
                session()->setFlashdata('error','Dihapus');
                return redirect()->to('/Penghapusan');
            }
        } else {

            session()->setFlashdata('error','Dihapus, id data tidak di temukan');
            return redirect()->to('/Penghapusan');
        }
    }
}
