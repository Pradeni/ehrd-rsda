<?php
error_reporting(0);
include "func.php";
include('konek.php');
$url = url();
$urlpecahtanya = explode('?',$url);
$totalpecahurl = count(explode('/',$urlpecahtanya[0]));
$pecahurl = explode('/',$urlpecahtanya[0]);
$hasilpecahurl = $url;
for ($x = 0; $x <= $totalpecahurl; $x++) {
$pecahhasilurl = $pecahurl[$x];
$get[$pecahhasilurl] = $pecahhasilurl;
}

$th = 1;
if($get['cdata'] == 'cdata' or $get['fdata'] == 'fdata'){
	$options = $_GET['options'];
	if($options == ''){
		$sn = $_GET['SN'];
		/*$cekserial = cekserialnumber($sn);
		if($cekserial == 'ada'){*/
		header("Content-Type: text/plain");
		header("Content-Lenght: 4");
		header("Connection: close");
		header("Pragma: no-cache");
		header("Cache-Control: no-store");
		$data = "OK";
		echo $data;
		$text = file_get_contents('php://input');
		$data_log_adms = array(
		"url"=>$hasilpecahurl,
		"isi_command"=>$text,
		"return"=>'',
		"cmd"=>'',
		"serial_number"=>$sn,
		"tanggal_akses"=>date('Y-m-d H:i:s')
		);
		$result_log_adms = create("tweb_log_command_adms", $data_log_adms);
		$data_mesin = array(
		"TANGGAL_SINC"=>date('Y-m-d H:i:s')
		);
		$result_mesin = update("tweb_mesin", $data_mesin, array("SERIAL_NUMBER"=>$sn));
		$pieces = explode("\n", $text);
		/*$ID_SEKOLAH = querydatamesin($sn,"ID_SEKOLAH");*/
		foreach($pieces as $element)
		{
		$pecahtext = explode("\t", $element);
		$pin = (str_replace("\n","", $pecahtext[0]));
		$datetime = (str_replace("\n","", $pecahtext[1]));
		$pecahdatetime = explode(" ", $datetime);
		$date = $pecahdatetime[0];
		$time = $pecahdatetime[1];
		$status = (str_replace("\n","", $pecahtext[2]));
		$suhu = (str_replace("\n","", $pecahtext[8]) ? str_replace("\n","", $pecahtext[8]) : 0);
		if(is_numeric($pin) == TRUE){
		$pecahdata = explode("#",cekstatusabsensi($pin));
		$table = $pecahdata[0];

		//cek jam masuk dan pulang
		$hariini = hari_ini();
		$stsshift=stsshift($pecahdata[1]);
		if($stsshift==1){
			$query_jam = "SELECT jam_masuk,jam_pulang FROM t_anggota_shift 
				JOIN r_shift ON r_shift.id_shift = t_anggota_shift.id_shift 
				WHERE t_anggota_shift.id_ptk = '$pecahdata[1]'";
    		$result_jam = $db_li->query($query_jam);
    		$row_jam = $result_jam->fetch_assoc();
    		$jam_pulang = $row_jam['jam_pulang'];
			$jam_masuk = $row_jam['jam_masuk'];
		}elseif($stsshift==2){
			$query_jam = "SELECT jam_masuk,jam_pulang FROM jadwal_absen 
				JOIN r_shift ON r_shift.id_shift = jadwal_absen.id_shift 
				WHERE jadwal_absen.id_ptk = '$pecahdata[1]' and tgl_jadwal='$date'";
    		$result_jam = $db_li->query($query_jam);
    		$row_jam = $result_jam->fetch_assoc();
    		$jam_pulang = $row_jam['jam_pulang'];
			$jam_masuk = $row_jam['jam_masuk'];
		}else{
			$query_jam = "SELECT jammasuk,jampulang FROM r_hari WHERE nm_hari='$hariini'";
			$result_jam = $db_li->query($query_jam);
			$row_jam = $result_jam->fetch_assoc();
			$jam_pulang = $row_jam['jampulang'];
			$jam_masuk = $row_jam['jammasuk'];
		}

		if($table == 'tweb_pegawai_hadir'){
			//cek ada absen masuk hari ini
			$query_abs = "SELECT JAM FROM tweb_pegawai_hadir WHERE NO_INDUK = '$pin' AND TANGGAL = '$date' AND STATUS=0";
			$result_abs = $db_li->query($query_abs);
			$numrow_abs = $result_abs->num_rows;
			$row_jam_abs = $result_abs->fetch_assoc();
			$jam_masuk_abs = $row_jam_abs['JAM'];
			if($numrow_abs>0 AND $time>=$jam_pulang){
				//cek apakah sudah absen pulang
				$query_abs_pul = "SELECT JAM FROM tweb_pegawai_hadir WHERE NO_INDUK = '$pin' AND TANGGAL = '$date' AND STATUS=1";
				$result_abs_pul = $db_li->query($query_abs_pul);
				$numrow_abs_pul = $result_abs_pul->num_rows;
				
				$sts = 'Absen Pulang';
				$datainsert = array(
					"NO_INDUK"=> $pin,
					"TANGGAL"=> $date,
					"ID_PEGAWAI"=> $pecahdata[1],
					"JAM"=> $time,
					"STATUS"=> 1,
					"STS"=> 0,
					"NO_MESIN"=> $sn
				);
				
			}else{
				if($time>$jam_masuk){
					$sts = 'Absen Terlambat';
					include "notif.php";
				}else{
					$sts = 'Absen Masuk';
				}
				
				$datainsert = array(
					"NO_INDUK"=> $pin,
					"TANGGAL"=> $date,
					"ID_PEGAWAI"=> $pecahdata[1],
					"JAM"=> $time,
					"STATUS"=> 0,
					"STS"=> 0,
					"NO_MESIN"=> $sn
				);
			
			}
			
			$result_insert = create($table, $datainsert);

			
		}
		
		
		}
		}
		/*}*/
	}else{
		$sn = $_GET['SN'];
		/*$cekserial = cekserialnumber($sn);
		if($cekserial == 'ada'){*/
		header("Content-Type: text/plain");
		header("Content-Lenght: 190");
		header("Connection: close");
		header("Pragma: no-cache");
		header("Cache-Control: no-store");
		$ErrorDelay = querydatamesin($sn,"ERRORDELAY");
		$Delay = querydatamesin($sn,"DELAY");
		$data = "GET OPTION FROM: $sn\nStamp=None\nOpStamp=None\nErrorDelay=$ErrorDelay\nDelay=$Delay\nTransTimes=00:00;14:05\nTransInterval=1\nTransFlag=1111111111\nRealtime=1\nTimeZone=7\nEncrypt=0";
		echo $data;
		$data_mesin = array(
		"TANGGAL_SINC"=>date('Y-m-d H:i:s')
		);
		$result_mesin = update("tweb_mesin", $data_mesin, array("SERIAL_NUMBER"=>$sn));
		/*}*/
		$data_log_adms = array(
		"url"=>$hasilpecahurl,
		"isi_command"=>'',
		"return"=>'',
		"cmd"=>'',
		"serial_number"=>$sn,
		"tanggal_akses"=>date('Y-m-d H:i:s')
		);
		$result_log_adms = create("tweb_log_command_adms", $data_log_adms);
		$datauserabsensi['isi_command'] = "CLEAR LOG";
				$datauserabsensi['id_user'] = 'auto';
				$datauserabsensi['ip_mesin'] = $sn;
				$datauserabsensi['tanggal_input'] = date('Y-m-d H:i:s');
		$resultlog = create("tweb_command_adms",$datauserabsensi);
	}
}

if($get['getrequest'] == 'getrequest'){
		$sn = $_GET['SN'];
		/*$cekserial = cekserialnumber($sn);
		if($cekserial == 'ada'){*/
		header("Content-Type: text/plain");
		header("Content-Lenght: 2");
		header("Connection: close");
		header("Pragma: no-cache");
		header("Cache-Control: no-store");
		$isi_command = cekdataadms($sn);
		if($isi_command == ''){
		$data .= "OK";
		}else{
		$data .= $isi_command;
		}
		echo $data;
		$data_mesin2 = array(
		"TANGGAL_SINC"=>date('Y-m-d H:i:s')
		);
		$result_mesin = update("tweb_mesin", $data_mesin2, array("SERIAL_NUMBER"=>$sn));
		$data_log_adms = array(
		"url"=>$hasilpecahurl,
		"isi_command"=>'',
		"return"=>'',
		"cmd"=>'',
		"serial_number"=>$sn,
		"tanggal_akses"=>date('Y-m-d H:i:s')
		);
		$result_log_adms = create("tweb_log_command_adms", $data_log_adms);
		/*}*/
/*}*/
}

if($get['devicecmd'] == 'devicecmd'){
		$sn = $_GET['SN'];
		/*$cekserial = cekserialnumber($sn);
		if($cekserial == 'ada'){*/
		header("Content-Type: text/plain");
		header("Content-Lenght: 4");
		header("Connection: close");
		header("Pragma: no-cache");
		header("Cache-Control: no-store");
		$data .= "OK";
		echo $data;
		$data_mesin = array(
		"TANGGAL_SINC"=>date('Y-m-d H:i:s')
		);
		$result_mesin = update("tweb_mesin", $data_mesin, array("SERIAL_NUMBER"=>$sn));
		$text = file_get_contents('php://input');
		$pieces = explode("\n", $text);
		foreach($pieces as $element)
		{
			/*$element;*/
			$pecahtext = explode("&", $element);
			$pecahtextid = explode("=", $pecahtext[0]);
			$pecahtextstatus = explode("=", $pecahtext[1]);
			$pecahtextcmd = explode("=", $pecahtext[2]);
			$id = $pecahtextid[1];
			$status = $pecahtextstatus[1];
			$cmd = $pecahtextcmd[1];
			$data_up = array(
			"status_command"=>$status,
			"tanggal_return"=>date('Y-m-d H:i:s')
			);
			$result_up = update("tweb_command_adms", $data_up, array("id"=>$id));
			if($result_up){
			$data_log_adms = array(
			"url"=>$hasilpecahurl,
			"isi_command"=>$text,
			"return"=>$status,
			"cmd"=>$cmd,
			"serial_number"=>$sn,
			"tanggal_akses"=>date('Y-m-d H:i:s')
			);
			$result_log_adms = create("tweb_log_command_adms", $data_log_adms);
			}
		}
		/*}*/
}
/*$sn = $_GET['SN'];
			$data_log_adms = array(
			"url"=>$hasilpecahurl,
			"isi_command"=>'log',
			"return"=>'',
			"cmd"=>'',
			"serial_number"=>$sn,
			"tanggal_akses"=>date('Y-m-d H:i:s')
			);
			$result_log_adms = create("tweb_log_command_adms", $data_log_adms);*/
?>