<?php
// View: History Pengajuan Shift
?>
<div class="pcoded-main-container">
    <div class="pcoded-wrapper">
        <div class="pcoded-content">
            <div class="pcoded-inner-content">
                <div class="main-body">
                    <div class="page-wrapper">
                        <div class="page-header">
                            <div class="page-block">
                                <div class="row align-items-center">
                                    <div class="col-md-12">
                                        <div class="page-header-title">
                                            <h5 class="m-b-10">History Pengajuan Shift</h5>
                                        </div>
                                        <ul class="breadcrumb">
                                            <li class="breadcrumb-item"><a href="<?= base_url('Home'); ?>"><i class="feather icon-home"></i></a></li>
                                            <li class="breadcrumb-item">Pertukaran Shift</li>
                                            <li class="breadcrumb-item active">History Pengajuan Shift</li>
                                        </ul>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-sm-12">
                                <div class="card">
                                    <div class="card-body">
                                        <h4 class="card-title">Daftar Pengajuan Shift</h4>
                                        <table class="table table-bordered">
                                            <thead>
                                                <tr>
                                                    <th>No</th>
                                                    <th>Tanggal Pengajuan</th>
                                                    <th>Shift</th>
                                                    <th>Alasan</th>
                                                    <th>Status</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <?php $no = 1; foreach ($historyPengajuan as $row) { ?>
                                                    <tr>
                                                        <td><?= $no++; ?></td>
                                                        <td><?= date('d-m-Y', strtotime($row['tgl_pengajuan'])); ?></td>
                                                        <td><?= $row['nm_shift']; ?></td>
                                                        <td><?= $row['alasan']; ?></td>
                                                        <td>
                                                            <?php if ($row['status'] == 1) {
                                                                echo '<span class="badge badge-warning">Menunggu</span>';
                                                            } elseif ($row['status'] == 2) {
                                                                echo '<span class="badge badge-success">Disetujui</span>';
                                                            } else {
                                                                echo '<span class="badge badge-danger">Ditolak</span>';
                                                            } ?>
                                                        </td>
                                                    </tr>
                                                <?php } ?>
                                            </tbody>
                                        </table>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
