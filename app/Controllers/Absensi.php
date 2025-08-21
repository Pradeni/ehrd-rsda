<?php

namespace App\Controllers;
use App\Models\Absensi_model;
use App\Models\Jenisketenagaan_model;
use App\Models\Divisi_model;
use App\Models\Pegawai_model;
use App\Models\Shift_model;
use App\Models\Cuti_model;
use App\Models\Point_model;
use App\Models\Totalpoint_model;


use CodeIgniter\Controller;
use PhpOffice\PhpSpreadsheet\Spreadsheet;  // Untuk Spreadsheet
use PhpOffice\PhpSpreadsheet\Writer\Xlsx;  // Untuk menulis file Excel

class Absensi extends Controller
{ 
    public function index()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Absensi_model;
        $m_jenis = new Jenisketenagaan_model;
        $m_shift = new Shift_model;
        $m_pegawai = new Pegawai_model;
        $jenis = $this->request->getPost('jenis');
        $shift = $this->request->getPost('shift');
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Info Absensi',
            'nav' => 'Absensi'
        );
 
        if(empty($this->request->getPost('jenis'))){
            $tgl = date('Y-m-d');
            $data = array(
                'getAbsensi' => $model->getAbsensi($tgl),
                'getJenis' => $m_jenis->getJenis(),
                'getShift' => $m_shift->getShift(),
                'getTanggal' => $tgl,
                'Jenis' => 0,
                'Shift' => 0
            );
        }else{
            $tgl = $this->request->getPost('tgl');
            
            if($jenis=="All" AND $shift=="All"){
                $data = array(
                    'getAbsensi' => $m_pegawai->getPegawaiall(),
                    'getJenis' => $m_jenis->getJenis(),
                    'getShift' => $m_shift->getShift(),
                    'getTanggal' => $tgl,
                    'Jenis' => $jenis,
                    'Shift' => $shift
                );
            }elseif($jenis=="All"){
                $data = array(
                    'getAbsensi' => $m_pegawai->getPegshift($shift),
                    'getJenis' => $m_jenis->getJenis(),
                    'getShift' => $m_shift->getShift(),
                    'getTanggal' => $tgl,
                    'Jenis' => $jenis,
                    'Shift' => $shift
                );
            }elseif($shift=="All"){
                $data = array(
                    'getAbsensi' => $m_pegawai->getPegawaijenis($jenis),
                    'getJenis' => $m_jenis->getJenis(),
                    'getShift' => $m_shift->getShift(),
                    'getTanggal' => $tgl,
                    'Jenis' => $jenis,
                    'Shift' => $shift
                );
            }else{
                $data = array(
                    'getAbsensi' => $m_pegawai->getPegfilter($jenis,$shift),
                    'getJenis' => $m_jenis->getJenis(),
                    'getShift' => $m_shift->getShift(),
                    'getTanggal' => $tgl,
                    'Jenis' => $jenis,
                    'Shift' => $shift
                );
            }
        }
        

        
        echo view('index/sidebar');
        echo view('func');
        echo view('index/navbar',  $datanav);
        echo view('report/harian', $data);
        echo view('index/footer');
    }
    public function pertanggal()
{
    if (empty(session()->get('logged_in'))) {
        return redirect()->to('Cpanel');
    }

    ini_set('max_execution_time', 1000); // Hindari timeout jika datanya besar

    // Load model
    $model = new Pegawai_model();
    $m_jenis = new Jenisketenagaan_model();
    $cutiModel = new Cuti_model();

    // Data navigasi
    $datanav = [
        'nama' => session()->get('nama'),
        'title' => 'Info Absensi',
        'nav' => 'Absensi/pertanggal'
    ];

    // Ambil data dari form, gunakan default jika kosong
    $tgl1 = $this->request->getPost('tgl1') ?? date('Y-m-d');
    $tgl2 = $this->request->getPost('tgl2') ?? date('Y-m-d');
    $jenis = $this->request->getPost('jenis') ?? '0';

    // Ambil data jenis kepegawaian
    $getJenis = $m_jenis->getJenis();

    // Ambil data pegawai sesuai filter
    if ($jenis === "All") {
        $getPegawai = $model->getPegawaiByTanggal($tgl1, $tgl2);
    } elseif ($jenis !== '0') {
        $getPegawai = $model->getPegawaijenis($jenis);
    } else {
        $getPegawai = []; // Kosong jika tidak ada filter
    }

    // Kirim data ke view
    $data = [
        'getPegawai' => $getPegawai,
        'getJenis' => $getJenis,
        'getTanggal1' => $tgl1,
        'getTanggal2' => $tgl2,
        'Jenis' => $jenis,
        'cutiModel' => $cutiModel // Tambahkan model cuti
    ];

    // Tampilkan tampilan
    echo view('index/sidebar');
    echo view('func');
    echo view('index/navbar', $datanav);
    echo view('report/pertanggal', $data);
    echo view('index/footer');
}


    public function bulanan()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        ini_set('max_execution_time', 1000); // 1000 detik
        $model = new Pegawai_model;
        $m_divisi = new Divisi_model;
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Info Absensi',
            'nav' => 'Absensi/bulanan'
        );

        if(empty($this->request->getVar('divisi'))){
            $bln = date('m');
            $data = array(
                'getPegawai' => $model->getPegawai(),
                'getDivisi' => $m_divisi->getDivisi(),
                'getBulan' => $bln,
                'Divisi' => 0
            );
        }else{
            $bln = $this->request->getPost('bln');
            $divisi = $this->request->getPost('divisi');
            if($divisi=="All"){
                $data = array(
                    'getPegawai' => $model->getPegawai(),
                    'getDivisi' => $m_divisi->getDivisi(),
                    'getBulan' => $bln,
                    'Divisi' => $divisi
                );
            }else{
                $data = array(
                    'getPegawai' => $model->getPegfilterdivisi($divisi),
                    'getDivisi' => $m_divisi->getDivisi(),
                    'getBulan' => $bln,
                    'Divisi' => $divisi
                );
            }
        }
        
        echo view('index/sidebar');
        echo view('func');
        echo view('index/navbar',  $datanav);
        echo view('report/bulanan', $data);
        echo view('index/footer');
    }
    public function cetakharian()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Absensi_model;
        $m_jenis = new Jenisketenagaan_model;
        $m_shift = new Shift_model;
        $m_pegawai = new Pegawai_model;
        $jenis = $this->request->getPost('jenis');
        $shift = $this->request->getPost('shift');
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Info Absensi',
            'nav' => 'Absensi'
        );

        if(empty($this->request->getPost('jenis'))){
            $tgl = date('Y-m-d');
            $data = array(
                'getAbsensi' => $model->getAbsensi($tgl),
                'getJenis' => $m_jenis->getJenis(),
                'getShift' => $m_shift->getShift(),
                'getTanggal' => $tgl,
                'Jenis' => 0,
                'Shift' => 0
            );
        }else{
            $tgl = $this->request->getPost('tgl');
            
            if($jenis=="All" AND $shift=="All"){
                $data = array(
                    'getAbsensi' => $m_pegawai->getPegawaiall(),
                    'getJenis' => $m_jenis->getJenis(),
                    'getShift' => $m_shift->getShift(),
                    'getTanggal' => $tgl,
                    'Jenis' => $jenis,
                    'Shift' => $shift
                );
            }elseif($jenis=="All"){
                $data = array(
                    'getAbsensi' => $m_pegawai->getPegshift($shift),
                    'getJenis' => $m_jenis->getJenis(),
                    'getShift' => $m_shift->getShift(),
                    'getTanggal' => $tgl,
                    'Jenis' => $jenis,
                    'Shift' => $shift
                );
            }elseif($shift=="All"){
                $data = array(
                    'getAbsensi' => $m_pegawai->getPegawaijenis($jenis),
                    'getJenis' => $m_jenis->getJenis(),
                    'getShift' => $m_shift->getShift(),
                    'getTanggal' => $tgl,
                    'Jenis' => $jenis,
                    'Shift' => $shift
                );
            }else{
                $data = array(
                    'getAbsensi' => $m_pegawai->getPegfilter($jenis,$shift),
                    'getJenis' => $m_jenis->getJenis(),
                    'getShift' => $m_shift->getShift(),
                    'getTanggal' => $tgl,
                    'Jenis' => $jenis,
                    'Shift' => $shift
                );
            }
        }

        echo view('func');
        echo view('print/harian', $data);

    }
    public function cetakpertanggal()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Pegawai_model;
        $m_jenis = new Jenisketenagaan_model;
        $m_shift = new Shift_model;
       
       
            $tgl1 = $this->request->getVar('tgl1');
            $tgl2 = $this->request->getVar('tgl2');
            $jenis = $this->request->getVar('jen');
            $shift = $this->request->getVar('sh');
            if($jenis==0 AND $shift==0){
                $data = array(
                    'getPegawai' => $model->getPegawai(),
                    'getJenis' => $m_jenis->getJenis(),
                    'getShift' => $m_shift->getShift(),
                    'getTanggal1' => $tgl1,
                    'getTanggal2' => $tgl2,
                    'Jenis' => 0,
                    'Shift' => 0
                );
            }elseif($jenis==0){
                $data = array(
                    'getPegawai' => $model->getPegshift($shift),
                    'getJenis' => $m_jenis->getJenis(),
                    'getShift' => $m_shift->getShift(),
                    'getTanggal1' => $tgl1,
                    'getTanggal2' => $tgl2,
                    'Jenis' => 0,
                    'Shift' => $shift
                );
            }elseif($shift==0){
                $data = array(
                    'getPegawai' => $model->getPegawaijenis($jenis),
                    'getJenis' => $m_jenis->getJenis(),
                    'getShift' => $m_shift->getShift(),
                    'getTanggal1' => $tgl1,
                    'getTanggal2' => $tgl2,
                    'Jenis' => $jenis,
                    'Shift' => 0
                );
            }else{
                $data = array(
                    'getPegawai' => $model->getPegfilter($jenis,$shift),
                    'getJenis' => $m_jenis->getJenis(),
                    'getShift' => $m_shift->getShift(),
                    'getTanggal1' => $tgl1,
                    'getTanggal2' => $tgl2,
                    'Jenis' => $jenis,
                    'Shift' => $shift
                );
            }

        echo view('func');
        echo view('print/pertanggal', $data);

    }
    public function cetakbulanan()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Pegawai_model;
        $m_jenis = new Jenisketenagaan_model;
        $m_shift = new Shift_model;
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Info Absensi',
            'nav' => 'Absensi'
        );

        
            $bln = $this->request->getVar('bln');
            $jenis = $this->request->getVar('jen');
            $shift = $this->request->getVar('sh');
            if($jenis==0 AND $shift==0){
                $data = array(
                    'getPegawai' => $model->getPegawai(),
                    'getJenis' => $m_jenis->getJenis(),
                    'getShift' => $m_shift->getShift(),
                    'getBulan' => $bln
                );
            }elseif($jenis==0){
                $data = array(
                    'getPegawai' => $model->getPegshift($shift),
                    'getJenis' => $m_jenis->getJenis(),
                    'getShift' => $m_shift->getShift(),
                    'getBulan' => $bln
                );
            }elseif($shift==0){
                $data = array(
                    'getPegawai' => $model->getPegawaijenis($jenis),
                    'getJenis' => $m_jenis->getJenis(),
                    'getShift' => $m_shift->getShift(),
                    'getBulan' => $bln
                );
            }else{
                $data = array(
                    'getPegawai' => $model->getPegfilter($jenis,$shift),
                    'getJenis' => $m_jenis->getJenis(),
                    'getShift' => $m_shift->getShift(),
                    'getBulan' => $bln
                );
            }

        echo view('func');
        echo view('print/bulanan', $data);
    }
    public function pegawai()
{
    // Periksa apakah sesi aktif
    if (!session()->has('logged_in')) {
        return redirect()->to('Cpanel');
    }

    // Ambil model dan ID pengguna dari sesi
    $model = new Absensi_model;
    $id = session()->get('id_user');

    // Data navigasi
    $datanav = [
        'nama' => session()->get('nama'),
        'title' => 'Info Absensi',
        'nav' => 'Absensi/pegawai'
    ];

    // Ambil bulan dan tahun dari input POST, atau gunakan tanggal saat ini
    $bln = $this->request->getPost('bln') ?? date('m');
    $thn = $this->request->getPost('thn') ?? date('Y');

    // Data yang dikirim ke view
    $data = [
        'getBulan' => $bln,
        'getTahun' => $thn,
        'getId' => $id
    ];

    // Render view
    echo view('index/sidebar');
    echo view('func');
    echo view('index/navbar', $datanav);
    echo view('report/absenpegawai', $data);
    echo view('index/footer');
}

    public function perpegawai()
{
    if (empty(session()->get('logged_in'))) {
        return redirect()->to('Cpanel');
    }

    $db = \Config\Database::connect();
    $model = new Absensi_model;
    $m_pegawai = new Pegawai_model;

    // Ambil data bulan dan tahun dari form
    $bln = $this->request->getPost('bln');
    $thn = $this->request->getPost('thn');
    $id_ptk = $this->request->getPost('id_ptk');
    
    // Jika bulan dan tahun kosong, gunakan default bulan dan tahun sekarang
    if (empty($bln)) {
        $bln = date('m'); // Bulan sekarang
    }
    if (empty($thn)) {
        $thn = date('Y'); // Tahun sekarang
    }

    // Data untuk navbar
    $datanav = array(
        'nama' => session()->get('nama'),
        'title' => 'Info Absensi Perpegawai',
        'nav' => 'Absensi/perpegawai'
    );

    // Jika ID pegawai kosong, tampilkan data default tanpa filter pegawai
    if (empty($id_ptk)) {
        $data = array(
            'getAbsensi' => [], // Tidak ada data absensi tanpa ID pegawai
            'getPegawai' => $m_pegawai->getPegawaiall(),
            'getNama' => "",
            'getJenisptk' => "",
            'getId' => "",
            'getBulan' => $bln,
            'getTahun' => $thn
        );
    } else {
        // Ambil data pegawai berdasarkan ID
        $query = $db->query("
            SELECT nama_ptk, nama_jenis_ptk 
            FROM t_ptk 
            JOIN r_jenis_ptk ON r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk 
            WHERE id_ptk = '$id_ptk'
        ");
        $row = $query->getRow();

        // Data yang akan diteruskan ke view
        $data = array(
            'getAbsensi' => $model->getAbsensidetail($id_ptk, $bln, $thn), // Panggil model dengan filter bulan dan tahun
            'getPegawai' => $m_pegawai->getPegawaiall(),
            'getNama' => $row->nama_ptk,
            'getJenisptk' => $row->nama_jenis_ptk,
            'getId' => $id_ptk,
            'getBulan' => $bln,
            'getTahun' => $thn
        );
    }

    // Tampilkan view
    echo view('index/sidebar');
    echo view('func');
    echo view('index/navbar', $datanav);
    echo view('report/perpegawai', $data);
    echo view('index/footer');
}

    public function koreksi()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Absensi_model;
        $m_pegawai = new Pegawai_model;
        $m_divisi = new Divisi_model;
        
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Koreksi Data Absensi',
            'nav' => 'Absensi/koreksi'
        );

        if(empty($this->request->getVar('divisi'))){
            $tgl = date('Y-m-d');
            $data = array(
                'getPegawai' => $m_pegawai->getPegawaiall(),
                'getDivisi' => $m_divisi->getDivisi(),
                'getTanggal' => $tgl,
                'Divisi' => 0
            );
        }else{
            $tgl = $this->request->getVar('tgl');
            $divisi = $this->request->getVar('divisi');
            $data = array(
               'getPegawai' => $m_pegawai->getPegfilterdivisi($divisi),
               'getDivisi' => $m_divisi->getDivisi(),
                'getTanggal' => $tgl,
                'Divisi' => $divisi
            );
        }
          
        echo view('index/sidebar');
        echo view('func');
        echo view('index/navbar',  $datanav);
        echo view('master/koreksi', $data);
        echo view('index/footer');
    }
   
    public function add()
    {
        
        $model = new Jenisketenagaan_model;
        $data = array(
            'nama_jenis_ptk' => $this->request->getPost('nama')
        );

        //validasi input
        if(!$this->validate([
            "nama" => 'required|is_unique[r_jenis_ptk.nama_jenis_ptk]'
        ])){
            session()->setFlashdata('error','Ditambahkan, Nama Jenis Kerja tidak boleh sama');
            return redirect()->to('/Jeniskerja');
        }

        $success = $model->saveJenis($data);
        if($success){
                session()->setFlashdata('success','Ditambahkan');
                return redirect()->to('/Jeniskerja');
        }else{
                session()->setFlashdata('error','Ditambahkan');
                return redirect()->to('/Jeniskerja');
        }
        
    }
    
    public function updatemasuk()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Absensi_model;
        $divisi = $this->request->getPost('divisi');
        $tgl = $this->request->getPost('tgl');
        $id_ptk = $this->request->getPost('id');
        $sts = $this->request->getPost('status');

        //cek apakah sudha absen masuk atau pulang
        $db = \Config\Database::connect();
        $builder = $db->table('tweb_pegawai_hadir');
        $builder->where('ID_PEGAWAI', $id_ptk);
        $builder->where('TANGGAL', $tgl);
        $builder->where('STATUS', $sts);
        $all =  $builder->countAllResults();

        if($all>0){
            session()->setFlashdata('error','Diupdate, Terdeteksi sudah absen ditanggal terpilih dan status terpilih');
            return redirect()->to('/Absensi/koreksi/?divisi='.$divisi.'&tgl='.$tgl);
        }
        
        $data = array(
            'NO_INDUK' => $this->request->getPost('nomor_absensi'),
            'ID_PEGAWAI' => $this->request->getPost('id'),
            'TANGGAL' => $this->request->getPost('tgl'),
            'JAM' => $this->request->getPost('jam'),
            'STATUS' => $this->request->getPost('status')
        );
        //insert data
        $success = $model->saveAbsensi($data);

        if($success){
            session()->setFlashdata('success','Diupdate');
            return redirect()->to('/Absensi/koreksi/?divisi='.$divisi.'&tgl='.$tgl);
        }else{
            session()->setFlashdata('error','Diupdate');
            return redirect()->to('/Absensi/koreksi/?divisi='.$divisi.'&tgl='.$tgl);
        }
    }
    public function updatetidakmasuk()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Absensi_model;
        $divisi = $this->request->getPost('divisi');
        $tgl = $this->request->getPost('tgl');
        $id_ptk = $this->request->getPost('id');
        $sts = $this->request->getPost('sts');

         //cek apakah sudha ada data absen tidak masuk di tgl tersebut
         $db = \Config\Database::connect();
         $builder = $db->table('tweb_pegawai_absen');
         $builder->where('ID_PEGAWAI', $id_ptk);
         $builder->where('TANGGAL_ABSEN', $tgl);
         $builder->where('STATUS', $sts);
         $all =  $builder->countAllResults();

         if($all>0){
            session()->setFlashdata('error','Diupdate, Terdeteksi sudah ada data ditanggal terpilih');
            return redirect()->to('/Absensi/koreksi/?divisi='.$divisi.'&tgl='.$tgl);
        }
       
         
        if(($this->request->getPost('status'))=="Alpha"){
            $data = array(
                'NO_INDUK' => $this->request->getPost('nomor_absensi'),
                'ID_PEGAWAI' => $this->request->getPost('id'),
                'TANGGAL_ABSEN' => $this->request->getPost('tgl'),
                'STATUS' => $this->request->getPost('sts'),
                'KETERANGAN' => $this->request->getPost('keterangan'),
                'TANGGAL_AKSES' => date('Y-m-d H:i:s')
            );
            //insert data
            $success = $model->saveAbsensinon($data);
        }else{
            $id = $this->request->getPost('id');
            $tgl = $this->request->getPost('tgl');

            //cek apakah dia ingin merubah ke alpha
            if(($this->request->getPost('sts'))==4){
                $success = $model->hapusAbsensinon($id, $tgl);
            }else{
                $data = array(
                    'STATUS' => $this->request->getPost('sts'),
                    'KETERANGAN' => $this->request->getPost('keterangan'),
                );
                //insert data
                $success = $model->editAbsensinon($data, $id, $tgl);
            }
        }

        if($success){
            session()->setFlashdata('success','Diupdate');
            return redirect()->to('/Absensi/koreksi/?divisi='.$divisi.'&tgl='.$tgl);
        }else{
            session()->setFlashdata('error','Diupdate');
            return redirect()->to('/Absensi/koreksi/?divisi='.$divisi.'&tgl='.$tgl);
        }
    }
    public function hapus()
    {
        $model = new Jenisketenagaan_model;
        $id = $this->request->getPost('id');
        if (isset($id)) {
            //hapus data
            $success = $model->hapusJenis($id);
            if($success){
                session()->setFlashdata('success','Dihapus');
                return redirect()->to('/Jeniskerja');
            }else{
                session()->setFlashdata('error','Dihapus');
                return redirect()->to('/Jeniskerja');
            }
        } else {

            session()->setFlashdata('error','Dihapus, id data tidak di temukan');
            return redirect()->to('/Jeniskerja');
        }
    }
    
    public function exportExcel()
{
    $tgl1 = $this->request->getGet('tgl1');
    $tgl2 = $this->request->getGet('tgl2');
    $jenis = $this->request->getGet('jenis');

    // Load HTML view
    $html = view('report/pertanggal', [
        'getPegawai' => $this->getPegawaiData($jenis), // Sesuaikan dengan data dari model
        'getTanggal1' => $tgl1,
        'getTanggal2' => $tgl2
    ]);

    // Load PHPSpreadsheet
    $spreadsheet = new \PhpOffice\PhpSpreadsheet\Spreadsheet();
    $sheet = $spreadsheet->getActiveSheet();

    // Convert HTML to Excel
    \PhpOffice\PhpSpreadsheet\IOFactory::createWriter($spreadsheet, 'Html')->save('php://output');

    // Set header untuk download
    header('Content-Type: application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
    header('Content-Disposition: attachment; filename="Data_Absensi.xlsx"');
    header('Cache-Control: max-age=0');

    exit;
}


    
    public function chart()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Point_model;
        $m_totalpoint = new Totalpoint_model;
        $bln = date('m');
        $thn = date('Y');
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Chart Absensi',
            'nav1' => 'Home'
        );

        echo view('index/sidebar');
        echo view('func');
        echo view('index/navbar',  $datanav);
        echo view('report/chart');
        echo view('index/footer');
        echo view('home/chart'); 
    }
}
