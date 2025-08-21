    <!-- [ Pre-loader ] start -->
   <div class="loader-bg">
        <div class="loader-track">
            <div class="loader-fill"></div>
        </div>
    </div>  
    <!-- [ Pre-loader ] End -->
    <!-- [ navigation menu ] start -->
    <nav class="pcoded-navbar menu-light brand-blue">
        <div class="navbar-wrapper">
            <div class="navbar-content scroll-div">
                <div class="">
					<div class="main-menu-header">
                        <?php if((session()->get('level'))==1 || (session()->get('level'))==5 || (session()->get('level'))==6) {?>
						<img class="img-radius" src="<?=base_url()?>/image/<?= fotoadmin(session()->get('id_user')) ?>" alt="User-Profile-Image">
						<?php }else{ ?>
                            <img class="rounded-lg img-crop" src="<?=base_url()?>/image/<?= foto(session()->get('id_user')) ?>" alt="User Profile">
                        <?php } ?>
                        <div class="user-details">
							<div id="more-details"><?=session()->get('nama');?> <i class="fa fa-caret-down"></i></div>
						</div>
					</div> 
					<div class="collapse" id="nav-user-link">
						<ul class="list-unstyled">
                        <?php if((session()->get('level'))!=1) {?>
							<li class="list-group-item"><a href="<?= base_url('Profile'); ?>"><i class="feather icon-user m-r-5"></i>View Profile</a></li>
                        <?php } ?>
							<li class="list-group-item"><a href="<?= base_url('Cpanel/logout'); ?>"><i class="feather icon-log-out m-r-5"></i>Logout</a></li>
						</ul>
					</div>
				</div>
                <ul class="nav pcoded-inner-navbar">
                    <li class="nav-item pcoded-menu-caption">
                        <label><?= hari_ini() ?>, <?= date('d F Y') ?></label>
                    </li>
                    
                    <?php if((session()->get('level'))==1 || (session()->get('level'))==5) {?>
                        <li class="nav-item">
                            <a href="<?= base_url('Home'); ?>" class="nav-link "><span class="pcoded-micon"><i class="feather icon-home"></i></span><span class="pcoded-mtext">Dashboard</span></a>
                        </li>
                        <li class="nav-item pcoded-hasmenu">
                            <a href="#!" class="nav-link "><span class="pcoded-micon"><i class="feather icon-layout"></i></span><span class="pcoded-mtext">Setting</span></a>
                            <ul class="pcoded-submenu">
                            <?php if((session()->get('level'))==1) {?>
                                <li><a href="<?= base_url('Setting'); ?>">Aplikasi</a></li>
                                <li><a href="<?= base_url('Mesin'); ?>">Mesin</a></li>
                                <li><a href="<?= base_url('User'); ?>">User Management</a></li>
                            <?php } ?>
                                <li><a href="<?= base_url('Libur'); ?>">Libur Individu NonShift</a></li>
                                <?php 
                                //jumlah pengajuan lembur belum di approve
                                $db = \Config\Database::connect();
                                $builder_ajuanshiftadmin = $db->table('ajuan_ganti_shift');
                                $builder_ajuanshiftadmin->where('sts_approve', 1);
                                $builder_ajuanshiftadmin->where('Year(tgl_ajuan)', date('Y'));
                                $jml_ajuanshiftadmin =  $builder_ajuanshiftadmin->countAllResults();
                                ?>
                                <li><a href="<?= base_url('Pengajuanshift/approve'); ?>">Approve ganti Shift <span class="badge badge-danger"><?= $jml_ajuanshiftadmin ?></span></a></li>
                                
                                <li><a href="<?= base_url('Jadwaltgl'); ?>">Jadwal Shift Tgl </a></li>
                                <li><a href="<?= base_url('Liburbesar'); ?>">Libur Hari Besar</a></li>

                            </ul>
                        </li>
                        
                        <li class="nav-item pcoded-hasmenu">
                            <a href="#!" class="nav-link "><span class="pcoded-micon"><i class="feather icon-box"></i></span><span class="pcoded-mtext">Master Pegawai</span></a>
                            <ul class="pcoded-submenu">
                                <li><a href="<?= base_url('Jeniskerja'); ?>">Jabatan</a></li>
                                <li><a href="<?= base_url('Divisi'); ?>">Divisi</a></li>
                                <li><a href="<?= base_url('Shift'); ?>">Shift</a></li>
                                <li><a href="<?= base_url('Pegawai'); ?>">Data Pegawai</a></li>
                                <li><a href="<?= base_url('Pegawai/reportshift'); ?>">Pegawai Shift/Non Shift</a></li>
                                <li><a href="<?= base_url('Manajer'); ?>">Kabag/Kanit</a></li>
                                <li><a href="<?= base_url('Pendidikan'); ?>">Data Pendidikan</a></li> <!-- Menambahkan menu Pendidikan -->                 
                            </ul>
                        </li>
                       
                        <li class="nav-item">
                            <a href="<?= base_url('Absensi/koreksi'); ?>" class="nav-link "><span class="pcoded-micon"><i class="feather icon-edit"></i></span><span class="pcoded-mtext">Koreksi Absen</span></a>
                        </li>
                        <li class="nav-item pcoded-hasmenu">
                            <a href="#!" class="nav-link "><span class="pcoded-micon"><i class="feather icon-edit"></i></span><span class="pcoded-mtext">Ijin</span></a>
                            <ul class="pcoded-submenu">
                                <?php 
                                //jumlah pengajuan ijin
                                $db = \Config\Database::connect();
                                $builder_ijinadmin = $db->table('ajuan_ijin');
                                $builder_ijinadmin->where('sts_ajuan', 1);
                                $jml_ijinadmin =  $builder_ijinadmin->countAllResults();

                                $builder_ijinadmin_jk = $db->table('ajuan_ijin_jamkerja');
                                $builder_ijinadmin_jk->where('sts_approve', 1);
                                $jml_ijinadmin_jk=  $builder_ijinadmin_jk->countAllResults();
                                ?>
                                <li><a href="<?= base_url('Ijin/pengajuan'); ?>">Approve Ajuan Ijin <span class="badge badge-danger"><?= $jml_ijinadmin?></span></a></li>
                                <li><a href="<?= base_url('Ijin/pengajuanjk'); ?>">Approve Ijin Jam Kerja <span class="badge badge-danger"><?= $jml_ijinadmin_jk?></span></a></li>
                                <li><a href="<?= base_url('Ijin/report'); ?>">Daftar Ijin</a></li>
                                <li><a href="<?= base_url('Ijin/reportjk'); ?>">Daftar Ijin Jam Kerja</a></li>
                            </ul>
                        </li>
                        <li class="nav-item pcoded-hasmenu">
                            <a href="#!" class="nav-link "><span class="pcoded-micon"><i class="feather icon-clock"></i></span><span class="pcoded-mtext">Cuti</span></a>
                            <ul class="pcoded-submenu">
                                <?php 
                                //jumlah pengajuan cuti
                                $builder_cutiadmin = $db->table('cuti');
                                $builder_cutiadmin->where('sts_approve', 1);
                                $jml_cutiadmin =  $builder_cutiadmin->countAllResults();
                                ?>
                                <li><a href="<?= base_url('Cuti/approve'); ?>">Approve Cuti <span class="badge badge-danger"><?= $jml_cutiadmin?></span></a></li>
                                <li><a href="<?= base_url('Cuti/khusus'); ?>">Cuti Khusus</a></li>
                                <li><a href="<?= base_url('Cuti/reportbulanan'); ?>">Report Cuti Bulanan</a></li>
                                <li><a href="<?= base_url('Cuti/reportperpegawai'); ?>">Report Cuti Per Pegawai</a></li>
                                <li><a href="<?= base_url('Cuti/reportsisacuti'); ?>">Report Sisa Cuti</a></li>
                            </ul>
                        </li>
                     
                        <li class="nav-item pcoded-hasmenu">
                            <a href="#!" class="nav-link "><span class="pcoded-micon"><i class="feather icon-pocket"></i></span><span class="pcoded-mtext">Lembur</span></a>
                            <ul class="pcoded-submenu">
                                <?php 
                                //jumlah pengajuan lembur
                                $builder_lemburadmin = $db->table('ajuan_lembur');
                                $builder_lemburadmin->where('sts_ajuan', 1);
                                $jml_lemburadmin =  $builder_lemburadmin->countAllResults();
                                ?>
                                <li><a href="<?= base_url('Lembur/pengajuan'); ?>">Approve Pengajuan <span class="badge badge-danger"><?= $jml_lemburadmin?></span></a></li>
                                <li><a href="<?= base_url('Lembur/report'); ?>">Info Ajuan Lembur</a></li>
                                <li><a href="<?= base_url('Lembur/rekap'); ?>">Report Lembur</a></li>
                                
                            </ul>
                        </li>
                        <li class="nav-item pcoded-hasmenu">
                            <a href="#!" class="nav-link "><span class="pcoded-micon"><i class="feather icon-airplay"></i></span><span class="pcoded-mtext">Info Absensi</span></a>
                            <ul class="pcoded-submenu">
                                <li><a href="<?= base_url('Absensi/perpegawai'); ?>">Per Pegawai</a></li>
                                <li><a href="<?= base_url('Absensi'); ?>">Harian</a></li>
                                <li><a href="<?= base_url('Absensi/pertanggal'); ?>">Per tanggal</a></li>
                                <li><a href="<?= base_url('Absensi/bulanan'); ?>">Bulanan</a></li>
                                <li><a href="<?= base_url('Absensi/chart'); ?>">Chart</a></li>
                            </ul>
                        </li>
                        <li class="nav-item pcoded-hasmenu">
                            <a href="#!" class="nav-link "><span class="pcoded-micon"><i class="feather icon-pocket"></i></span><span class="pcoded-mtext">Kontrak Kerja</span></a>
                            <ul class="pcoded-submenu">
                                <li><a href="<?= base_url('Jeniskontrak'); ?>">Jenis Kontrak</a></li>
                                <li><a href="<?= base_url('Kontrak'); ?>">Add Kontrak Baru</a></li>
                                <li><a href="<?= base_url('Kontrak/perpanjangan'); ?>">Perpanjangan</a></li>
                                <li><a href="<?= base_url('Kontrak/history'); ?>">History</a></li>
                            </ul>
                        </li>

                        <li class="nav-item pcoded-hasmenu">
                            <a href="#!" class="nav-link "><span class="pcoded-micon"><i class="feather icon-award"></i></span><span class="pcoded-mtext">Penggajian</span></a>
                            <ul class="pcoded-submenu">
                                <li><a href="<?= base_url('Katgaji'); ?>">Kategori Penggajian</a></li>
                                <li><a href="<?= base_url('Gaji'); ?>">Entri Gaji</a></li>
                               
                                <li><a href="<?= base_url('Gaji/report'); ?>">Report Gaji Per Pegawai</a></li>
                                <li><a href="<?= base_url('Gaji/global'); ?>">Report Gaji Global</a></li>
                            </ul>
                        </li>
                        <li class="nav-item">
                            <a href="<?= base_url('Import'); ?>" class="nav-link "><span class="pcoded-micon"><i class="feather icon-download"></i></span><span class="pcoded-mtext">Import</span></a>
                        </li>
                    <?php }else{ ?>
                        <li class="nav-item">
                            <a href="<?= base_url('Home'); ?>" class="nav-link "><span class="pcoded-micon"><i class="feather icon-home"></i></span><span class="pcoded-mtext">Dashboard</span></a>
                        </li>
                        <li class="nav-item">
                            <a href="<?= base_url('Absensi/pegawai'); ?>" class="nav-link "><span class="pcoded-micon"><i class="feather icon-airplay"></i></span><span class="pcoded-mtext">Info Absensi</span></a>
                        </li>
                        
                        <li class="nav-item pcoded-hasmenu">
                            <a href="#!" class="nav-link "><span class="pcoded-micon"><i class="feather icon-edit"></i></span><span class="pcoded-mtext">Ijin</span></a>
                            <ul class="pcoded-submenu">
                            <?php 
                            if(session()->get('level')==4){ 
                            
                                //jumlah pengajuan ijin belum di approve
                                $db = \Config\Database::connect();
                                $builder_ajuanijinline = $db->table('ajuan_ijin');
                                $builder_ajuanijinline->join('manajer_line','manajer_line.id_ptk = ajuan_ijin.id_ptk');
                                $builder_ajuanijinline->join('manajer','manajer.id_manajer = manajer_line.id_manajer');
                                $builder_ajuanijinline->where('sts_approve_line', 1);
                                $builder_ajuanijinline->where('manajer.id_ptk', session()->get('id_user'));
                                $jml_ajuanijinline =  $builder_ajuanijinline->countAllResults();

                                //jumlah pengajuan ijin jam kerja belum di approve
                                $builder_ajuanijinline_jk = $db->table('ajuan_ijin_jamkerja');
                                $builder_ajuanijinline_jk->join('manajer_line','manajer_line.id_ptk = ajuan_ijin_jamkerja.id_ptk');
                                $builder_ajuanijinline_jk->join('manajer','manajer.id_manajer = manajer_line.id_manajer');
                                $builder_ajuanijinline_jk->where('sts_approve_line', 1);
                                $builder_ajuanijinline_jk->where('manajer.id_ptk', session()->get('id_user'));
                                $jml_ajuanijinline_jk =  $builder_ajuanijinline_jk->countAllResults();
                                ?>
                                <li><a href="<?= base_url('Pengajuanijin/approveman'); ?>">Approve Ijin <span class="badge badge-danger"><?= $jml_ajuanijinline ?></span></a></li>
                                <li><a href="<?= base_url('Pengajuanijin/approvemanjk'); ?>">Approve Ijin Jam Kerja <span class="badge badge-danger"><?= $jml_ajuanijinline_jk ?></span></a></li>
                            <?php } ?>
                                <li><a href="<?= base_url('Pengajuanijin'); ?>">Ijin Tidak Masuk</a></li>
                                <li><a href="<?= base_url('Pengajuanijin/jamkerja'); ?>">Ijin Jam Kerja</a></li>
                                <li><a href="<?= base_url('Pengajuanijin/report'); ?>">Daftar Ijin</a></li>
                            </ul>
                        </li>
                        <?php 
                        if(session()->get('level')==4){ 
                        ?>
                        
                        <li class="nav-item pcoded-hasmenu">
                            <a href="#!" class="nav-link "><span class="pcoded-micon"><i class="feather icon-pocket"></i></span><span class="pcoded-mtext">Cuti</span></a>
                            <ul class="pcoded-submenu">
                            <?php 
                            //jumlah pengajuan cuti belum di approve
                            $db = \Config\Database::connect();
                            $builder_ajuancutiline = $db->table('cuti');
                            $builder_ajuancutiline->join('manajer_line','manajer_line.id_ptk = cuti.id_ptk');
                            $builder_ajuancutiline->join('manajer','manajer.id_manajer = manajer_line.id_manajer');
                            $builder_ajuancutiline->where('sts_approve_manajer', 1);
                            $builder_ajuancutiline->where('manajer.id_ptk', session()->get('id_user'));
                            //$builder_ajuancutiline->where('Year(tgl_cuti)', date('Y'));
                            $jml_ajuancutiline =  $builder_ajuancutiline->countAllResults();
                            ?>
                                <li><a href="<?= base_url('Pengajuancuti/approveman'); ?>">Approve Cuti  <span class="badge badge-danger"><?= $jml_ajuancutiline ?></span></a></li>
                                <li><a href="<?= base_url('Pengajuancuti'); ?>">Pengajuan Cuti</a></li>
                            </ul>
                        </li>

                        <li class="nav-item pcoded-hasmenu">
                            <a href="#!" class="nav-link "><span class="pcoded-micon"><i class="feather icon-pocket"></i></span><span class="pcoded-mtext">Lembur</span></a>
                            <ul class="pcoded-submenu">
                            <?php 
                            //jumlah pengajuan lembur belum di approve
                            $db = \Config\Database::connect();
                            $builder_ajuanlemburline = $db->table('ajuan_lembur');
                            $builder_ajuanlemburline->join('manajer_line','manajer_line.id_ptk = ajuan_lembur.id_ptk');
                            $builder_ajuanlemburline->join('manajer','manajer.id_manajer = manajer_line.id_manajer');
                            $builder_ajuanlemburline->where('sts_approve_manajer', 1);
                            $builder_ajuanlemburline->where('manajer.id_ptk', session()->get('id_user'));
                            $builder_ajuanlemburline->where('Year(tgl_pengajuan)', date('Y'));
                            $jml_ajuanlemburline =  $builder_ajuanlemburline->countAllResults();
                            ?>
                                <li><a href="<?= base_url('Pengajuanlembur/approveman'); ?>">Approve Lembur <span class="badge badge-danger"><?= $jml_ajuanlemburline ?></span></a></li>
                                <li><a href="<?= base_url('Pengajuanlembur'); ?>">Pengajuan Lembur</a></li>
                                <li><a href="<?= base_url('Pengajuanlembur/report'); ?>">Daftar Lembur</a></li>
                            </ul>
                        </li>
                        <li class="nav-item pcoded-hasmenu">
                            <a href="#!" class="nav-link "><span class="pcoded-micon"><i class="feather icon-calendar"></i></span><span class="pcoded-mtext">Jadwal Shift</span></a>
                            <ul class="pcoded-submenu">
                            <?php 
                            //jumlah pengajuan lembur belum di approve
                            $db = \Config\Database::connect();
                            $builder_ajuanshift = $db->table('ajuan_ganti_shift');
                            $builder_ajuanshift->join('manajer_line','manajer_line.id_ptk = ajuan_ganti_shift.id_ptk');
                            $builder_ajuanshift->join('manajer','manajer.id_manajer = manajer_line.id_manajer');
                            $builder_ajuanshift->where('sts_approve_line', 1);
                            $builder_ajuanshift->where('manajer.id_ptk', session()->get('id_user'));
                            $builder_ajuanshift->where('Year(tgl_ajuan)', date('Y'));
                            $jml_ajuanshift =  $builder_ajuanshift->countAllResults();
                            ?>
                                <li><a href="<?= base_url('Pengajuanshift/approveman'); ?>">Approve Ganti Shift <span class="badge badge-danger"><?= $jml_ajuanshift ?></span></a></li>
                                <li><a href="<?= base_url('Jadwaltglline'); ?>">Setting Jadwal Shift</a></li>
                            </ul>
                        </li>
                       
                        <?php }else{ ?>
                        <li class="nav-item">
                            <a href="<?= base_url('Pengajuancuti'); ?>" class="nav-link "><span class="pcoded-micon"><i class="feather icon-repeat"></i></span><span class="pcoded-mtext">Pengajuan Cuti</span></a>
                        </li>
                        <li class="nav-item pcoded-hasmenu">
    <a href="#" class="nav-link">
        <span class="pcoded-micon"><i class="feather icon-repeat"></i></span>
        <span class="pcoded-mtext">Pertukaran Shift</span>
    </a>
    <ul class="pcoded-submenu">
        <li><a href="<?= base_url('Pengajuanshift'); ?>">Pengajuan Shift</a></li>
        <li><a href="<?= base_url('HistoriPengajuan'); ?>">Histori Pengajuan</a></li>
    </ul>
</li>

                        <li class="nav-item pcoded-hasmenu">
                            <a href="#!" class="nav-link "><span class="pcoded-micon"><i class="feather icon-pocket"></i></span><span class="pcoded-mtext">Lembur</span></a>
                            <ul class="pcoded-submenu">
                                <li><a href="<?= base_url('Pengajuanlembur'); ?>">Pengajuan Lembur</a></li>
                                <li><a href="<?= base_url('Pengajuanlembur/report'); ?>">Daftar Lembur</a></li>
                            </ul>
                        </li>
                        <?php } ?>
                       
                        <li class="nav-item">
                            <a href="<?= base_url('Gaji/pegawai'); ?>" class="nav-link "><span class="pcoded-micon"><i class="feather icon-award"></i></span><span class="pcoded-mtext">Info Gaji</span></a>
                        </li>
                       
                    
                    <?php } ?>
                   
                </ul>
            </div>
        </div>
    </nav>
    <!-- [ navigation menu ] end -->
    <!-- [ Header ] start -->
    <header class="navbar pcoded-header navbar-expand-lg navbar-light header-blue">
        <div class="m-header">
            <a class="mobile-menu" id="mobile-collapse" href="#!"><span></span></a>
            <a href="#!" class="b-brand">
                <!-- ========   change your logo hear   ============ -->
                <?php 
                $db = \Config\Database::connect();
                $builder = $db->table('t_setting_aplikasi');
                $query =  $builder->get();
                $aplikasi = $query->getRow();
                echo strtoupper($aplikasi->nm_aplikasi);
                ?>
                <img src="<?=base_url()?>/template/assets/images/logo-icon.png" alt="" class="logo-thumb">
            </a>
            <a href="#!" class="mob-toggler">
                <i class="feather icon-more-vertical"></i>
            </a>
        </div>
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav mr-auto">
                <li class="nav-item">
                    <a href="#!" class="pop-search"><i class="feather icon-search"></i></a>
                    <div class="search-bar">
                        <input type="text" class="form-control border-0 shadow-none" placeholder="Search hear">
                        <button type="button" class="close" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                </li>
            </ul>
            <ul class="navbar-nav ml-auto">
                
                
            </ul>
        </div>
    </header>
    <!-- [ Header ] end -->
    <style>
    .img-crop {
    width: 50px;             /* Lebar area gambar */
    height: 70px;            /* Tinggi area gambar, lebih tinggi untuk portrait */
    object-fit: cover;       /* Memastikan gambar tetap memenuhi area */
    object-position: 0 0;    /* Menampilkan 70% atas gambar dan memotong 30% bawah */
    border-radius: 50%;      /* Membuat gambar menjadi bulat */
}

</style>