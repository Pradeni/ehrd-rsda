<?php

namespace App\Controllers;
use App\Models\Cuti_model;
use App\Models\Pegawai_model;

use CodeIgniter\Controller;

class Pengajuancuti extends Controller
{
    public function index()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Cuti_model;
        $m_pegawai = new Pegawai_model;
        $id_ptk = session()->get('id_user');
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Pengajuan Cuti',
            'nav' => 'Pengajuancuti'
        );
        echo view('func');
        $data = array(
            'getCuti' => $model->getCutikaryawan($id_ptk,date('Y')),
            'Id_ptk' => $id_ptk,
            'Sisa' => sisacuti($id_ptk,date('Y'))
        );
 
        echo view('index/sidebar');
        echo view('index/navbar', $datanav);
        echo view('master/pengajuancuti', $data);
        echo view('index/footer');
    } 
    public function approveman()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Cuti_model;
        $m_pegawai = new Pegawai_model;
        $id = session()->get('id_user');
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Approve Pengajuan Cuti',
            'nav' => 'Pengajuancuti/approveman'
        );

        echo view('func');
        $id_manajer = idmanajer($id);

        $data = array(
            'getCuti' => $model->getCutiapproveman($id_manajer)
        );
   
        echo view('index/sidebar');
        
        echo view('index/navbar', $datanav);
        echo view('master/approvecutiman', $data);
        echo view('index/footer');
    }
    public function add()
    {
        
        $model = new Cuti_model;
        $sisa = $this->request->getPost('sisa');
        $id_ptk = session()->get('id_user');
        //menghitung jumlah hari
        $tgl1 = strtotime($this->request->getPost('tgl')); 
        $tgl2 = strtotime($this->request->getPost('tgl_akhir')); 

        $tglnow = strtotime(date('Y-m-d'));
        $jarak_hari = $tgl1 - $tglnow;
        $haribatasajuan = ($jarak_hari / 60 / 60 / 24)+1;

        if($haribatasajuan>=30){
            $jarak = $tgl2 - $tgl1;

            $hari = ($jarak / 60 / 60 / 24)+1;

            if($sisa>=$hari || $sisa==99){
                //cek apakah dia manajer line
                $db = \Config\Database::connect();
                $builder = $db->table('manajer');
                $builder->where('id_ptk', $id_ptk);
                $all =  $builder->countAllResults();
                if($all>0){ 
                    $sts = 2;
                }else{
                    $sts = 1;
                }
                $data = array(
                    'tgl_cuti' => $this->request->getPost('tgl'),
                    'tgl_akhircuti' => $this->request->getPost('tgl_akhir'),
                    'alasan' => $this->request->getPost('alasan'),
                    'jml_cuti' => $hari,
                    'sts_approve' => 1,
                    'sts_approve_manajer' => $sts,
                    'id_ptk' => session()->get('id_user'),
                    'tgl_entri' => date('Y-m-d')
                );
        
                $success = $model->saveCuti($data);

                if($success){
                    session()->setFlashdata('success','Ditambahkan ');
                    return redirect()->to('/Pengajuancuti');
                }else{
                    session()->setFlashdata('error','Ditambahkan');
                    return redirect()->to('/Pengajuancuti');
                }
            }else{
                session()->setFlashdata('error','Ditambahkan, Jumlah hari cuti yang di ambil melebihi dari sisa');
                return redirect()->to('/Pengajuancuti');
            }
        }else{
            session()->setFlashdata('error','Ditambahkan, Pengajuan cuti harus diajukan 30 hari sebelumnya');
            return redirect()->to('/Pengajuancuti');
        }

        

    }

    public function update()
    {
        $model = new Cuti_model;
        $id = $this->request->getPost('id');
        $data = array(
            'tgl_cuti' => $this->request->getPost('tgl'),
            'alasan' => $this->request->getPost('alasan')
        );

        //update data
        $success = $model->editCuti($data, $id);
        if($success){
            session()->setFlashdata('success','Diupdate');
            return redirect()->to('/Pengajuancuti');
        }else{
            session()->setFlashdata('error','Diupdate');
            return redirect()->to('/Pengajuancuti');
        }
    }
    public function prosesapprove()
    {
        date_default_timezone_set("Asia/Bangkok");
        $model = new Cuti_model;
        $id = $this->request->getPost('id');
        $data = array(
            'sts_approve_manajer' => 2,
            'id_user_line' => session()->get('id_user'),
            'tgl_approve_line' => date('Y-m-d H:i:s')
        );

        //update data
        $success = $model->editCuti($data, $id);
        if($success){
            session()->setFlashdata('success','Diupdate');
            return redirect()->to('/Pengajuancuti/approveman');
        }else{
            session()->setFlashdata('error','Diupdate');
            return redirect()->to('/Pengajuancuti/approveman');
        }
    }
    public function prosesreject()
    {
        date_default_timezone_set("Asia/Bangkok");
        $model = new Cuti_model;
        $id = $this->request->getPost('id');
        $data = array(
            'sts_approve_manajer' => 3,
            'id_user_line' => session()->get('id_user'),
            'tgl_approve_line' => date('Y-m-d H:i:s')
        );

        //update data
        $success = $model->editCuti($data, $id);
        if($success){
            session()->setFlashdata('success','Diupdate');
            return redirect()->to('/Pengajuancuti/approveman');
        }else{
            session()->setFlashdata('error','Diupdate');
            return redirect()->to('/Pengajuancuti/approveman');
        }
    }

    public function hapus()
    {
        $model = new Cuti_model;
        $id = $this->request->getPost('id');

        if (isset($id)) {
            //hapus data
            $success = $model->hapusCuti($id);
            if($success){
                session()->setFlashdata('success','Dihapus');
                return redirect()->to('/Pengajuancuti');
            }else{
                session()->setFlashdata('error','Dihapus');
                return redirect()->to('/Pengajuancuti');
            }
        } else {

            session()->setFlashdata('error','Dihapus, id data tidak di temukan');
            return redirect()->to('/Pengajuancuti');
        }
    }
}
