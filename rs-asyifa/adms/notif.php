<?php
$token = '$2y$10$9Bx/hHqgqLkPaNKTEs.QYe6Xk9kwaTjmnz.0qh1jkImfrArjAClgS';
//ambil data guru
$query_notif = "SELECT nama_ptk, no_hp FROM t_ptk WHERE nomor_absensi = '$pin'";
$result_notif = $db_li->query($query_notif);
$numrow_notif = $result_notif->num_rows;
$row_notif = $result_notif->fetch_assoc();

$getPesan = 'Assalamualaikum wr.wb

Berikut data kehadiran tanggal *'.formatTanggal($date).'*
No. Absen : *'.$pin.'*
Nama : *'.$row_notif['nama_ptk'].'*
Status Absen : *'.$sts.'*
Jam Absen : *'.$time.'*
    
Terimakasih

*RS AS SYIFA*';

$target = $row_notif['no_hp'];
                            
$curl = curl_init();

curl_setopt_array($curl, array(
CURLOPT_URL => 'https://notificationwa.com/api/post',
CURLOPT_RETURNTRANSFER => true,
CURLOPT_ENCODING => '',
CURLOPT_MAXREDIRS => 10,
CURLOPT_TIMEOUT => 0,
CURLOPT_FOLLOWLOCATION => true,
CURLOPT_HTTP_VERSION => CURL_HTTP_VERSION_1_1,
CURLOPT_CUSTOMREQUEST => 'POST',
CURLOPT_POSTFIELDS => array(
    'isi_pesan'     => $getPesan,
    'nomor_recieved'   => $target
    ),
CURLOPT_HTTPHEADER => array(
    "Authorization: $token" //change TOKEN to your actual token
    ),
    ));

$response = curl_exec($curl);

curl_close($curl);