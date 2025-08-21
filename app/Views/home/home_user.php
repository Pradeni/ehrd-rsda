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

                                        <div class="d-flex align-items-center">
    <img src="<?= base_url('image/' . foto(session()->get('id_user'))) ?>" alt="Foto Profil" class="rounded-circle" width="50" height="50">
    
    <div class="ms-3">
        <h5 class="m-0"><?= session()->get('nama_user'); ?></h5>
        <small><?= session()->get('jabatan_user'); ?></small>
    </div>
</div>

                                    </div>
                                </div>
                            </div>
                            <!-- [ Main Content ] start -->
                            <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">

                                    <div class="row">
                                        <!-- Status Absen -->
                                        <div class="col-12 col-md-6 mb-3">
                                            <div class="card support-bar overflow-hidden position-relative" style="border-radius: 15px; box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);">
                                                <div class="card-body d-flex flex-column align-items-center justify-content-center" style="height: 180px;">
                                                    <h1 class="m-0"><?= sts_absen(session()->get('id_user'), date('Y-m-d')) ?></h1>
                                                </div>
                                                <div class="text-center text-white fw-bold py-2" style="background-color: #28a745; border-radius: 0 0 15px 15px;">
                                                    <?= hari_ini() ?>, <?= date('d F Y') ?>
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Wrapper untuk Jam Masuk & Pulang -->
                                        <div class="col-12 col-md-6">
                                            <div class="row">
                                                <!-- Jam Masuk -->
                                                <div class="col-6 mb-3">
                                                    <div class="card support-bar overflow-hidden position-relative" style="border-radius: 15px; box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);">
                                                        <div class="card-body d-flex flex-column align-items-center justify-content-center" style="height: 120px;">
                                                            <h4 class="m-0"><?= jammasuk(session()->get('id_user'), date('Y-m-d')) ?></h4>
                                                        </div>
                                                        <div class="text-center text-white fw-bold py-2" style="background-color: #007bff; border-radius: 0 0 15px 15px;">
                                                            Masuk
                                                        </div>
                                                    </div>
                                                </div>

                                                <!-- Jam Pulang -->
                                                <div class="col-6 mb-3">
                                                    <div class="card support-bar overflow-hidden position-relative" style="border-radius: 15px; box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);">
                                                        <div class="card-body d-flex flex-column align-items-center justify-content-center" style="height: 120px;">
                                                            <h4 class="m-0"><?= jampulang(session()->get('id_user'), date('Y-m-d')) ?></h4>
                                                        </div>
                                                        <div class="text-center text-white fw-bold py-2" style="background-color: #dc3545; border-radius: 0 0 15px 15px;">
                                                            Pulang
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                                                        
                                    <div class="col-md-4 col-6 mb-3">
                                        <div class="card shadow-sm border-0 rounded-3 text-center">
                                            <div class="card-body d-flex flex-column justify-content-center" style="height: 100px;">
                                                <?php 
                                                $sisa = sisacuti(session()->get('id_user'), date('Y'));
                                                $sisatampil = ($sisa == 99) ? "-" : $sisa;
                                                ?>
                                                <h3 class="text-primary fw-bold m-0"><?= $sisatampil; ?></h3>
                                                <span class="text-muted small">Sisa Cuti</span>
                                            </div>
                                            <div class="card-footer bg-primary text-white fw-bold rounded-bottom py-2">
                                                <?php 
                                                $db = \Config\Database::connect();
                                                $query_cuti = $db->query("SELECT jml_cuti FROM t_setting_aplikasi");
                                                $row_cuti = $query_cuti->getRow();
                                                $jml_batascuti = $row_cuti->jml_cuti ?? 0;

                                                $id_ptk = session()->get('id_user');
                                                $query_kary = $db->query("SELECT batas_cuti FROM t_ptk WHERE id_ptk='$id_ptk'");
                                                $row_kary = $query_kary->getRow();
                                                $cuti = $row_kary->batas_cuti ?? $jml_batascuti;

                                                $pres_sisa = ($sisa == 99 || $cuti == 0) ? 100 : round(($sisa / $cuti) * 100);
                                                ?>
                                                <span><?= $pres_sisa; ?>%</span>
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