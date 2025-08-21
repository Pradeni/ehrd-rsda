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
                                            <h5 class="m-b-10">Laporan Cuti Pertanggal</h5>
                                        </div>
                                        <ul class="breadcrumb">
                                            <li class="breadcrumb-item"><a href="<?= base_url('Home'); ?>"><i class="feather icon-home"></i></a></li>
                                            <li class="breadcrumb-item"><a href="#"> Cuti</a></li>
                                            <li class="breadcrumb-item"><a href="#">Laporan Cuti Pertanggal</a></li>
                                        </ul>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <!-- [ breadcrumb ] end -->
                        <!-- [ Filter Form ] start -->
                        <div class="row">
                            <div class="col-sm-12">
                                <div class="card">
                                    <div class="card-header">
                                        <h5>Filter Data</h5>
                                    </div>
                                    <form method="post" action="<?= base_url('Cuti/reportpertanggal'); ?>">
                                        <div class="card-body">
                                            <div class="row">
                                                <div class="col-3">
                                                    <input type="date" name="tgl_awal" class="form-control" required>
                                                </div>
                                                <div class="col-3">
                                                    <input type="date" name="tgl_akhir" class="form-control" required>
                                                </div>
                                                <div class="col-2">
                                                    <button type="submit" class="btn btn-danger">Lihat Data</button>
                                                </div>
                                            </div>
                                        </div>
                                    </form>
                                </div>
                            </div>
                        </div>
                        <!-- [ Filter Form ] end -->
                        <!-- [ Report Table ] start -->
                        <div class="row">
                            <div class="col-sm-12">
                                <div class="card">
                                    <div class="card-header">
                                        <h5>Tabel Data Cuti</h5>
                                    </div>
                                    <div class="card-body">
                                        <div class="table-responsive">
                                            <table class="table table-striped table-hover">
                                                <thead>
                                                    <tr>
                                                        <th>#</th>
                                                        <th>NIP</th>
                                                        <th>Nama Pegawai</th>
                                                        <th>Jabatan</th>
                                                        <th>Jumlah Hari</th>
                                                        <th>Tanggal Awal</th>
                                                        <th>Tanggal Akhir</th>
                                                        <th>Alasan</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <?php 
                                                    $no = 0;
                                                    foreach ($getCuti as $data) {  
                                                        $no++;
                                                    ?>
                                                    <tr>
                                                        <td><?= $no ?></td>
                                                        <td><?= $data['nip'] ?></td>
                                                        <td><?= $data['nama_ptk']; ?></td>
                                                        <td><?= $data['nama_jenis_ptk']; ?></td>
                                                        <td><?= $data['jml_cuti']; ?> hari</td>
                                                        <td><?= formatTanggal($data['tgl_cuti']); ?></td>
                                                        <td><?= formatTanggal($data['tgl_akhircuti']); ?></td>
                                                        <td><?= $data['alasan']; ?></td>
                                                    </tr>
                                                    <?php } ?>
                                                </tbody>
                                            </table> 
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <!-- [ Report Table ] end -->
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>