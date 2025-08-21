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
                            <div class="col-sm-12">
                                <div class="card">
                                    <div class="card-header">
                                        <h5>Filter Data</h5>
                                    </div>
                                    <form method="post" action="<?= base_url('Lembur/report'); ?>">
                                        <div class="card-body table-border-style">
                                            <div class="row">
                                                <div class="col-3">
                                                    Dari <input type="date" class="form-control" name="tgl1" required>
                                                </div>
                                                <div class="col-3">
                                                   Sampai <input type="date" class="form-control" name="tgl2" required>
                                                </div>
                                                
                                                <div class="col-2">
                                                    <button type="submit" class="btn btn-danger">Cari Data</button>
                                                </div>
                                            </div>
                                        </div>
                                    </form>
                                </div>
                            </div>
                        </div>
                        
                        <div class="row">
                            <div class="col-sm-12">
                                <div class="card">
                                    <div class="card-header">
                                        <div class="row">
                                            <div class="col-10">
                                                <h5>Tabel Data Lembur Tanggal <?= date('d-m-Y', strtotime($getTanggal1)); ?> s/d <?= date('d-m-Y', strtotime($getTanggal2)); ?></h5>
                                            </div>
                                            <div class="col-2">
                                                <form class="was-validated" method="post" action="<?= base_url('Export/lembur'); ?>">
                                                    <input type="hidden" name="tgl1" value="<?=$getTanggal1;?>">
                                                    <input type="hidden" name="tgl2" value="<?=$getTanggal2;?>">
                                                    <button class="btn btn-success btn-sm" type="submit"><i class="feather icon-external-link"></i> Export</button>
                                                </form>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="card-body table-border-style">
                                        <div class="table-responsive">
                                        <table id="example" class="table table-striped table-hover">
    <thead>
        <tr>
            <th>#</th>
            <th>Nama Pegawai</th>
            <th>Total Jam Lembur</th>
        </tr>
    </thead>
    <tbody>
    <?php 
        $no = 0;
        $totalJamLemburKeseluruhan = 0;  // Inisialisasi total jam lembur keseluruhan
        $pegawaiJamLembur = [];  // Menyimpan total jam lembur per pegawai

        foreach ($getLembur as $data) {
            $no++;

            // Menghitung total jam lembur dan mengurangi 1 jam
            $jam1 = strtotime($data['jam1']);
            $jam2 = strtotime($data['jam2']);
            $selisih = $jam2 - $jam1;
            $jam = floor($selisih / (60 * 60));

            // Mengurangi 1 jam dari setiap pengajuan lembur
            $jam -= 1;

            // Menyimpan total jam lembur per pegawai
            if (!isset($pegawaiJamLembur[$data['nama_ptk']])) {
                $pegawaiJamLembur[$data['nama_ptk']] = 0;
            }

            $pegawaiJamLembur[$data['nama_ptk']] += $jam;  // Menambahkan jam lembur untuk pegawai tersebut
        }
        
        // Menampilkan hasil akumulasi jam lembur per pegawai
        foreach ($pegawaiJamLembur as $pegawai => $totalJam) {
            $totalJamLemburKeseluruhan += $totalJam;
    ?>
        <tr>
            <td><?= $no ?></td>
            <td><?= $pegawai ?></td>
            <td><?= $totalJam; ?> jam</td> <!-- Menampilkan total jam lembur yang sudah dikurangi per pegawai -->
        </tr>    
    <?php } ?>
    </tbody>
</table>

<!-- Menampilkan total jam lembur keseluruhan -->
<div class="total-jam">
    <strong>Total Jam Lembur Keseluruhan: <?= $totalJamLemburKeseluruhan ?> jam</strong>
</div>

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
