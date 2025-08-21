<?php

namespace App\Controllers;
use App\Models\Pegawai_model;
use App\Models\Jadwalabsen_model;
use App\Models\Jenisketenagaan_model;

use CodeIgniter\Controller;

class Import extends Controller
{
    public function index()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Pegawai_model;
        $m_jenis = new Jenisketenagaan_model;
        
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Import Data Pegawai',
            'nav' => 'Import'
        );

        $data = array(
            'getJenis' => $m_jenis->getJenis()
        );

         
        echo view('index/sidebar');
        echo view('func');
        echo view('index/navbar',  $datanav);
        echo view('master/import', $data);
        echo view('index/footer');
    }
   
    public function add()
    {
        
        $model = new Pegawai_model;
        $jenis = $this->request->getPost('jenis');
        $file_excel = $this->request->getFile('file');
		$ext = $file_excel->getClientExtension();
		if($ext == 'xls') {
			$render = new \PhpOffice\PhpSpreadsheet\Reader\Xls();
		} else {
			$render = new \PhpOffice\PhpSpreadsheet\Reader\Xlsx();
		}
		$spreadsheet = $render->load($file_excel);
	
		$data = $spreadsheet->getActiveSheet()->toArray();
		foreach($data as $x => $row) {
			if ($x == 0) {
				continue;
			}
				
				$nip = $row[0];
	
				$db = \Config\Database::connect();
				$ceknip = $db->table('t_ptk')->getWhere(['nip'=>$nip])->getResult();

				if(count($ceknip) > 0) {
                    if($jenis==1){
                        $simpandata = [
                            'nip' => $row[0],
                            'nik' => $row[1],
                            'nama_ptk'=> $row[2],
                            'nama_panggilan'=> $row[3],
                            'id_divisi'=> $row[4],
                            'kd_jenis_kelamin'=> $row[5],
                            'id_jenis_ptk'=> $row[6],
                            'alamat'=> $row[7],
                            'no_hp'=> $row[8],
                            'tempat_lahir'=> $row[9],
                            'tgl_lahir'=> $row[10],
                            'tgl_join'=> $row[11],
                            'batas_cuti'=> $row[12],
                            'nomor_absensi'=> $row[13]
                        ];
            
                        $success = $model->editPegawainip($simpandata, $nip);
                    }else{
                        session()->setFlashdata('error','Import, NIP ada yang sama');
                        return redirect()->to('/Import');
                    }
					
				} else {
	
				$simpandata = [
					'nip' => $row[0],
                    'nik' => $row[1],
                    'nama_ptk'=> $row[2],
                    'nama_panggilan'=> $row[3],
                    'id_divisi'=> $row[4],
                    'kd_jenis_kelamin'=> $row[5],
                    'id_jenis_ptk'=> $row[6],
                    'alamat'=> $row[7],
                    'no_hp'=> $row[8],
                    'tempat_lahir'=> $row[9],
                    'tgl_lahir'=> $row[10],
                    'tgl_join'=> $row[11],
                    'batas_cuti'=> $row[12],
                    'nomor_absensi'=> $row[13],
                    'status_ptk'=> 1,
                    'password'=> password_hash(123,PASSWORD_DEFAULT)
				];
	
				$success = $model->savePegawai($simpandata);
			}
		}
        if($success){
            session()->setFlashdata('success','Import');
            return redirect()->to('/Import');
        }else{
                session()->setFlashdata('error','Import');
                return redirect()->to('/Import');
        }
		
    }
    public function addshift()
    {
        
        $model = new Jadwalabsen_model;
       
        $file_excel = $this->request->getFile('file');
		$ext = $file_excel->getClientExtension();
		if($ext == 'xls') {
			$render = new \PhpOffice\PhpSpreadsheet\Reader\Xls();
		} else {
			$render = new \PhpOffice\PhpSpreadsheet\Reader\Xlsx();
		}
		$spreadsheet = $render->load($file_excel);
	
		$data = $spreadsheet->getActiveSheet()->toArray();
		foreach($data as $x => $row) {
			if ($x == 0) {
				continue;
			}
				
				$nip = $row[0];
                $tgl = $row[1];
                
				$db = \Config\Database::connect();
                $ceknip = $db->table('t_ptk')->getWhere(['nip'=>$nip])->getResult();
                if(count($ceknip) > 0) {
                    $query_kary = $db->query("SELECT id_ptk FROM t_ptk where nip='$nip'");
                    $row_kary = $query_kary->getRow();
                    $id_ptk = $row_kary->id_ptk;

                    //cek id dan tgl
                    $builder = $db->table('jadwal_absen');
                    $builder->where('id_ptk', $id_ptk);
                    $builder->where('tgl_jadwal', $row[1]);
                    $jml =  $builder->countAllResults();

                    $simpandata = [
                        'id_ptk' => $id_ptk,
                        'tgl_jadwal' => $row[1],
                        'id_shift'=> $row[2],
                        'bulan'=> $row[3]
                    ];

                    if($jml>0){
                        $success = $model->editJadwalimport($simpandata, $id_ptk, $tgl);
                    }else{
                        $success = $model->saveJadwal($simpandata);
                    }

                    
                }else{
                    session()->setFlashdata('errorshift','Import, ada NIP tidak terdeteksi');
                    return redirect()->to('/Import');
                }

            
        }
        
        if($success){
            session()->setFlashdata('successshift','Import');
            return redirect()->to('/Import');
        }else{
            session()->setFlashdata('errorshift','Import');
            return redirect()->to('/Import');
        }  
    }
    
}
