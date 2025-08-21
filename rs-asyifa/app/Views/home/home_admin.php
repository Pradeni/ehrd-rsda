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
                                            </ul>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <!-- [ breadcrumb ] end -->
                             
                                    <!-- [ Main Content ] start -->
                                    <div class="row">
                                        <div class="col-lg-6 col-md-12">
                                            <!-- support-section start -->
                                            <div class="row">
                                                <div class="col-sm-6">
                                                   
                                                    <div class="row">
                                                        <div class="col-sm-12">
                                                            <div class="card support-bar overflow-hidden">
                                                                <div class="card-body pb-0">
                                                                    <?php 
                                                                    $db = \Config\Database::connect();
                                                                    $builder_shift = $db->table('t_ptk');
                                                                    $builder_shift->join('t_anggota_shift', 't_anggota_shift.id_ptk = t_ptk.id_ptk');
                                                                    $builder_shift->where('status_ptk', 1);
                                                                    $all_shift =  $builder_shift->countAllResults();

                                                                    $builder_shiftjadwal = $db->table('jadwal_absen');
                                                                    $builder_shiftjadwal->where('MONTH(tgl_jadwal)', date('m'));
                                                                    $builder_shiftjadwal->where('YEAR(tgl_jadwal)', date('Y'));
                                                                    $builder_shiftjadwal->groupBy('id_ptk');
                                                                    $all_shiftjadwal =  $builder_shiftjadwal->countAllResults();
                                                                    ?>
                                                                    <h2 class="m-0"><?=$all_shift+$all_shiftjadwal;?></h2>
                                                                    <span class="text-c-blue">Karyawan Shift</span>
                                                                    <p class="mb-3 mt-3"></p>
                                                                </div>
                                                                <div id="support-chart"></div>
                                                                <div class="card-footer bg-primary text-white">
                                                                    <div class="row text-center">
                                                                        <div class="col">
                                                                            
                                                                            <h4 class="m-0 text-white"><?=$all_shift;?></h4>
                                                                            <span>Shift Normal</span>
                                                                        </div>
                                                                        <div class="col">
                                                                            
                                                                            <h4 class="m-0 text-white"><?=$all_shiftjadwal;?></h4>
                                                                            <span>Shift Tanggal</span>
                                                                        </div>
                                                                    
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="col-sm-6">
                                                   
                                                    <div class="row">
                                                        <div class="col-sm-12">
                                                            <div class="card support-bar overflow-hidden">
                                                                <div class="card-body pb-0">
                                                                    <?php 
                                                                    $subQuery = $db->table('t_anggota_shift')->select('id_ptk');
                                                                    $builder_nonshift = $db->table('t_ptk');
                                                                    $builder_nonshift->whereNotIn('id_ptk', $subQuery);
                                                                    $builder_nonshift->where('status_ptk', 1);
                                                                    $all_nonshift =  $builder_nonshift->countAllResults();
                                                                    ?>
                                                                    <h2 class="m-0"><?=$all_nonshift;?></h2>
                                                                    <span class="text-c-blue">Karyawan Non Shift</span>
                                                                    <p class="mb-3 mt-3"></p>
                                                                </div>
                                                                <div id="support-chart"></div>
                                                                <div class="card-footer bg-primary text-white">
                                                                    <div class="row text-center">
                                                                        <div class="col">
                                                                            <?php 
                                                                            $builder_nonshift_lk = $db->table('t_ptk');
                                                                            $builder_nonshift_lk->whereNotIn('id_ptk', $subQuery);
                                                                            $builder_nonshift_lk->where('status_ptk', 1);
                                                                            $builder_nonshift_lk->where('kd_jenis_kelamin', 1);
                                                                            $all_nonshift_lk =  $builder_nonshift_lk->countAllResults();
                                                                            ?>
                                                                            <h4 class="m-0 text-white"><?=$all_nonshift_lk;?></h4>
                                                                            <span>Laki-laki</span>
                                                                        </div>
                                                                        <div class="col">
                                                                            <?php 
                                                                            $builder_nonshift_pr = $db->table('t_ptk');
                                                                            $builder_nonshift_pr->whereNotIn('id_ptk', $subQuery);
                                                                            $builder_nonshift_pr->where('status_ptk', 1);
                                                                            $builder_nonshift_pr->where('kd_jenis_kelamin', 2);
                                                                            $all_nonshift_pr =  $builder_nonshift_pr->countAllResults();
                                                                            ?>
                                                                            <h4 class="m-0 text-white"><?=$all_nonshift_pr;?></h4>
                                                                            <span>Perempuan</span>
                                                                        </div>
                                                                    
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <?php 
                                                $builder_kry = $db->table('t_ptk');
                                                $builder_kry->where('status_ptk', 1);
                                                $all_kry =  $builder_kry->countAllResults();
                                                ?>

                                            </div>
                                            <!-- support-section end -->
                                        </div>
                                        <div class="col-lg-6 col-md-12">
                                            <!-- page statustic card start -->
                                            <div class="row">
                                                <div class="col-sm-6">
                                                    <div class="card">
                                                        <div class="card-body">
                                                            <div class="row align-items-center">
                                                                <div class="col-8">
                                                                    <?php 
                                                                    $tgl = date('Y-m-d');
                                                                    $builder_hdr = $db->table('tweb_pegawai_hadir');
                                                                    $builder_hdr->where('TANGGAL', $tgl);
                                                                    $builder_hdr->where('STATUS', 0);
                                                                    $all_hdr =  $builder_hdr->countAllResults();
                                                                    ?>
                                                                    <h4 class="text-c-green"><?=$all_hdr;?></h4>
                                                                    <h6 class="text-muted m-b-0">Hadir</h6>
                                                                </div>
                                                                <div class="col-4 text-right">
                                                                    <i class="feather icon-user-check f-28"></i>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="card-footer bg-c-green">
                                                            <div class="row align-items-center">
                                                                <div class="col-9">
                                                                    <?php 
                                                                    if($all_hdr==0){
                                                                        $pres_hadir = 0;
                                                                    }else{
                                                                        $pres_hadir = ($all_hdr/($all_kry))*100;
                                                                    }
                                                                    
                                                                    ?>
                                                                    <p class="text-white m-b-0"><?=round($pres_hadir);?>%</p>
                                                                </div>
                                                                <div class="col-3 text-right">
                                                                    <i class="feather icon-trending-up text-white f-16"></i>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div> 
                                                <div class="col-sm-6">
                                                    <div class="card">
                                                        <div class="card-body">
                                                            <div class="row align-items-center">
                                                                <div class="col-8">
                                                                    <?php 
                                                                    $jml_terlambat = jumterlambattgl(date('Y-m-d'));
                                                                    ?>
                                                                    <h4 class="text-c-yellow"><?=$jml_terlambat;?></h4>
                                                                    <h6 class="text-muted m-b-0">Terlambat</h6>
                                                                </div>
                                                                <div class="col-4 text-right">
                                                                    <i class="feather icon-user-minus f-28"></i>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="card-footer bg-c-yellow">
                                                            <div class="row align-items-center">
                                                                <div class="col-9">
                                                                    <?php 

                                                                    if($jml_terlambat==0){
                                                                        $pres_ter = 0;
                                                                    }else{
                                                                        $pres_ter = ($jml_terlambat/($all_kry))*100;
                                                                    }
                                                                    
                                                                    ?>
                                                                    <p class="text-white m-b-0"><?=round($pres_ter);?>%</p>
                                                                </div>
                                                                <div class="col-3 text-right">
                                                                    <i class="feather icon-trending-up text-white f-16"></i>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="col-sm-6">
                                                    <div class="card">
                                                        <div class="card-body">
                                                            <div class="row align-items-center">
                                                                <div class="col-8">
                                                                    <?php 
                                                                    use CodeIgniter\Database\BaseBuilder;
                                                                    $builder_alpha = $db->table('t_ptk');
                                                                    $builder_alpha->whereNotIn('nomor_absensi', static function (BaseBuilder $builder_alpha) {
                                                                        $tgl = date('Y-m-d');
                                                                        $builder_alpha->select('NO_INDUK')->from('tweb_pegawai_hadir')->where('TANGGAL', $tgl);
                                                                    });
                                                                    $all_alpha =  $builder_alpha->countAllResults();
                                                                    ?>
                                                                    <h4 class="text-c-red"><?=$all_alpha;?></h4>
                                                                    <h6 class="text-muted m-b-0">Tidak Hadir</h6>
                                                                </div>
                                                                <div class="col-4 text-right">
                                                                    <i class="feather icon-user-x f-28"></i>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="card-footer bg-c-red">
                                                            <div class="row align-items-center">
                                                                <div class="col-9">
                                                                    <?php 
                                                                     if($all_alpha==0){
                                                                        $pres_alpha = 0;
                                                                     }else{
                                                                        $pres_alpha = ($all_alpha/($all_kry))*100;
                                                                     }
                                                                    
                                                                    ?>
                                                                    <p class="text-white m-b-0"><?=round($pres_alpha);?>%</p>
                                                                </div>
                                                                <div class="col-3 text-right">
                                                                    <i class="feather icon-trending-down text-white f-16"></i>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="col-sm-6">
                                                    <div class="card">
                                                        <div class="card-body">
                                                            <div class="row align-items-center">
                                                                <div class="col-8">
                                                                    <?php 
                                                                    $builder_pulang = $db->table('tweb_pegawai_hadir');
                                                                    $builder_pulang->where('TANGGAL', $tgl);
                                                                    $builder_pulang->where('STATUS', 1);
                                                                    $all_pulang =  $builder_pulang->countAllResults();
                                                                    ?>
                                                                    <h4 class="text-c-blue"><?=$all_pulang;?></h4>
                                                                    <h6 class="text-muted m-b-0">Pulang</h6>
                                                                </div>
                                                                <div class="col-4 text-right">
                                                                    <i class="feather icon-user f-28"></i>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="card-footer bg-c-blue">
                                                            <div class="row align-items-center">
                                                                <div class="col-9">
                                                                    <?php 
                                                                    if($all_pulang==0){
                                                                        $pres_pulang = 0;
                                                                    }else{
                                                                        $pres_pulang = ($all_pulang/($all_kry))*100;
                                                                    }
                                                                    
                                                                    ?>
                                                                    <p class="text-white m-b-0"><?=round($pres_pulang);?>%</p>
                                                                </div>
                                                                <div class="col-3 text-right">
                                                                    <i class="feather icon-trending-down text-white f-16"></i>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <!-- page statustic card end -->
                                        </div>
                                        
                                       
                                    </div>
                                    <!-- [ Main Content ] end -->
                                    <div class="row">
                                        <!-- [ static-layout ] start -->
                                        <div class="col-sm-12">
                                            <div class="card">
                                                <div class="card-header">
                                                    <div class="row">
                                                        <div class="col-8">
                                                        <h5>Tabel Data Absensi Tanggal <?=formatTanggal(date('Y-m-d'));?></h5>
                                                        </div>
                                                        
                                                    </div>
                                                    
                                                </div>
                                                <div class="card-body table-border-style">
                                                    <div class="table-responsive">
                                                        <table id="example" class="table table-striped table-hover">
                                                            <thead>
                                                                <tr>
                                                                    <th>#</th>
                                                                    <th>Nomor Finger</th>
                                                                    <th>NIP</th>
                                                                    <th>Nama Pegawai</th>
                                                                    <th>Jabatan</th>
                                                                    <th>Jam Masuk</th>
                                                                    <th>Status</th>
                                                                    <th>Jam Pulang</th>
                                                                </tr>
                                                            </thead>
                                                            <tbody>
                                                                <?php 
                                                                $no=0;
                                                                $tgl = date('Y-m-d');
                                                                foreach ($getAbsensi as $data) {  
                                                                $no++;
                                                                $induk =$data['nomor_absensi'];
                                                                $id =$data['id_ptk'];
                                                                ?>
                                                                <tr>
                                                                    <td><?= $no ?></td>
                                                                    <td><?= $data['nomor_absensi'] ?></td>
                                                                    <td><?= $data['nip'] ?></td>
                                                                    <td><?= $data['nama_ptk'] ?></td>
                                                                    <td><?= $data['nama_jenis_ptk'] ?></td>
                                                                    <td><?= jammasuk($id,$tgl) ?></td>
                                                                    <td><?= sts_absen($id,$tgl) ?></td>
                                                                    <td><?= jampulang($id,$tgl) ?></td>
                                                                    
                                                                </tr>    
                                                            <?php } ?>
                                                            </tbody>
                                                        </table>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <!-- [ static-layout ] end -->
                                    </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>