<?php
define("db","hrgt2768_absensi");
define("user","hrgt2768_user");
define("pass","@Toton123");
define("host","localhost");
define("port","3306");

$db_li=new mysqli(host,user,pass,db,port);
if (!$db_li) {
  echo "Koneksi 1 Gagal Periksa konfigurasi koneksi: " . $db_li->connect_error();
}
//$db_ol=mysql_connect(host.":".port,user,pass,db);
//if (mysql_errno()) {
//  echo "Koneksi Gagal! Reload halaman beberapa saat lagi!";
//}
?>