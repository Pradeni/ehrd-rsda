<!-- [ Main Content ] start --> 
<div class="pcoded-main-container">
        <div class="pcoded-wrapper container">
            <div class="pcoded-content">
                <div class="pcoded-inner-content">
                    <div class="main-body">
                        <div class="page-wrapper">
                            <div class="page-header">
                                <div class="page-block">
                                    <div class="row align-items-center">
                                        <div class="col-md-12">

                                            <div class="page-header-title">
                                                <h5 class="m-b-10"><?=$title;?></h5>
                                            </div>
                                            <ul class="breadcrumb">
                                                <li class="breadcrumb-item"><a href="<?= base_url('Home'); ?>"><i class="feather icon-home"></i></a></li>
                                                <li class="breadcrumb-item"><a href="<?= base_url($nav1); ?>"><?=$nav1;?></a></li>
                                            </ul>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <!-- [ Main Content ] start -->
                            <div class="row">
                                <div class="col-sm-6">
                                    <div class="card support-bar overflow-hidden">
                                        <div class="card-body pb-0" style="height: 200px;">
                                            
                                            <h1 class="m-0"><?= sts_absen(session()->get('id_user'),date('Y-m-d')) ?></h1>
                                            <span class="text-c-blue"><?= hari_ini() ?>, <?= date('d F Y') ?></span>
                                            
                                        </div>
                                        
                                        <div class="card-footer bg-primary text-white">
                                            <div class="row text-center">
                                                
                                                <div class="col">
                                                    <h4 class="m-0 text-white"><?= jammasuk(session()->get('id_user'),date('Y-m-d')) ?></h4>
                                                    <span>Masuk</span>
                                                </div>
                                                <div class="col">
                                                    <h4 class="m-0 text-white"><?= jampulang(session()->get('id_user'),date('Y-m-d')) ?></h4>
                                                    <span>Pulang</span>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    
                                    <div class="card">
                                        <div class="card-body">
                                            <div class="row align-items-center">
                                                <div class="col-8">
                                                    <?php 
                                                    $sisa =  sisacuti(session()->get('id_user'),date('Y'));
                                                    if($sisa==99){
                                                        $sisatampil = "-";
                                                    }else{
                                                        $sisatampil = $sisa;
                                                    }
                                                    ?>
                                                    <h4 class="text-primary"><?=$sisatampil;?></h4>
                                                    <h6 class="text-muted m-b-0">Sisa Cuti</h6>
                                                </div>
                                                <div class="col-4 text-right">
                                                    <i class="feather icon-user-x f-28"></i>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="card-footer bg-primary">
                                            <div class="row align-items-center">
                                                <div class="col-9">
                                                    <?php 
                                                    $db = \Config\Database::connect();
                                                    $query_cuti = $db->query("SELECT jml_cuti FROM t_setting_aplikasi");
                                                    $row_cuti = $query_cuti->getRow();
                                                    $jml_batascuti = $row_cuti->jml_cuti;
                                                    if($jml_batascuti>0){
                                                        $cuti = $jml_batascuti;
                                                    }else{
                                                        //jumlah maksimal cuti per karyawan
                                                        $id_ptk = session()->get('id_user');
                                                        $query_kary = $db->query("SELECT batas_cuti FROM t_ptk where id_ptk='$id_ptk'");
                                                        $row_kary = $query_kary->getRow();
                                                        $cuti = $row_kary->batas_cuti;
                                                      
                                                    }

                                                    if($sisa==99){
                                                        $pres_sisa = 100;
                                                    }else{
                                                        if($cuti==0){
                                                            $pres_sisa = 100;
                                                        }else{
                                                            $pres_sisa = ($sisa/$cuti)*100;
                                                        }
                                                    }

                                                    ?> 
                                                    <p class="text-white m-b-0"><?=round($pres_sisa);?>%</p>
                                                </div>
                                                <div class="col-3 text-right">
                                                    <i class="feather icon-trending-down text-white f-16"></i>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                  
                                    <div class="card">
                                        <div class="card-body">
                                            <div class="row align-items-center">
                                                <div class="col-8">
                                                <?php 
                                                $id_ptk = session()->get('id_user');

                                                $query_kontrak = $db->query("SELECT * FROM kontrak where id_ptk ='$id_ptk' ");
                                                $row_kontrak = $query_kontrak->getRow();
                                                $jml_kontrak = $query_kontrak->getNumRows();

                                                if($jml_kontrak>0){
                                                    $mulai_kontrak = $row_kontrak->mulai_kontrak;
                                                    $akhir_kontrak = $row_kontrak->akhir_kontrak;
                                                    $tgl1 = formatTanggal($mulai_kontrak);
                                                    $tgl2 = formatTanggal($akhir_kontrak);
                                                }else{
                                                    $mulai_kontrak = '';
                                                    $akhir_kontrak = '';
                                                    $tgl1 ="";
                                                    $tgl2 = "";
                                                }

                                                
                                                ?>
                                                    <h5 class="text-primary"><?= $tgl1.' s/d '.$tgl2 ?></h5>
                                                    <h6 class="text-muted m-b-0">Kontrak Kerja Aktif</h6>
                                                </div>
                                                <div class="col-4 text-right">
                                                    <i class="feather icon-user-check f-28"></i>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="card-footer bg-primary">
                                            <div class="row align-items-center">
                                                <div class="col-9">
                                                    <a href="<?= base_url('Kontrakhistory'); ?>">
                                                    <p class="text-white m-b-0">History</p>
                                                    </a>
                                                </div>
                                                
                                            </div>
                                        </div>
                                    </div>
                                    
                                </div>
                                <div class="col-sm-6">
                                    <div class="card">
                                        <div class="card-header">
                                            <h5>Jumlah Data Absensi Bulan <?= bulan(date('m'))?> <?= date('Y')?></h5>
                                        </div>
                                        <div class="card-body">
                                            <div id="pie-chart-2" style="width:100%"></div>
                                        </div>
                                    </div>

                                    <div class="card text-white bg-primary ">
                                        <div class="card-header">TOTAL GAJI <?= bulan(date('m')) ?> <?=date('Y') ?></div>
                                            <div class="card-body">
                                            <?php if(approvegaji(session()->get('id_user'),date('m'),date('Y'))>0) {?>
                                                <h5 class="card-title text-white"><?= rupiah(gaji(session()->get('id_user'),date('m'),date('Y'))) ?></h5>
                                                <p class="card-text">Jika terdapat ketidak sesuaian, segera konfermasi ke Bendahara.</p>
                                                <a href="<?= base_url('Saldo'); ?>">
                                                    <button class="btn  btn-warning" type="submit"><i class="feather mr-2 icon-check-circle"></i> Wa Ibu ....</button>
                                                </a>
                                            <?php }else{ ?>
                                                <h5 class="card-title text-white">Masih dalam proses verifikasi</h5>
                                            <?php } ?>
                                            </div>
                                            
                                        </div>
                                    </div>
                                    
                                </div>


                            </div>
                            <!-- [ Main Content ] end -->
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- [ Main Content ] end -->