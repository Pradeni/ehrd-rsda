<!-- Tambahkan CSS DataTables -->
<link rel="stylesheet" href="https://cdn.datatables.net/1.13.6/css/jquery.dataTables.min.css">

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
                                                    <input type="date" name="tgl_awal" class="form-control" value="<?= $getTanggal1 ?? date('Y-m-d'); ?>" required>
                                                </div>
                                                <div class="col-3">
                                                    <input type="date" name="tgl_akhir" class="form-control" value="<?= $getTanggal2 ?? date('Y-m-d'); ?>" required>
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
                            <!-- Cuti Disetujui -->
                            <div class="col-sm-12">
                                <div class="card">
                                    <div class="card-header">
                                        <h5>Data Cuti Disetujui <?= date('d-m-Y', strtotime($getTanggal1)) ?> s.d <?= date('d-m-Y', strtotime($getTanggal2)) ?></h5>
                                        <button id="exportExcelDisetujui" class="btn btn-success btn-sm float-right">Export Excel</button>
                                    </div>
                                    <div class="card-body">
                                        <div class="table-responsive">
                                            <table id="cutiDisetujuiTable" class="table table-striped table-hover">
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
                                                        <th>Status Approve</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <?php 
                                                    $no = 0;
                                                    if (!empty($getCutiDisetujui)) {
                                                        foreach ($getCutiDisetujui as $data) {  
                                                            $no++;
                                                    ?>
                                                    <tr>
                                                        <td><?= $no ?></td>
                                                        <td><?= $data['nip'] ?></td>
                                                        <td><?= $data['nama_ptk']; ?></td>
                                                        <td><?= $data['nama_jenis_ptk']; ?></td>
                                                        <td><?= $data['jml_cuti']; ?> hari</td>
                                                        <td><?= date('d-m-Y', strtotime($data['tgl_cuti'])); ?></td>
                                                        <td><?= date('d-m-Y', strtotime($data['tgl_akhircuti'])); ?></td>
                                                        <td><?= $data['alasan']; ?></td>
                                                        <td>
                                                          <?php if($data['sts_approve']==2){ ?>
                                                              <span class="badge badge-pill badge-success"><?= sts_cuti($data['sts_approve']) ?></span>
                                                          <?php }elseif($data['sts_approve']==1){ ?>
                                                              <span class="badge badge-pill badge-warning"><?= sts_cuti($data['sts_approve']) ?></span>
                                                          <?php }else{ ?>
                                                              <span class="badge badge-pill badge-danger"><?= sts_cuti($data['sts_approve']) ?></span>
                                                          <?php } ?>
                                                        </td>
                                                    </tr>
                                                    <?php 
                                                        }
                                                    } else {
                                                        echo "<tr><td colspan='8' class='text-center'>Tidak ada data cuti</td></tr>";
                                                    } 
                                                    ?>
                                                </tbody>
                                            </table> 
                                        </div>
                                    </div>
                                </div>
                            </div>
                        
                            <!-- Cuti Ditolak -->
                            <div class="col-sm-12">
                                <div class="card">
                                    <div class="card-header">
                                        <h5>Data Cuti Ditolak <?= date('d-m-Y', strtotime($getTanggal1)) ?> s.d <?= date('d-m-Y', strtotime($getTanggal2)) ?></h5>
                                        <button id="exportExcelDitolak" class="btn btn-danger btn-sm float-right">Export Excel</button>
                                    </div>
                                    <div class="card-body">
                                        <div class="table-responsive">
                                            <table id="cutiDitolakTable" class="table table-striped table-hover">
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
                                                        <th>Status Approve</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <?php 
                                                    $no = 0;
                                                    if (!empty($getCutiDitolak)) {
                                                        foreach ($getCutiDitolak as $data) {  
                                                            $no++;
                                                    ?>
                                                    <tr>
                                                        <td><?= $no ?></td>
                                                        <td><?= $data['nip'] ?></td>
                                                        <td><?= $data['nama_ptk']; ?></td>
                                                        <td><?= $data['nama_jenis_ptk']; ?></td>
                                                        <td><?= $data['jml_cuti']; ?> hari</td>
                                                        <td><?= date('d-m-Y', strtotime($data['tgl_cuti'])); ?></td>
                                                        <td><?= date('d-m-Y', strtotime($data['tgl_akhircuti'])); ?></td>
                                                        <td><?= $data['alasan']; ?></td>
                                                        <td>
                                                          <?php if($data['sts_approve']==2){ ?>
                                                              <span class="badge badge-pill badge-success"><?= sts_cuti($data['sts_approve']) ?></span>
                                                          <?php }elseif($data['sts_approve']==1){ ?>
                                                              <span class="badge badge-pill badge-warning"><?= sts_cuti($data['sts_approve']) ?></span>
                                                          <?php }else{ ?>
                                                              <span class="badge badge-pill badge-danger"><?= sts_cuti($data['sts_approve']) ?></span>
                                                          <?php } ?>
                                                        </td>
                                                    </tr>
                                                    <?php 
                                                        }
                                                    } else {
                                                        echo "<tr><td colspan='8' class='text-center'>Tidak ada data cuti</td></tr>";
                                                    } 
                                                    ?>
                                                </tbody>
                                            </table> 
                                        </div>
                                    </div>
                                </div>
                            </div>
                        
                            <!-- Cuti Menunggu Persetujuan -->
                            <div class="col-sm-12">
                                <div class="card">
                                    <div class="card-header">
                                        <h5>Data Cuti Menunggu Persetujuan <?= date('d-m-Y', strtotime($getTanggal1)) ?> s.d <?= date('d-m-Y', strtotime($getTanggal2)) ?></h5>
                                        <button id="exportExcelMenunggu" class="btn btn-warning btn-sm float-right">Export Excel</button>
                                    </div>
                                    <div class="card-body">
                                        <div class="table-responsive">
                                            <table id="cutiMenungguTable" class="table table-striped table-hover">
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
                                                        <th>Status Approve</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <?php 
                                                    $no = 0;
                                                    if (!empty($getCutiMenunggu)) {
                                                        foreach ($getCutiMenunggu as $data) {  
                                                            $no++;
                                                    ?>
                                                    <tr>
                                                        <td><?= $no ?></td>
                                                        <td><?= $data['nip'] ?></td>
                                                        <td><?= $data['nama_ptk']; ?></td>
                                                        <td><?= $data['nama_jenis_ptk']; ?></td>
                                                        <td><?= $data['jml_cuti']; ?> hari</td>
                                                        <td><?= date('d-m-Y', strtotime($data['tgl_cuti'])); ?></td>
                                                        <td><?= date('d-m-Y', strtotime($data['tgl_akhircuti'])); ?></td>
                                                        <td><?= $data['alasan']; ?></td>
                                                        <td>
                                                          <?php if($data['sts_approve']==2){ ?>
                                                              <span class="badge badge-pill badge-success"><?= sts_cuti($data['sts_approve']) ?></span>
                                                          <?php }elseif($data['sts_approve']==1){ ?>
                                                              <span class="badge badge-pill badge-warning"><?= sts_cuti($data['sts_approve']) ?></span>
                                                          <?php }else{ ?>
                                                              <span class="badge badge-pill badge-danger"><?= sts_cuti($data['sts_approve']) ?></span>
                                                          <?php } ?>
                                                        </td>
                                                    </tr>
                                                    <?php 
                                                        }
                                                    } else {
                                                        echo "<tr><td colspan='8' class='text-center'>Tidak ada data cuti</td></tr>";
                                                    } 
                                                    ?>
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
<!-- [ Main Content ] end -->

<!-- DataTables CSS -->
<link rel="stylesheet" href="https://cdn.datatables.net/1.13.7/css/jquery.dataTables.min.css">
<link rel="stylesheet" href="https://cdn.datatables.net/buttons/2.4.2/css/buttons.dataTables.min.css">

<!-- jQuery dan DataTables JS -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://cdn.datatables.net/1.13.7/js/jquery.dataTables.min.js"></script>
<script src="https://cdn.datatables.net/buttons/2.4.2/js/dataTables.buttons.min.js"></script>
<script src="https://cdn.datatables.net/buttons/2.4.2/js/buttons.html5.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jszip/3.10.1/jszip.min.js"></script>

<script>
$(document).ready(function() {
    // Inisialisasi DataTable untuk masing-masing tabel
    var tableDisetujui = $('#cutiDisetujuiTable').DataTable({
        "paging": true,
        "searching": true,
        "lengthChange": true,
        "ordering": true,
        "info": true,
        "pageLength": 10,
        "dom": 'Bfrtip',
        "buttons": [
            {
                extend: 'excelHtml5',
                text: 'Export Excel',
                title: 'Laporan Cuti Disetujui'
            }
        ]
    });

    var tableDitolak = $('#cutiDitolakTable').DataTable({
        "paging": true,
        "searching": true,
        "lengthChange": true,
        "ordering": true,
        "info": true,
        "pageLength": 10,
        "dom": 'Bfrtip',
        "buttons": [
            {
                extend: 'excelHtml5',
                text: 'Export Excel',
                title: 'Laporan Cuti Ditolak'
            }
        ]
    });

    var tableMenunggu = $('#cutiMenungguTable').DataTable({
        "paging": true,
        "searching": true,
        "lengthChange": true,
        "ordering": true,
        "info": true,
        "pageLength": 10,
        "dom": 'Bfrtip',
        "buttons": [
            {
                extend: 'excelHtml5',
                text: 'Export Excel',
                title: 'Laporan Cuti Menunggu'
            }
        ]
    });

    // Tombol export untuk masing-masing tabel
    $('#exportExcelDisetujui').on('click', function() {
        tableDisetujui.button('.buttons-excel').trigger();
    });

    $('#exportExcelDitolak').on('click', function() {
        tableDitolak.button('.buttons-excel').trigger();
    });

    $('#exportExcelMenunggu').on('click', function() {
        tableMenunggu.button('.buttons-excel').trigger();
    });
});
</script>