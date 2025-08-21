 <!-- [ Main Content ] start -->
 <div class="pcoded-main-container">
        <div class="pcoded-wrapper">
            <div class="pcoded-content">
                <div class="pcoded-inner-content">
                    <div class="main-body">
                        <div class="page-wrapper">
                            <!-- [ breadcrumb ] start -->
                            <div class="page-header">
                                <div class="page-block">
                                    <div class="row align-items-center">
                                        <div class="col-md-12">
                                            <div class="page-header-title">
                                                <h5 class="m-b-10"><?=$title;?></h5>
                                            </div>
                                            <ul class="breadcrumb">
                                                <li class="breadcrumb-item"><a href="<?= base_url('Home'); ?>"><i class="feather icon-home"></i></a></li>
                                                <li class="breadcrumb-item"><a href="#!"> Info Absensi</a></li>
                                                <li class="breadcrumb-item"><a href="<?= base_url($nav); ?>"><?=$nav;?></a></li>
                                            </ul>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <!-- [ breadcrumb ] end -->
                            <!-- [ Main Content ] start -->
                            <div class="row">
                                <!-- [ static-layout ] start -->
                                <div class="col-sm-6">
                                <div class="card">
                                    <div class="card-header">
                                        <div class="row">
                                            <div class="col-10">
                                                <h5>Cari Data Pegawai</h5>
                                            </div>
                                        </div>
                                    </div>
                                    <form method="post" action="<?= base_url('Absensi/perpegawai'); ?>">
                                        <div class="card-body table-border-style">
                                            <div class="container">
                                                <div class="row">
                                                    <!-- Filter Nama Pegawai -->
                                                    <div class="col-12">
                                                        <div class="form-group">
                                                            <label>Nama Pegawai</label>
                                                            <select class="form-control" id="single-select-field" name="id_ptk" required>
                                                                <option>Pilih</option>
                                                                <?php foreach ($getPegawai as $data) { ?>
                                                                    <option value="<?= $data['id_ptk'] ?>">
                                                                        <?= $data['nama_ptk'] ?> - <?= $data['nomor_absensi'] ?>
                                                                    </option>
                                                                <?php } ?>
                                                            </select>
                                                        </div>
                                                    </div>

                                                    <!-- Filter Bulan -->
                                                    <div class="col-6">
                                                        <div class="form-group">
                                                            <select class="form-control" name="bln" required>
                                                                <option>Pilih Bulan</option>
                                                                <option value="1">Januari</option>
                                                                <option value="2">Februari</option>
                                                                <option value="3">Maret</option>
                                                                <option value="4">April</option>
                                                                <option value="5">Mei</option>
                                                                <option value="6">Juni</option>
                                                                <option value="7">Juli</option>
                                                                <option value="8">Agustus</option>
                                                                <option value="9">September</option>
                                                                <option value="10">Oktober</option>
                                                                <option value="11">November</option>
                                                                <option value="12">Desember</option>
                                                            </select>
                                                        </div>
                                                    </div>

                                                    <!-- Filter Tahun -->
                                                    <div class="col-6">
                                                        <div class="form-group">
                                                            <input type="number" class="form-control" name="thn" value="<?= date('Y'); ?>" required>
                                                        </div>
                                                    </div>

                                                    <!-- Tombol Submit -->
                                                    <div class="col-12">
                                                        <button type="submit" class="btn btn-danger">Lihat Data</button>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </form>
                                </div>
                            </div>                       
                                <!-- [ static-layout ] end -->
                            </div>
                            <?php if($getId>0){?>
                            <div class="row">
                                <!-- [ static-layout ] start -->
                                <div class="col-sm-6">
                                    <div class="card">
                                        <div class="card-header">
                                            <div class="row">
                                                <div class="col-10">
                                                <h5>Rekap Absensi Bulan <?= bulan($getBulan); ?> Tahun <?= $getTahun; ?></h5>
                                                </div>
                                              
                                            </div>
                                      
                                        </div>
                                        <form method="post" action="<?= base_url('Absensi/koreksi'); ?>">
                                        <div class="card-body table-border-style">
                                            <div class="container">
                                                <div class="row">
                                                    <div class="col-12">
                                                        <div class="form-group row">
                                                            <label for="inputEmail3" class="col-sm-5 col-form-label">Masuk</label>
                                                            <div class="col-sm-7">
                                                            <input type="email" class="form-control" value="<?= jummasukbln($getId, $getBulan, $getTahun) ?>" disabled>
                                                            </div>
                                                        </div>
                                                        <div class="form-group row">
                                                            <label for="inputEmail3" class="col-sm-5 col-form-label">Terlambat</label>
                                                            <div class="col-sm-7">
                                                                <input type="email" class="form-control" value="<?= jumterlambatbln($getId, $getBulan, $getTahun) ?>" disabled>
                                                            </div>
                                                        </div>
                                                        <div class="form-group row">
                                                            <label for="inputEmail3" class="col-sm-5 col-form-label">Sakit</label>
                                                            <div class="col-sm-7">
                                                                <input type="email" class="form-control" value="<?= jumsakitbln($getId, $getBulan, $getTahun) ?>" disabled>
                                                            </div>
                                                        </div>
                                                        <div class="form-group row">
                                                            <label for="inputEmail3" class="col-sm-5 col-form-label">Izin</label>
                                                            <div class="col-sm-7">
                                                                <input type="email" class="form-control" value="<?= jumizinbln($getId, $getBulan, $getTahun) ?>" disabled>
                                                            </div>
                                                        </div>
                                                       
                                                        <div class="form-group row">
                                                            <label for="inputEmail3" class="col-sm-5 col-form-label">Alpha</label>
                                                            <div class="col-sm-7">
                                                                <input type="email" class="form-control" value="<?= jumalphabln($getId, $getBulan, $getTahun) ?>" disabled>
                                                            </div>
                                                        </div>  
                                                        <?php if(session()->get('id_jenis')==2){?>
                                                        <div class="form-group row">
                                                            <label for="inputEmail3" class="col-sm-5 col-form-label">Point</label>
                                                            <div class="col-sm-7">
                                                                <input type="email" class="form-control" value="<?= jmlpoint($getId, $getBulan, $getTahun) ?>" disabled>
                                                            </div>
                                                        </div>
                                                        <?php } ?>
                                                    </div>
                                                   
                                                </div>
                                            </div>
                                        </div>
                                        </form>
                                    </div>
                                </div>
                                <div class="col-sm-6">
                                    <div class="card">
                                        <div class="card-header">
                                            <div class="row">
                                                <div class="col-10">
                                                <h5><?= $getNama ?></h5>
                                                </div>
                                              
                                            </div>
                                      
                                        </div>
                                        
                                        <div class="card-body table-border-style">
                                            <div class="col-12">
                                                <div class="form-group row">
                                                    <label for="inputEmail3" class="col-sm-5 col-form-label">Tanggal</label>
                                                    <div class="col-sm-7">
                                                        <input type="email" class="form-control" value="<?= hari_ini() ?>, <?= date('d F Y') ?>"disabled>
                                                    </div>
                                                </div>
                                                <div class="form-group row">
                                                    <label for="inputEmail3" class="col-sm-5 col-form-label">Jenis Ketenagaan</label>
                                                    <div class="col-sm-7">
                                                        <input type="email" class="form-control" value="<?= $getJenisptk ?>"disabled>
                                                    </div>
                                                </div>   
                                                <div class="form-group row">
                                                    <label for="inputEmail3" class="col-sm-5 col-form-label">Absen Masuk</label>
                                                    <div class="col-sm-7">
                                                        <input type="email" class="form-control" value="<?= jammasuk($getId,date('Y-m-d')) ?>"disabled>
                                                    </div>
                                                </div>     
                                                <div class="form-group row">
                                                    <label for="inputEmail3" class="col-sm-5 col-form-label">Absen Pulang</label>
                                                    <div class="col-sm-7">
                                                        <input type="email" class="form-control" value="<?= jampulang($getId,date('Y-m-d')) ?>"disabled>
                                                    </div>
                                                </div>
                                                <div class="form-group row">
                                                    <label for="inputEmail3" class="col-sm-5 col-form-label">Status Absen</label>
                                                    <div class="col-sm-7">
                                                        <input type="email" class="form-control" value="<?= sts_absen($getId,date('Y-m-d')) ?>"disabled>
                                                    </div>
                                                </div>
                                                <div class="form-group row">
                                                    <label for="inputEmail3" class="col-sm-5 col-form-label">Keterangan</label>
                                                    <div class="col-sm-7">
                                                        <input type="email" class="form-control" value="<?= ketabsen($getId,date('Y-m-d')) ?>"disabled>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        </form>
                                    </div>
                                </div>
                                <!-- [ static-layout ] end -->
                            </div>
                            <!-- [ Main Content ] end -->
                            <div class="row">
                                <!-- [ static-layout ] start -->
                                <div class="col-sm-12">
                                <div class="card">
                                    <div class="card-header">
                                        <div class="row">
                                            <div class="col-10">
                                                <h5>Tabel Data Absensi Bulan <?= bulan($getBulan); ?> Tahun <?= $getTahun; ?></h5>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="card-body table-border-style">
                                        <div class="container">
                                            <div class="row">
                                            <?php 
                                                $jumHari = cal_days_in_month(CAL_GREGORIAN, $getBulan, $getTahun);
                                                for($i = 1; $i <= $jumHari; $i++) {
                                                    $tanggal = $getTahun . '-' . str_pad($getBulan, 2, '0', STR_PAD_LEFT) . '-' . str_pad($i, 2, '0', STR_PAD_LEFT);
                                                    $namahari = date('l', strtotime($tanggal));
                                                    $sts_absen = sts_absen($getId, $tanggal);
                                                ?>
                                                <div class="col-2">
                                                    <a href="" data-toggle="modal" data-target="#detail<?= $i; ?>">
                                                        <div class="card text-white 
                                                            <?php if($sts_absen == "Libur" || $sts_absen == "Libur HARIB") { ?> bg-danger 
                                                            <?php } elseif($sts_absen == "Cuti") { ?> bg-info 
                                                            <?php } else { ?> bg-primary <?php } ?> mb-3" style="max-width: 10rem;">
                                                            <div class="card-header"><?= hari($namahari); ?>, tgl <?= $i; ?></div>
                                                            <div class="card-body">
                                                                <h5 class="card-title text-white"><?= $sts_absen; ?></h5>
                                                                <p class="card-text">
                                                                    JM : <?= jammasuk($getId, $tanggal); ?><br>
                                                                    JP : <?= jampulang($getId, $tanggal); ?><br>
                                                                    Point : <?= jmlpointtgl($getId, $tanggal); ?><br>
                                                                </p>
                                                            </div>
                                                        </div>
                                                    </a>
                                                </div>

                                                <!-- Modal -->
                                                <div class="modal fade" id="detail<?= $i; ?>">
                                                    <div class="modal-dialog">
                                                        <div class="modal-content">
                                                            <div class="modal-header">
                                                                <h4 class="modal-title">Detail Data Absensi <?= $getNama ?></h4>
                                                                <button type="button" class="close" data-dismiss="modal">&times;</button>
                                                            </div>
                                                            <div class="modal-body">
                                                                <div class="col-12">
                                                                    <div class="form-group row">
                                                                        <label for="inputEmail3" class="col-sm-5 col-form-label">Tanggal</label>
                                                                        <div class="col-sm-7">
                                                                            <input type="email" class="form-control" value="<?= hari($namahari); ?>, <?= formatTanggal($tanggal); ?>" disabled>
                                                                        </div>
                                                                    </div>
                                                                    <div class="form-group row">
                                                                        <label for="inputEmail3" class="col-sm-5 col-form-label">Jenis Ketenagaan</label>
                                                                        <div class="col-sm-7">
                                                                            <input type="email" class="form-control" value="<?= $getJenisptk ?>" disabled>
                                                                        </div>
                                                                    </div>
                                                                    <div class="form-group row">
                                                                        <label for="inputEmail3" class="col-sm-5 col-form-label">Absen Masuk</label>
                                                                        <div class="col-sm-7">
                                                                            <input type="email" class="form-control" value="<?= jammasuk($getId, $tanggal); ?>" disabled>
                                                                        </div>
                                                                    </div>
                                                                    <div class="form-group row">
                                                                        <label for="inputEmail3" class="col-sm-5 col-form-label">Absen Pulang</label>
                                                                        <div class="col-sm-7">
                                                                            <input type="email" class="form-control" value="<?= jampulang($getId, $tanggal); ?>" disabled>
                                                                        </div>
                                                                    </div>
                                                                    <div class="form-group row">
                                                                        <label for="inputEmail3" class="col-sm-5 col-form-label">Status Absen</label>
                                                                        <div class="col-sm-7">
                                                                            <input type="email" class="form-control" value="<?= sts_absen($getId, $tanggal); ?>" disabled>
                                                                        </div>
                                                                    </div>
                                                                    <div class="form-group row">
                                                                        <label for="inputEmail3" class="col-sm-5 col-form-label">Keterangan</label>
                                                                        <div class="col-sm-7">
                                                                            <input type="email" class="form-control" value="<?= ketabsen($getId, $tanggal) ?>" disabled>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <?php } ?>
                                            </div>
                                        </div>
                                    </div>
                                    <?php } ?>
                                </div>
                            </div>
                        </div>
