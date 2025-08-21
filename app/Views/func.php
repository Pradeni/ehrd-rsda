<?php
function level($kode){
    if($kode==1){
        echo "Super Admin";
    }elseif($kode==2){
        echo "Dosen";
    }elseif($kode==3){
        echo "Karyawan";
    }elseif($kode==4){
        echo "Manajer";
    }elseif($kode==5){
        echo "Admin";
    }elseif($kode==6){
        echo "GA";
    }
} 
function jnsshift($kode){
    if($kode==1){
        echo "Umum";
    }elseif($kode==2){
        echo "Khusus";
    }else{
        echo "Belum Disetting";
    }
}
function jnskerja($id_ptk){
    $db = \Config\Database::connect();
    $builder = $db->table('t_ptk');
    $builder->where('id_ptk', $id_ptk);
    $all =  $builder->countAllResults();
    if($all>0){
       //jumlah point
        $query = $db->query("SELECT nama_jenis_ptk FROM t_ptk JOIN r_jenis_ptk ON r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk where id_ptk='$id_ptk'");
        $row = $query->getRow();
        $sts = $row->nama_jenis_ptk;
    }else{
        $sts="";
    }
    
    return $sts;
}
function logo(){
    $db = \Config\Database::connect();
    $query = $db->query("SELECT file FROM t_setting_aplikasi");
    $row = $query->getRow();
    $sts = $row->file;
    
    return $sts;
}
function jnskontrak($kode){
    if($kode==1){
        echo "Tetap";
    }elseif($kode==2){
        echo "Kontrak";
    }
}
function sts_approve($kode){
    if($kode==1){
        echo "Proses Approve";
    }else{
        echo "Approve";
    }
}
function sts_cuti($kode){
    if($kode==1){
        echo "Proses Approve";
    }elseif($kode==2){
        echo "Approve";
    }else{
        echo "Reject";
    }
}
function sts_barang($kode){
    if($kode==1){
        echo "Ready";
    }elseif($kode==2){
        echo "Dipinjam";
    }elseif($kode==3){
        echo "Dikembalikan";
    }elseif($kode==4){
        echo "Dihapus";
    }
}
function stsptk($kode){
    if($kode==1){
        echo "Aktif";
    }elseif($kode==2){
        echo "Resign";
    }elseif($kode==3){
        echo "PHK";
    }
}
function stsajuan($kode){
    if($kode==1){
        echo "Menunggu Persetujuan";
    }elseif($kode==2){
        echo "Disetujui";
    }else{
        echo "Ditolak";
    }
}

function sts_hari($kode){
    if($kode==1){
        echo "Masuk";
    }elseif($kode==2){
        echo "Libur";
    }
}

function jk($kode){
    if($kode==1){
        echo "Laki-laki";
    }else{
        echo "Perempuan";
    }
}

function stsabsen($kode){
    if($kode==0){
        echo "Masuk";
    }else{
        echo "Pulang";
    }
}
function stsizin($kode){
    if($kode==2){
        echo "Sakit";
    }else{
        echo "Izin";
    }
}
function ststransaksi($kode){
    if($kode==1){
        echo "Debit";
    }else{
        echo "Kredit";
    }
}



function formatTanggal($date){
    // pisahkan tanda - dan jadikan array
    $pecah = explode('-', $date);
    return $pecah[2].'-'.$pecah[1].'-'.$pecah[0];
}

  function rupiah($angka){
	
	$hasil_rupiah = "Rp " . number_format($angka,2,',','.');
	return $hasil_rupiah;
}

function  hide_mobile ( $mobile )  {
    return  substr ( $mobile ,  0 ,  - 4 )  .  "****" ;
}

function  hide_hp ( $str )  {
    $str_panjang  =  strlen ( $str );
    return  substr ( $str ,  0 ,  3 ). str_repeat ( '*' ,  $str_panjang  -  2 ). substr ( $str ,  $str_panjang  -  1 ,  1 );    
}

function kode_acak($panjang) {
    $tipe = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    $kode_acak = '';
    for ($i = 0; $i<=$panjang; $i++) { 
        $random = rand(0, strlen($tipe) - 1); 
        $kode_acak .= $tipe[$random];
    }
    return $kode_acak;
}

//fungsi untuk mengkonversi csv ke array asosiatif
function csvToArray($file, $delimiter) { 
    if (($handle = fopen($file, 'r')) !== FALSE) { 
      $i = 0; 
      while (($lineArray = fgetcsv($handle, 4000, $delimiter, '"')) !== FALSE) { 
        for ($j = 0; $j < count($lineArray); $j++) { 
          $arr[$i][$j] = $lineArray[$j]; 
        } 
        $i++; 
      } 
      fclose($handle); 
    } 
    return $arr; 
  } 

  function bulan($bulan)
  {
  Switch ($bulan){
      case 1 : $bulan="Januari";
          Break;
      case 2 : $bulan="Februari";
          Break;
      case 3 : $bulan="Maret";
          Break;
      case 4 : $bulan="April";
          Break;
      case 5 : $bulan="Mei";
          Break;
      case 6 : $bulan="Juni";
          Break;
      case 7 : $bulan="Juli";
          Break;
      case 8 : $bulan="Agustus";
          Break;
      case 9 : $bulan="September";
          Break;
      case 10 : $bulan="Oktober";
          Break;
      case 11 : $bulan="November";
          Break;
      case 12 : $bulan="Desember";
          Break;
      }
  return $bulan;
  }

  function hari_ini(){
	$hari = date ("D");
 
	switch($hari){
		case 'Sun':
			$hari_ini = "Minggu";
		break;
 
		case 'Mon':			
			$hari_ini = "Senin";
		break;
 
		case 'Tue':
			$hari_ini = "Selasa";
		break;
 
		case 'Wed':
			$hari_ini = "Rabu";
		break;
 
		case 'Thu':
			$hari_ini = "Kamis";
		break;
 
		case 'Fri':
			$hari_ini = "Jumat";
		break;
 
		case 'Sat':
			$hari_ini = "Sabtu";
		break;
		
		default:
			$hari_ini = "Tidak di ketahui";		
		break;
	}
 
	return $hari_ini;
 
}
function hari($kode){
    if($kode=="Sunday"){
        echo "Mingg";
    }elseif($kode=="Monday"){
        echo "Senin";
    }elseif($kode=="Tuesday"){
        echo "Selasa";
    }elseif($kode=="Wednesday"){
        echo "Rabu";
    }elseif($kode=="Thursday"){
        echo "Kamis";
    }elseif($kode=="Friday"){
        echo "Jumat";
    }elseif($kode=="Saturday"){
        echo "Sabtu";
    }

}
function hariindo($namahari){

    if($namahari=="Sunday"){
        $hari= "Minggu";
    }elseif($namahari=="Monday"){
        $hari= "Senin";
    }elseif($namahari=="Tuesday"){
        $hari= "Selasa";
    }elseif($namahari=="Wednesday"){
        $hari= "Rabu";
    }elseif($namahari=="Thursday"){
        $hari= "Kamis";
    }elseif($namahari=="Friday"){
        $hari= "Jumat";
    }elseif($namahari=="Saturday"){
        $hari= "Sabtu";
    }
    return $hari;
}

function sts_absen($id_ptk,$tgl) {
    //cek hari libur
    $namahari = date('l', strtotime($tgl));
    $tglpil = strtotime($tgl);
    $tglnow = strtotime(date('Y-m-d'));
    if($namahari=="Sunday"){
        $hari= "Minggu";
    }elseif($namahari=="Monday"){
        $hari= "Senin";
    }elseif($namahari=="Tuesday"){
        $hari= "Selasa";
    }elseif($namahari=="Wednesday"){
        $hari= "Rabu";
    }elseif($namahari=="Thursday"){
        $hari= "Kamis";
    }elseif($namahari=="Friday"){
        $hari= "Jumat";
    }elseif($namahari=="Saturday"){
        $hari= "Sabtu";
    }

    if($tglpil>$tglnow){
        $sts="-";
    }else{
 
        //cek apakah ada jadwal libur hari besar
        $db = \Config\Database::connect();
        $builder_lbrbesar = $db->table('libur_besar');
        $builder_lbrbesar->where('tgl_libur', $tgl);
        $liburbesar =  $builder_lbrbesar->countAllResults();
        if($liburbesar>0){
            $sts="Libur HB";
        }else{
            //cek apakah ada cuti
            $builder_cuti = $db->table('cuti');
            $builder_cuti->where('id_ptk', $id_ptk);
            $builder_cuti->where('sts_approve', 2);
            $builder_cuti->where('sts_approve_manajer', 2);
            $builder_cuti->where('tgl_cuti <=', $tgl);
            $builder_cuti->where('tgl_akhircuti >=', $tgl);
            $stscuti =  $builder_cuti->countAllResults();
            if($stscuti>0){
                $sts="Cuti";
            }else{
                //cek data di tweb_pegawai_absen
                $builder_abs = $db->table('tweb_pegawai_absen');
                $builder_abs->where('ID_PEGAWAI', $id_ptk);
                $builder_abs->where('TANGGAL_ABSEN', $tgl);
                $all_abs =  $builder_abs->countAllResults();
                if($all_abs>0){
                    //cari nama relawan
                    $query = $db->query("SELECT STATUS FROM tweb_pegawai_absen where ID_PEGAWAI='$id_ptk' and TANGGAL_ABSEN='$tgl'");
                    $row = $query->getRow();
                    $status = $row->STATUS;
                    if($status==2){
                        $sts="Sakit";
                    }elseif($status==3){
                        $sts="Izin";
                    }else{
                        $sts="Alpha";
                    } 
                }else{
                    //cek apakah ada jadwal pertanggal
                    $builder_tgl = $db->table('jadwal_absen');
                    $builder_tgl->where('id_ptk', $id_ptk);
                    $builder_tgl->where('tgl_jadwal', $tgl);
                    $all_tgl =  $builder_tgl->countAllResults();
                    if($all_tgl>0){
                        //cek libur tidak ditanggal ini
                        $builder_tgl->join('r_shift', 'r_shift.id_shift = jadwal_absen.id_shift');
                        $builder_tgl->where('id_ptk', $id_ptk);
                        $builder_tgl->where('tgl_jadwal', $tgl);
                        $all_tgllbr =  $builder_tgl->countAllResults();
                        if($all_tgllbr==0){
                            $sts="Libur";
                        }else{
                            //cek apakah ada absen masuk
                            $builder = $db->table('tweb_pegawai_hadir');
                            $builder->select('JAM');
                            $builder->where('ID_PEGAWAI', $id_ptk);
                            $builder->where('TANGGAL', $tgl);
                            $builder->where('STATUS', 0);
                            $allhadir =  $builder->countAllResults();
                            if($allhadir>0){
                                $builder->select('JAM');
                                $builder->where('ID_PEGAWAI', $id_ptk);
                                $builder->where('TANGGAL', $tgl);
                                $builder->where('STATUS', 0);
                                $queryabs =  $builder->get();
                                $dataabs = $queryabs->getRow();
                                $jam = $dataabs->JAM;

                                 //ambil jam masuk jadwal shift
                                $query_jm = $db->query("SELECT jam_masuk FROM jadwal_absen 
                                Join r_shift ON r_shift.id_shift = jadwal_absen.id_shift
                                where id_ptk='$id_ptk' and tgl_jadwal='$tgl'");
                                $row_jm = $query_jm->getRow();
                                $jam_masuk = $row_jm->jam_masuk;
                                if($jam>$jam_masuk){
                                    $sts="Terlambat";
                                }else{
                                    $sts="Masuk";
                                }

                            }else{
                                $sts="Alpha";
                            }
                        }
                    }else{
                        //non shift
                        $queryhari = $db->query("SELECT sts_hari,jammasuk FROM r_hari where nm_hari='$hari'");
                        $rowhari = $queryhari->getRow();
                        $stshari = $rowhari->sts_hari;
                        if($stshari==2){
                            $sts="Libur";
                        }else{
                            //cek apakah ada absen masuk
                            $builder = $db->table('tweb_pegawai_hadir');
                            $builder->select('JAM');
                            $builder->where('ID_PEGAWAI', $id_ptk);
                            $builder->where('TANGGAL', $tgl);
                            $builder->where('STATUS', 0);
                            $allhadir =  $builder->countAllResults();
                            if($allhadir>0){
                                $builder->select('JAM');
                                $builder->where('ID_PEGAWAI', $id_ptk);
                                $builder->where('TANGGAL', $tgl);
                                $builder->where('STATUS', 0);
                                $queryabs =  $builder->get();
                                $dataabs = $queryabs->getRow();
                                $jam = $dataabs->JAM;
                                $jam_masuk = $rowhari->jammasuk;
                                if($jam>$jam_masuk){
                                    $sts="Terlambat";
                                }else{
                                    $sts="Masuk";
                                }
                            }else{
                                $sts="Alpha";
                            }
                        }
                    }


                }
            }
        }
    }
    return $sts;
}

function hitungTerlambat($id_ptk, $tgl1, $tgl2) {
    $jml = 0;
    $current_date = strtotime($tgl1);
    $end_date = strtotime($tgl2);

    while ($current_date <= $end_date) {
        $tanggal = date("Y-m-d", $current_date);
        $current_date = strtotime("+1 day", $current_date);
        if (sts_absen($id_ptk, $tanggal) == 'Terlambat') {
            $jml++;
        }
    }

    return $jml;
}


function jammasuk($id_ptk,$tgl) {
    //cek apakah ada absen masuk
    $db = \Config\Database::connect();
	$builder = $db->table('tweb_pegawai_hadir');
    $builder->where('ID_PEGAWAI', $id_ptk);
    $builder->where('STATUS', 0);
    $builder->where('TANGGAL', $tgl);
    $all =  $builder->countAllResults();
    if($all>0){
        //ambil jam masuk
        $query = $db->query("SELECT JAM FROM tweb_pegawai_hadir where ID_PEGAWAI='$id_ptk' and TANGGAL='$tgl' and STATUS=0");
        $row = $query->getRow();
        $sts=$row->JAM;  
    }else{
        $sts="";
    }
    return $sts;
}
function jampulang($id_ptk,$tgl) {
    //cek sts shift
    $stsshift = stsshift($id_ptk,$tgl);
    if($stsshift==2){
        $tglpulang = date('Y-m-d', strtotime('+1 days', strtotime($tgl)));
        //cek apakah ada absen masuk
        $db = \Config\Database::connect();
        $builder = $db->table('tweb_pegawai_hadir');
        $builder->where('ID_PEGAWAI', $id_ptk);
        $builder->where('STATUS', 1);
        $builder->where('TANGGAL', $tglpulang);
        $all =  $builder->countAllResults();
        if($all>0){
            //ambil jam masuk
            $query = $db->query("SELECT JAM FROM tweb_pegawai_hadir where ID_PEGAWAI='$id_ptk' and TANGGAL='$tglpulang' and STATUS=1");
            $row = $query->getRow();
            $sts=$row->JAM;  
        }else{
            $sts="";
        }
    }else{
        //cek apakah ada absen masuk
        $db = \Config\Database::connect();
        $builder = $db->table('tweb_pegawai_hadir');
        $builder->where('ID_PEGAWAI', $id_ptk);
        $builder->where('STATUS', 1);
        $builder->where('TANGGAL', $tgl);
        $all =  $builder->countAllResults();
        if($all>0){
            //ambil jam masuk
            $query = $db->query("SELECT JAM FROM tweb_pegawai_hadir where ID_PEGAWAI='$id_ptk' and TANGGAL='$tgl' and STATUS=1");
            $row = $query->getRow();
            $sts=$row->JAM;  
        }else{
            $sts="";
        }
    }
     
    return $sts;
}
function ketabsen($id_ptk,$tgl) {
    //cek apakah ada absen masuk
    $db = \Config\Database::connect();
	$builder = $db->table('tweb_pegawai_absen');
    $builder->where('ID_PEGAWAI', $id_ptk);
    $builder->where('TANGGAL_ABSEN', $tgl);
    $all =  $builder->countAllResults();
    if($all>0){
        //ambil jam masuk
        $query = $db->query("SELECT KETERANGAN FROM tweb_pegawai_absen where ID_PEGAWAI='$id_ptk' and TANGGAL_ABSEN='$tgl'");
        $row = $query->getRow();
        $sts=$row->KETERANGAN;  
    }else{
        $sts="";
    }
    return $sts;
}
function jummasukbln($id_ptk,$bln) {
    //cek apakah ada absen masuk
    $db = \Config\Database::connect();
	$builder = $db->table('tweb_pegawai_hadir');
    $builder->where('ID_PEGAWAI', $id_ptk);
    $builder->where('STATUS', 0);
    $builder->where('MONTH(TANGGAL)', $bln);
    $all =  $builder->countAllResults();
    if($all>0){
       $sts = $all;
    }else{
        $sts=0;
    }
    return $sts;
}
function jummasukpertanggal($id_ptk,$tgl1,$tgl2) {
    //cek apakah ada absen masuk
    $db = \Config\Database::connect();
	$builder = $db->table('tweb_pegawai_hadir');
    $builder->where('ID_PEGAWAI', $id_ptk);
    $builder->where('STATUS', 0);
    $builder->where('TANGGAL >=', $tgl1);
    $builder->where('TANGGAL <=', $tgl2);
    $all =  $builder->countAllResults();
    if($all>0){
       $sts = $all;
    }else{
        $sts=0;
    }
    return $sts;
}
function jummasukblnadmin($bln) {
    //cek apakah ada absen masuk
    $db = \Config\Database::connect();
	$builder = $db->table('tweb_pegawai_hadir');
    $builder->where('STATUS', 0);
    $builder->where('MONTH(TANGGAL)', $bln);
    $all =  $builder->countAllResults();
    if($all>0){
       $sts = $all;
    }else{
        $sts=0;
    }
    return $sts;
}
function jumsakitbln($id_ptk,$bln) {
    //cek apakah ada absen sakit
    $db = \Config\Database::connect();
	$builder = $db->table('tweb_pegawai_absen');
    $builder->where('ID_PEGAWAI', $id_ptk);
    $builder->where('STATUS', 2);
    $builder->where('MONTH(TANGGAL_ABSEN)', $bln);
    $all =  $builder->countAllResults();
    if($all>0){
       $sts = $all;
    }else{
        $sts=0;
    }
    return $sts;
}
function jumsakitpertanggal($id_ptk,$tgl1,$tgl2) {
    //cek apakah ada absen sakit
    $db = \Config\Database::connect();
	$builder = $db->table('tweb_pegawai_absen');
    $builder->where('ID_PEGAWAI', $id_ptk);
    $builder->where('STATUS', 2);
    $builder->where('TANGGAL_ABSEN >=', $tgl1);
    $builder->where('TANGGAL_ABSEN <=', $tgl2);
    $all =  $builder->countAllResults();
    if($all>0){
       $sts = $all;
    }else{
        $sts=0;
    }
    return $sts;
}
function jumsakitblnadmin($bln) {
    //cek apakah ada absen sakit
    $db = \Config\Database::connect();
	$builder = $db->table('tweb_pegawai_absen');
    $builder->where('STATUS', 2);
    $builder->where('MONTH(TANGGAL_ABSEN)', $bln);
    $all =  $builder->countAllResults();
    if($all>0){
       $sts = $all;
    }else{
        $sts=0;
    }
    return $sts;
}
function jumizinbln($id_ptk,$bln) {
    //cek apakah ada absen izin
    $db = \Config\Database::connect();
	$builder = $db->table('tweb_pegawai_absen');
    $builder->where('ID_PEGAWAI', $id_ptk);
    $builder->where('STATUS', 3);
    $builder->where('MONTH(TANGGAL_ABSEN)', $bln);
    $all =  $builder->countAllResults();
    if($all>0){
       $sts = $all;
    }else{
        $sts=0;
    }
    return $sts;
}
function jumcutibln($id_ptk,$bln) {
    //cek apakah ada absen izin
    $db = \Config\Database::connect();
	$builder = $db->table('cuti');
    $builder->where('id_ptk', $id_ptk);
    $builder->where('sts_approve', 2);
    $builder->where('sts_approve_manajer', 2);
    $builder->where('MONTH(tgl_cuti)', $bln);
    $all =  $builder->countAllResults();
    if($all>0){
       //jumlah cuti
       $query = $db->query("SELECT sum(jml_cuti) as total FROM cuti where id_ptk='$id_ptk' and MONTH(tgl_cuti)='$bln'");
       $row = $query->getRow();
       $sts = $row->total;
    }else{
        $sts=0;
    }
    return $sts;
}
function jumizinpertanggal($id_ptk,$tgl1,$tgl2) {
    //cek apakah ada absen izin
    $db = \Config\Database::connect();
	$builder = $db->table('tweb_pegawai_absen');
    $builder->where('ID_PEGAWAI', $id_ptk);
    $builder->where('STATUS', 3);
    $builder->where('TANGGAL_ABSEN >=', $tgl1);
    $builder->where('TANGGAL_ABSEN <=', $tgl2);
    $all =  $builder->countAllResults();
    if($all>0){
       $sts = $all;
    }else{
        $sts=0;
    }
    return $sts;
}

function jumizinblnadmin($bln) {
    //cek apakah ada absen izin
    $db = \Config\Database::connect();
	$builder = $db->table('tweb_pegawai_absen');
    $builder->where('STATUS', 3);
    $builder->where('MONTH(TANGGAL_ABSEN)', $bln);
    $all =  $builder->countAllResults();
    if($all>0){
       $sts = $all;
    }else{
        $sts=0;
    }
    return $sts;
}
function jumalphatgl($id_ptk) {
    $jumHari=date('d');
    $sum = 0;

    for($i=1;$i<=$jumHari;$i++){
        $tanggal = date('Y').'-'.date('m').'-'.$i;
        $namahari = date('l', strtotime($tanggal));
        if(harilibur($namahari)==2){
            $sum++;
        }
    }
    $harilibur = $sum;
    $harimasuk = $jumHari-$harilibur;

    $db = \Config\Database::connect();
    $tgl = date('Y-m-d');
    $bln = date('m');

    //cek absen masuk
	$builder = $db->table('tweb_pegawai_hadir');
    $builder->where('ID_PEGAWAI', $id_ptk);
    $builder->where('STATUS', 0);
    $builder->where('TANGGAL <=', $tgl);
    $builder->where('MONTH(TANGGAL)', $bln);
    $all =  $builder->countAllResults();
    if($all>0){
       $masuk = $all;
    }else{
        $masuk=0;
    }

    //cek sakit /izin
	$builder1 = $db->table('tweb_pegawai_absen');
    $builder1->where('ID_PEGAWAI', $id_ptk);
    $builder1->where('TANGGAL_ABSEN <=', $tgl);
    $builder1->where('MONTH(TANGGAL_ABSEN)', $bln);
    $all1 =  $builder1->countAllResults();
    if($all1>0){
       $ijinsakit = $all1;
    }else{
        $ijinsakit=0;
    }

    $sts     = $harimasuk-$masuk-$ijinsakit;
    return $sts;
} 
function jumalphabln($id_ptk,$bln) {
    $thn = date('Y');
    $bulan = date('m');
    $sum = 0;
    $db = \Config\Database::connect();

    if($bln>$bulan){
        $alpha=0;
    }else{
        //cek apakah ada absen dibulan itu
        $db = \Config\Database::connect();
        $builder = $db->table('tweb_pegawai_hadir');
        $builder->where('MONTH(TANGGAL)', $bln);
        $builder->where('YEAR(TANGGAL)', $thn);
        $jml =  $builder->countAllResults();
        if($jml>0){
            if($bulan==$bln){
                $jumHari = date('d');
            }else{
                $jumHari = jumlah_hari($bulan,$thn);
            }
        
            if($bln>$bulan){
                $alpha = 0;
            }else{
                for($i=1;$i<=$jumHari;$i++){
                    $tanggal = date('Y').'-'.$bln.'-'.$i;
                    //cek apakah hari ini dia alpha
                    $sts = sts_absen($id_ptk,$tanggal);
        
                    if($sts=='Alpha'){
                        $sum++;
                    }
                }
                $alpha = $sum;
            }
        }else{
            $alpha=0;
        }

    }

    return $alpha;
}
function jumalphapertanggal($id_ptk,$tgl1,$tgl2) {
    $jml = 0;
            
    $current_date = strtotime($tgl1); // Ubah ke timestamp
    $end_date = strtotime($tgl2);       // Ubah ke timestamp
    
    while ($current_date <= $end_date) {
        $tgl = date("Y-m-d", $current_date);
        $current_date = strtotime("+1 day", $current_date); // Tambahkan 1 hari
        //cek apakah ada absen masuk
        $db = \Config\Database::connect();
        $builder = $db->table('tweb_pegawai_hadir');
        $builder->where('ID_PEGAWAI', $id_ptk);
        $builder->where('TANGGAL', $tgl);
        $builder->where('STATUS', 0);
        $allhadir =  $builder->countAllResults();
        if($allhadir==0){
            $sts_absen = sts_absen($id_ptk,$tgl);
            if($sts_absen=="Alpha"){
                $jml++;
            }
        }
    }
    $jumlah = $jml;
   
    return $jumlah;
}
function jumalphablnadmin($bln) {
    $db = \Config\Database::connect();
    $bulan = date('m');
    if($bln>$bulan){
        $sts = 0;
    }else{
        $builder = $db->table('tweb_pegawai_hadir');
        $builder->where('MONTH(TANGGAL)', $bln);
        $builder->where('YEAR(TANGGAL)', date('Y'));
        $jml =  $builder->countAllResults();
        if($jml>0){
            //ambil data karyawan
            $query = $db->query("SELECT id_ptk FROM t_ptk where status_ptk=1");
            foreach ($query->getResult() as $row) {
            $id_ptk = $row->id_ptk;
            $jml_alpha[] = jumalphabln($id_ptk,$bln);
            }

            if(count($jml_alpha) != 0) {
            $sts = array_sum($jml_alpha);
            }else{
            $sts = 0;
            }
        }else{
            $sts=0;
        }
        
    }
   
   
    return $sts;
}
function jumterlambattgl($tgl) {
    $sumterlambat = 0;
    $db = \Config\Database::connect();
    //ambil data karyawan
    $query = $db->query("SELECT id_ptk FROM t_ptk where status_ptk=1");
    foreach ($query->getResult() as $row) {
        $id_ptk = $row->id_ptk;
        $sts = sts_absen($id_ptk,$tgl);
        if($sts=='Terlambat'){
            $sumterlambat++;
        }
    }
     $terlambat = $sumterlambat;

     return $terlambat;
}
function jumterlambatbln($id_ptk, $bln, $thn = null) {
    $thn = $thn ?? date('Y'); // Gunakan tahun sekarang jika tidak diberikan
    $start_date = "$thn-$bln-01";
    $end_date = date("Y-m-t", strtotime($start_date)); // Akhir bulan

    $db = \Config\Database::connect();

    // Ambil semua data absensi untuk bulan ini
    $query = $db->query("
        SELECT TANGGAL, STATUS 
        FROM tweb_pegawai_hadir 
        WHERE ID_PEGAWAI = ? 
          AND TANGGAL BETWEEN ? AND ? 
          AND STATUS = 0
    ", [$id_ptk, $start_date, $end_date]);

    $results = $query->getResultArray();
    $sum = 0;

    foreach ($results as $row) {
        $tanggal = $row['TANGGAL'];
        $sts = sts_absen($id_ptk, $tanggal);
        if ($sts == 'Terlambat') {
            $sum++;
        }
    }

    return $sum;
}


function jumterlambatpertanggal($id_ptk,$tgl1,$tgl2) {
    $jml = 0;
            
    $current_date = strtotime($tgl1); // Ubah ke timestamp
    $end_date = strtotime($tgl2);       // Ubah ke timestamp
    
    while ($current_date <= $end_date) {
        $tgl = date("Y-m-d", $current_date);
        $current_date = strtotime("+1 day", $current_date); // Tambahkan 1 hari
        //cek apakah ada absen masuk
        $db = \Config\Database::connect();
        $builder = $db->table('tweb_pegawai_hadir');
        $builder->where('ID_PEGAWAI', $id_ptk);
        $builder->where('TANGGAL', $tgl);
        $builder->where('STATUS', 0);
        $allhadir =  $builder->countAllResults();
        if($allhadir>0){
            $sts_absen = sts_absen($id_ptk,$tgl);
            if($sts_absen=="Terlambat"){
                $jml++;
            }
        }
    }

    $jumlah = $jml;
   
    return $jumlah;
}
function jumterlambatblnadmin($bln) {
    $db = \Config\Database::connect();
    $thn = date('Y');
    $sum = 0;
   //ambil data absen
   $query = $db->query("SELECT ID_PEGAWAI,TANGGAL FROM tweb_pegawai_hadir 
   where STATUS=0 and YEAR(TANGGAL) = '$thn' and MONTH(TANGGAL)='$bln'");
   foreach ($query->getResult() as $row) {
    $id_ptk = $row->ID_PEGAWAI;
    $tgl = $row->TANGGAL;
    $sts = sts_absen($id_ptk,$tgl);
    if($sts=='Terlambat'){
        $sum++;
    }
   }

   $terlambat = $sum;
   
    return $terlambat;
}
function jmlpoint($id_ptk,$bln) {
    $db = \Config\Database::connect();
    $builder = $db->table('t_point');
    $builder->where('id_ptk', $id_ptk);
    $builder->where('MONTH(tgl_point)', $bln);
    $all =  $builder->countAllResults();
    if($all>0){
       //jumlah point
        $query = $db->query("SELECT sum(nilai) as point FROM t_point where id_ptk='$id_ptk' and MONTH(tgl_point)='$bln'");
        $row = $query->getRow();
        $sts = $row->point;
    }else{
        $sts=0;
    }
    
    return $sts;
}
function jmlpointtgl($id_ptk,$tgl) {
    $db = \Config\Database::connect();
    $builder = $db->table('t_point');
    $builder->where('id_ptk', $id_ptk);
    $builder->where('tgl_point', $tgl);
    $all =  $builder->countAllResults();
    if($all>0){
       //jumlah point
        $query = $db->query("SELECT nilai FROM t_point where id_ptk='$id_ptk' and tgl_point='$tgl'");
        $row = $query->getRow();
        $sts = $row->nilai;
    }else{
        $sts=0;
    }
    
    return $sts;
}

function harilibur($kode) {
    if($kode=="Sunday"){
        $hari= "Minggu";
    }elseif($kode=="Monday"){
        $hari= "Senin";
    }elseif($kode=="Tuesday"){
        $hari= "Selasa";
    }elseif($kode=="Wednesday"){
        $hari= "Rabu";
    }elseif($kode=="Thursday"){
        $hari= "Kamis";
    }elseif($kode=="Friday"){
        $hari= "Jumat";
    }elseif($kode=="Saturday"){
        $hari= "Sabtu";
    }
    $db = \Config\Database::connect();
    $query = $db->query("SELECT sts_hari FROM r_hari where nm_hari='$hari'");
    $row = $query->getRow();
    $sts = $row->sts_hari;
   
    return $sts;
}
function hariliburindividu($kode, $id_ptk) {
    if($kode=="Sunday"){
        $hari= "Minggu";
    }elseif($kode=="Monday"){
        $hari= "Senin";
    }elseif($kode=="Tuesday"){
        $hari= "Selasa";
    }elseif($kode=="Wednesday"){
        $hari= "Rabu";
    }elseif($kode=="Thursday"){
        $hari= "Kamis";
    }elseif($kode=="Friday"){
        $hari= "Jumat";
    }elseif($kode=="Saturday"){
        $hari= "Sabtu";
    }
    $db = \Config\Database::connect();
    $builder = $db->table('libur');
    $builder->where('id_ptk', $id_ptk);
    $builder->where($hari, 1);
    $all =  $builder->countAllResults();
    if($all>0){
        $sts=1;
    }else{
        $sts=0;
    }
   
    return $sts;
}

function gaji($id_ptk,$bln,$thn) {
    $db = \Config\Database::connect();
    $builder = $db->table('gaji');
    $builder->where('id_ptk', $id_ptk);
    $builder->where('bln', $bln);
    $builder->where('thn', $thn);
    $all =  $builder->countAllResults();
    if($all>0){
       //jumlah point
        $query = $db->query("SELECT sum(nominal) as nominal FROM gaji where id_ptk='$id_ptk' and bln='$bln' and thn='$thn'");
        $row = $query->getRow();
        $sts = $row->nominal;
    }else{
        $sts=0;
    }
    
    return $sts;
}
function gajidetail($id_ptk,$bln,$thn,$kat) {
    $db = \Config\Database::connect();
    $builder = $db->table('gaji');
    $builder->where('id_ptk', $id_ptk);
    $builder->where('bln', $bln);
    $builder->where('thn', $thn);
    $builder->where('id_kat_gaji', $kat);
    $all =  $builder->countAllResults();
    if($all>0){
       //jumlah point
        $query = $db->query("SELECT nominal FROM gaji where id_ptk='$id_ptk' and bln='$bln' and thn='$thn' and id_kat_gaji='$kat'");
        $row = $query->getRow();
        $sts = $row->nominal;
    }else{
        $sts=0;
    }
    
    return $sts;
} 
function approvegaji($id_ptk,$bln,$thn) {
    $db = \Config\Database::connect();
    $builder = $db->table('gaji_approve');
    $builder->where('id_ptk', $id_ptk);
    $builder->where('bln', $bln);
    $builder->where('thn', $thn);
    $all =  $builder->countAllResults();
    
    return $all;
} 

function penyebut($nilai) {
    $nilai = abs($nilai);
    $huruf = array("", "satu", "dua", "tiga", "empat", "lima", "enam", "tujuh", "delapan", "sembilan", "sepuluh", "sebelas");
    $temp = "";
    if ($nilai < 12) {
        $temp = " ". $huruf[$nilai];
    } else if ($nilai <20) {
        $temp = penyebut($nilai - 10). " belas";
    } else if ($nilai < 100) {
        $temp = penyebut($nilai/10)." puluh". penyebut($nilai % 10);
    } else if ($nilai < 200) {
        $temp = " seratus" . penyebut($nilai - 100);
    } else if ($nilai < 1000) {
        $temp = penyebut($nilai/100) . " ratus" . penyebut($nilai % 100);
    } else if ($nilai < 2000) {
        $temp = " seribu" . penyebut($nilai - 1000);
    } else if ($nilai < 1000000) {
        $temp = penyebut($nilai/1000) . " ribu" . penyebut($nilai % 1000);
    } else if ($nilai < 1000000000) {
        $temp = penyebut($nilai/1000000) . " juta" . penyebut($nilai % 1000000);
    } else if ($nilai < 1000000000000) {
        $temp = penyebut($nilai/1000000000) . " milyar" . penyebut(fmod($nilai,1000000000));
    } else if ($nilai < 1000000000000000) {
        $temp = penyebut($nilai/1000000000000) . " trilyun" . penyebut(fmod($nilai,1000000000000));
    }     
    return $temp;
}

function terbilang($nilai) {
    if($nilai<0) {
        $hasil = "minus ". trim(penyebut($nilai));
    } else {
        $hasil = trim(penyebut($nilai));
    }     		
    return $hasil;
}

function jmlbarang($id_barang) {
    $db = \Config\Database::connect();
    $builder = $db->table('t_barang');
    $builder->where('id_barang', $id_barang);
    $all =  $builder->countAllResults();
    if($all>0){
       //jumlah point
        $query = $db->query("SELECT jumlah FROM t_barang where id_barang='$id_barang'");
        $row = $query->getRow();
        $sts = $row->jumlah;
    }else{
        $sts=0;
    }
    
    return $sts;
} 
function jmlasset($id_barang) {
    $db = \Config\Database::connect();
    $builder = $db->table('t_barang');
    $builder->where('id_barang', $id_barang);
    $builder->where('sts_barang', 1);
    $all =  $builder->countAllResults();
    if($all>0){
       //jumlah asset
        $query = $db->query("SELECT jumlah FROM t_barang where id_barang='$id_barang'");
        $row = $query->getRow();
        $jml = $row->jumlah;

        $builder_pinjam = $db->table('t_transaksi');
        $builder_pinjam->where('id_barang', $id_barang);
        $builder_pinjam->where('sts_transaksi', 2);
        $builder_pinjam->where('approve_pinjam', 2);
        $all_pinjam =  $builder_pinjam->countAllResults();

        //jumlah pinjam
        $query_pinjam = $db->query("SELECT sum(jml_pinjam) as jml_pinjam FROM t_transaksi where id_barang='$id_barang' and sts_transaksi=2 and approve_pinjam=2 and id_pengembalian=1");
        $row_pinjam = $query_pinjam->getRow();

        if($all_pinjam>0){
            $jml_pinjam = $row_pinjam->jml_pinjam;
        }else{
            $jml_pinjam = 0 ;
        }
        $total = $jml-$jml_pinjam;
    }else{
        $total=0;
    }
    
    return $total;
}
function jmlapprovepinjam() {
    $db = \Config\Database::connect();
    $builder = $db->table('t_transaksi');
    $builder->where('sts_transaksi', 2);
    $builder->where('approve_pinjam', 1);
    $all =  $builder->countAllResults();
   
    return $all;
} 
function jmlapprovepermintaan() {
    $db = \Config\Database::connect();
    $builder = $db->table('permintaan_asset');
    $builder->where('sts_permintaan', 1);
    $all =  $builder->countAllResults();
   
    return $all;
} 
function foto($id_ptk) {
    $db = \Config\Database::connect();
    $builder = $db->table('t_ptk');
    $builder->where('id_ptk', $id_ptk);
    $all =  $builder->countAllResults();
    if($all>0){
       //jumlah point
        $query = $db->query("SELECT photo FROM t_ptk where id_ptk='$id_ptk'");
        $row = $query->getRow();
        $sts = $row->photo;
    }else{
        $sts=0;
    }
    
    return $sts;
} 
function fotoadmin($id_ptk) {
    $db = \Config\Database::connect();
    $builder = $db->table('t_user');
    $builder->where('id_user', $id_ptk);
    $all =  $builder->countAllResults();
    if($all>0){
       //jumlah point
        $query = $db->query("SELECT foto FROM t_user where id_user='$id_ptk'");
        $row = $query->getRow();
        $sts = $row->foto;
    }else{
        $sts=0;
    }
    
    return $sts;
}
function jmlbarangpinjam($id_transaksi) {
    $db = \Config\Database::connect();
    $builder = $db->table('t_transaksi');
    $builder->where('id_transaksi', $id_transaksi);
    $all =  $builder->countAllResults();
    if($all>0){
       //jumlah point
        $query = $db->query("SELECT jml_pinjam FROM t_transaksi where id_transaksi='$id_transaksi'");
        $row = $query->getRow();
        $sts = $row->jml_pinjam;
    }else{
        $sts=0;
    }
    
    return $sts;
}
function nmpegawai($id_ptk){
    $db = \Config\Database::connect();
    $builder = $db->table('t_ptk');
    $builder->where('id_ptk', $id_ptk);
    $all =  $builder->countAllResults();
    if($all>0){
       //nama pegawai
        $query = $db->query("SELECT nama_ptk FROM t_ptk where id_ptk='$id_ptk'");
        $row = $query->getRow();
        $sts = $row->nama_ptk;
    }else{
        $sts="";
    }
    
    return $sts;
}
function approvecutibln($bln, $thn){
    $db = \Config\Database::connect();
    $builder = $db->table('cuti');
    $builder->where('MONTH(tgl_entri)', $bln);
    $builder->where('YEAR(tgl_entri)', $thn);
    $builder->where('sts_approve', 2);
    $all =  $builder->countAllResults();
    
    return $all;
}
function waitingcutibln($bln, $thn){
    $db = \Config\Database::connect();
    $builder = $db->table('cuti');
    $builder->where('MONTH(tgl_entri)', $bln);
    $builder->where('YEAR(tgl_entri)', $thn);
    $builder->where('sts_approve', 1);
    $all =  $builder->countAllResults();
   
    return $all;
}
function rejectcutibln($bln, $thn){
    $db = \Config\Database::connect();
    $builder = $db->table('cuti');
    $builder->where('MONTH(tgl_entri)', $bln);
    $builder->where('YEAR(tgl_entri)', $thn);
    $builder->where('sts_approve', 3);
    $all =  $builder->countAllResults();
   
    return $all;
}
function idmanajer($id_ptk){
    $db = \Config\Database::connect();
    $builder = $db->table('manajer');
    $builder->where('id_ptk', $id_ptk);
    $all =  $builder->countAllResults();
    if($all>0){
       //nama pegawai
        $query = $db->query("SELECT id_manajer FROM manajer where id_ptk='$id_ptk'");
        $row = $query->getRow();
        $sts = $row->id_manajer;
    }else{
        $sts="";
    }
    
    return $sts;
}
function idptktoshift($id_ptk){
    $db = \Config\Database::connect();
    $builder = $db->table('t_anggota_shift');
    $builder->where('id_ptk', $id_ptk);
    $all =  $builder->countAllResults();
    if($all>0){
       //jumlah point
        $query = $db->query("SELECT nm_shift FROM t_anggota_shift JOIN r_shift ON r_shift.id_shift = t_anggota_shift.id_shift where id_ptk='$id_ptk'");
        $row = $query->getRow();
        $sts = $row->nm_shift;
    }else{
        $sts="";
    }
    
    return $sts;
}

function distance($lat1, $lon1, $lat2, $lon2, $unit) {
 
    $theta = $lon1 - $lon2;
    $dist = sin(deg2rad($lat1)) * sin(deg2rad($lat2)) +  cos(deg2rad($lat1)) * cos(deg2rad($lat2)) * cos(deg2rad($theta));
    $dist = acos($dist);
    $dist = rad2deg($dist);
    $miles = $dist * 60 * 1.1515;
    $unit = strtoupper($unit);
   
    if ($unit == "K") {
        return ($miles * 1.609344);
    } else if ($unit == "N") {
        return ($miles * 0.8684);
    } else {
        return $miles;
    }
  }

  function distance1($lat1, $lon1, $lat2, $lon2) { 
    $pi80 = M_PI / 180; 
    $lat1 *= $pi80; 
    $lon1 *= $pi80; 
    $lat2 *= $pi80; 
    $lon2 *= $pi80; 
    $r = 6372.797; // radius of Earth in km 6371
    $dlat = $lat2 - $lat1; 
    $dlon = $lon2 - $lon1; 
    $a = sin($dlat / 2) * sin($dlat / 2) + cos($lat1) * cos($lat2) * sin($dlon / 2) * sin($dlon / 2); 
    $c = 2 * atan2(sqrt($a), sqrt(1 - $a)); 
    $km = $r * $c; 
    return $km; 
}

function sisacuti($id_ptk,$thn) {
    $db = \Config\Database::connect();
    //jumlah maksimal cuti general
    $query = $db->query("SELECT jml_cuti FROM t_setting_aplikasi");
    $row = $query->getRow();
    $jml = $row->jml_cuti;

    //total cuti
    $query1 = $db->query("SELECT sum(jml_cuti) as jml_cuti FROM cuti where id_ptk='$id_ptk' and YEAR(tgl_cuti)='$thn' and sts_approve=2 and sts_khusus !=1");
    $row1 = $query1->getRow();
    $jml_total = $row1->jml_cuti;

    if($jml>0){
        $sisa = $jml-$jml_total;
    }else{
        //jumlah maksimal cuti per karyawan
        $query_kary = $db->query("SELECT batas_cuti FROM t_ptk where id_ptk='$id_ptk'");
        $row_kary = $query_kary->getRow();
        $batas = $row_kary->batas_cuti;
        if(is_null($batas)==1){
            $sisa = 100;
        }elseif($batas==0){
            $sisa = 99;
        }else{
            $sisa = $batas-$jml_total;
        }
        
    }

    return $sisa;
} 
function totalcuti($id_ptk) {
    $db = \Config\Database::connect();
    $builder = $db->table('cuti');
    $builder->where('id_ptk', $id_ptk);
    $builder->where('sts_approve', 2);
    $all =  $builder->countAllResults();
    if($all>0){
        //total cuti
        $query1 = $db->query("SELECT sum(jml_cuti) as jml_cuti FROM cuti where id_ptk='$id_ptk' and sts_approve=2");
        $row1 = $query1->getRow();
        $jml_total = $row1->jml_cuti;
    }else{
        $jml_total = 0;
    }
    return $jml_total;
}
function stslemburtgl($id_ptk,$tgl) {
    $db = \Config\Database::connect();
    $builder = $db->table('ajuan_lembur');
    $builder->where('id_ptk', $id_ptk);
    $builder->where('tgl_pengajuan', $tgl);
    $builder->where('sts_ajuan', 2);
    $all =  $builder->countAllResults();
    if($all>0){
        $sts=1;
    }else{
        $sts=0;
    }
    
    return $sts;
}
function stsshift($id_ptk,$tgl) {
    $db = \Config\Database::connect();
    $builder = $db->table('t_anggota_shift');
    $builder->where('id_ptk', $id_ptk);
    $all =  $builder->countAllResults();
    if($all>0){
        //cek apakah shift khusus
        $buildershift = $db->table('t_anggota_shift');
        $buildershift->join('r_shift', 'r_shift.id_shift = t_anggota_shift.id_shift');
        $buildershift->where('id_ptk', $id_ptk);
        $buildershift->where('jenis_shift', 2);
        $allshift =  $buildershift->countAllResults();
        if($allshift>0){
            $sts=2;
        }else{
            $sts=1;
        }

    }else{
        //cek jadwal pertanggal
        $builder_tgl = $db->table('jadwal_absen');
        $builder_tgl->where('id_ptk', $id_ptk);
        $all_tgl =  $builder_tgl->countAllResults();
        if($all_tgl>0){
            //cek apakah shift khusus
            $buildershift = $db->table('jadwal_absen');
            $buildershift->join('r_shift', 'r_shift.id_shift = jadwal_absen.id_shift');
            $buildershift->where('id_ptk', $id_ptk);
            $buildershift->where('tgl_jadwal', $tgl);
            $buildershift->where('jenis_shift', 2);
            $allshift =  $buildershift->countAllResults();
            if($allshift>0){
                $sts=2;
            }else{
                $sts=1;
            }
        }else{ 
            $sts=0;
        }
        
    }
    
    return $sts;
}

function jammasukshift($id_ptk) {
    $db = \Config\Database::connect();
    
    //jam masuk
    $query = $db->query("SELECT jam_masuk FROM t_anggota_shift
    JOIN r_shift ON r_shift.id_shift = t_anggota_shift.id_shift  
    where id_ptk='$id_ptk'");
    $row = $query->getRow();
    $sts = $row->jam_masuk;
  
    return $sts;
}
function jampulangshift($id_ptk) {
    $db = \Config\Database::connect();
    
    //jam masuk
    $query = $db->query("SELECT jam_pulang FROM t_anggota_shift
    JOIN r_shift ON r_shift.id_shift = t_anggota_shift.id_shift  
    where id_ptk='$id_ptk'");
    $row = $query->getRow();
    $sts = $row->jam_pulang;
  
    return $sts;
}
function jammasuknonshift($hari) {
    $db = \Config\Database::connect();
    
    // jam masuk
    $query = $db->query("SELECT jammasuk FROM r_hari
    where nm_hari='$hari'");
    $row = $query->getRow();
    $sts = $row->jammasuk;
  
    return $sts;
}
function jampulangnonshift($hari) {
    $db = \Config\Database::connect();
    
    // jam masuk
    $query = $db->query("SELECT jampulang FROM r_hari
    where nm_hari='$hari'");
    $row = $query->getRow();
    $sts = $row->jampulang;
  
    return $sts;
}

function gajipokok($id_ptk,$bln,$thn) {
    $db = \Config\Database::connect();
    $builder = $db->table('gaji');
    $builder->where('id_ptk', $id_ptk);
    $builder->where('bln', $bln);
    $builder->where('thn', $thn);
    $builder->where('id_kat_gaji', 2);
    $all =  $builder->countAllResults();
    if($all>0){
        //total cuti
        $query1 = $db->query("SELECT nominal FROM gaji where id_ptk='$id_ptk' and id_kat_gaji=2 and bln='$bln' and thn='$thn'");
        $row1 = $query1->getRow();
        $jml_total = $row1->nominal;
    }else{
        $jml_total = 0;
    }
    return $jml_total;
}
function shiftjadwal($id_ptk,$tgl) {
    $db = \Config\Database::connect();
    $builder = $db->table('jadwal_absen');
    $builder->where('id_ptk', $id_ptk);
    $builder->where('tgl_jadwal', $tgl);
    $builder->where('id_shift !=', 0);
    $all =  $builder->countAllResults();
    if($all>0){
    //jumlah point
    $query = $db->query("SELECT nm_shift,jadwal_absen.id_shift as id_shift FROM jadwal_absen LEFT JOIN r_shift ON r_shift.id_shift = jadwal_absen.id_shift where id_ptk='$id_ptk' and tgl_jadwal='$tgl'");
    $row = $query->getRow();
    if(($row->id_shift)==99){
        $sts = 99;
    }else{
        $sts = $row->nm_shift;
    }
    
    }else{
        $sts=0;
    }
    return $sts;
}
function shiftjadwalid($id_ptk,$tgl) {
    $db = \Config\Database::connect();
    $builder = $db->table('jadwal_absen');
    $builder->where('id_ptk', $id_ptk);
    $builder->where('tgl_jadwal', $tgl);
    $builder->where('id_shift !=', 0);
    $all =  $builder->countAllResults();
    if($all>0){
    //jumlah point
    $query = $db->query("SELECT id_shift FROM jadwal_absen where id_ptk='$id_ptk' and tgl_jadwal='$tgl'");
    $row = $query->getRow();
    $sts = $row->id_shift;
    }else{
        $sts=0;
    }
    return $sts;
}
function jumlah_hari($bulan, $tahun) {
    if ($bulan < 1 || $bulan > 12) {
        return 0;
    }
    if (!is_numeric($tahun) || strlen($tahun) != 4) {
        $tahun = date('Y');
    }
    // Penentuan tahun kabisat
    $isKabisat = ($tahun % 400 == 0 || ($tahun % 4 == 0 && $tahun % 100 != 0));
    $jumlah_hari = [31, ($isKabisat ? 29 : 28), 31, 30, 31, 30, 31, 31, 30, 31, 30, 31];
    return $jumlah_hari[$bulan - 1];
}
