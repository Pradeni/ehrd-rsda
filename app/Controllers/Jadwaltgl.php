<?php

namespace App\Controllers;
use App\Models\Jenisketenagaan_model;
use App\Models\Pegawai_model;
use App\Models\Shift_model;
use App\Models\Libur_model;
use App\Models\Jadwalabsen_model;
use CodeIgniter\Controller;

class Jadwaltgl extends Controller
{
    public function index()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        ini_set('max_execution_time', 1000); // 1000 detik
        $model = new Libur_model;
        $m_jenis = new Jenisketenagaan_model;
        $m_pegawai = new Pegawai_model;
        $m_shift = new Shift_model;
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Jadwal Shift Berdsarkan Tanggal',
            'nav' => 'Jadwaltgl'
        );
        $bln = $this->request->getVar('bln');
        $thn = $this->request->getVar('thn');
        $jenis = $this->request->getVar('jenis');
                                            
        if(isset($jenis)){
            //jumlah hari
            $jml_hari = cal_days_in_month(CAL_GREGORIAN, $bln, $thn) ;
            $data = array(
                'getShift' => $m_shift->getShift(),
                'getJenis' => $m_jenis->getJenis(),
                'getPegawai' => $m_pegawai->getPegawainonsihftjenis($jenis),
                'getBulan' => $bln,
                'getTahun' => $thn,
                'idJenis' => $jenis,
                'Jumlahhari' => $jml_hari
            );
        }else{ 
           
            $data = array(
                'getJenis' => $m_jenis->getJenis(),
                'getPegawai' => $m_pegawai->getPegawainonsihftjenis($jenis),
                'idJenis' => $jenis,
                'getBulan' => 0,
                'getTahun' => 0
            );
        }
 
        echo view('index/sidebar');
        echo view('func');
        echo view('index/navbar',  $datanav);
        echo view('setting/jadwaltgl', $data);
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
        $jenis = $this->request->getVar('jenis');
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
                return redirect()->to('/Jadwaltgl/?bln='.$bln.'&thn='.$thn.'&jenis='.$jenis);
        }else{
                session()->setFlashdata('error','Ditambahkan');
                return redirect()->to('/Jadwaltgl/?bln='.$bln.'&thn='.$thn.'&jenis='.$jenis);
        }
        
    }
    public function update()
    {
        $model = new Jadwalabsen_model;
        $bln = $this->request->getVar('bln');
        $thn = $this->request->getVar('thn');
        $jenis = $this->request->getVar('jenis');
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
            return redirect()->to('/Jadwaltgl/?bln='.$bln.'&thn='.$thn.'&jenis='.$jenis);
        }else{
            session()->setFlashdata('success','Diupdate');
            return redirect()->to('/Jadwaltgl/?bln='.$bln.'&thn='.$thn.'&jenis='.$jenis);
        }
    }
    public function hapus()
    {
        $model = new Jadwalabsen_model;
        $id = $this->request->getPost('id');
        $bln = $this->request->getVar('bln');
        $thn = $this->request->getVar('thn');
        $jenis = $this->request->getVar('jenis');
        $thn = date('Y');
        if (isset($id)) {
            //hapus data
            $success = $model->hapusJadwal($id,$bln,$thn);
            if($success){
                session()->setFlashdata('success','Dihapus');
                return redirect()->to('/Jadwaltgl/?bln='.$bln.'&thn='.$thn.'&jenis='.$jenis);
            }else{
                session()->setFlashdata('error','Dihapus');
                return redirect()->to('/Jadwaltgl/?bln='.$bln.'&thn='.$thn.'&jenis='.$jenis);
            }
        } else {

            session()->setFlashdata('error','Dihapus, id data tidak di temukan');
            return redirect()->to('/Jadwaltgl/?bln='.$bln.'&thn='.$thn.'&jenis='.$jenis);
        }
    }
}
