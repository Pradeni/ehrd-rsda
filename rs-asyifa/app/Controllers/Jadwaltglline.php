<?php

namespace App\Controllers;
use App\Models\Manajerline_model;
use App\Models\Pegawai_model;
use App\Models\Shift_model;
use App\Models\Libur_model;
use App\Models\Jadwalabsen_model;
use CodeIgniter\Controller;

class Jadwaltglline extends Controller
{
    public function index()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        ini_set('max_execution_time', 1000); // 1000 detik
        $model = new Manajerline_model;
        $m_pegawai = new Pegawai_model;
        $m_shift = new Shift_model;
        $id_ptk = session()->get('id_user');
        echo view('func');
        $id_man = idmanajer($id_ptk);
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Jadwal Shift Berdsarkan Tanggal',
            'nav' => 'Jadwaltglline'
        );
        $bln = $this->request->getVar('bln');
        $thn = $this->request->getVar('thn');               
        if(isset($bln)){
            //jumlah hari
            $jml_hari = cal_days_in_month(CAL_GREGORIAN, $bln, $thn) ;
            $data = array(
                'getShift' => $m_shift->getShift(),
                'getPegawai' => $model->getMManajerline($id_man),
                'getBulan' => $bln,
                'getTahun' => $thn,
                'Jumlahhari' => $jml_hari
            );
        }else{ 
          
            $data = array(
                'getPegawai' => $model->getMManajerline($id_man),
                'getShift' => $m_shift->getShift(),
                'getBulan' => 0
            );
        }

        echo view('index/sidebar'); 
        echo view('index/navbar',  $datanav);
        echo view('setting/jadwaltglline', $data);
        echo view('index/footer');
    }
   
    public function add()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Jadwalabsen_model;
        $bln = $this->request->getVar('bln');
        $thn = $this->request->getVar('thn');
        $shift = $this->request->getVar('shift');
        $jml_data=count($shift);
        for ($i = 0; $i < $jml_data; $i++){
            $tgl = $thn.'-'.$bln.'-'.($i+1);
            $data = [
                
                [
                    'id_ptk' => $this->request->getPost('id_ptk'),
                    'tgl_jadwal' => $tgl,
                    'bulan' => $bln,
                    'id_shift' => $shift[$i]
                ],
                
            ];

        //insert data 
        $success = $model->saveJadwal($data);
        }

        if($success){
                session()->setFlashdata('success','Ditambahkan');
                return redirect()->to('/Jadwaltglline/?bln='.$bln.'&thn='.$thn);
        }else{
                session()->setFlashdata('error','Ditambahkan');
                return redirect()->to('/Jadwaltglline/?bln='.$bln.'&thn='.$thn);
        }
        
    }
    public function update()
    {
        $model = new Jadwalabsen_model;
        $bln = $this->request->getVar('bln');
        $shift = $this->request->getVar('shift');
        $jml_data=count($shift);
        for ($i = 0; $i < $jml_data; $i++){
            $tgl = date('Y').'-'.$bln.'-'.($i+1);
            $data = [
                
                [
                    'id_ptk' => $this->request->getPost('id_ptk'),
                    'tgl_jadwal' => $tgl,
                    'bulan' => $bln,
                    'id_shift' => $shift[$i]
                ],
                
            ];

        //update data
        $success = $model->editJadwal($data);
        }

        if($success){
            session()->setFlashdata('success','Diupdate');
            return redirect()->to('/Jadwaltglline/?bln='.$bln);
        }else{
            session()->setFlashdata('success','Diupdate');
            return redirect()->to('/Jadwaltglline/?bln='.$bln);
        }
    }
    public function hapus()
    {
        $model = new Jadwalabsen_model;
        $id = $this->request->getPost('id');
        $bln = $this->request->getVar('bln');
       
        $thn = date('Y');
        if (isset($id)) {
            //hapus data
            $success = $model->hapusJadwal($id,$bln,$thn);
            if($success){
                session()->setFlashdata('success','Dihapus');
                return redirect()->to('/Jadwaltglline/?bln='.$bln);
            }else{
                session()->setFlashdata('error','Dihapus');
                return redirect()->to('/Jadwaltglline/?bln='.$bln);
            }
        } else {

            session()->setFlashdata('error','Dihapus, id data tidak di temukan');
            return redirect()->to('/Jadwaltglline/?bln='.$bln);
        }
    }
}
