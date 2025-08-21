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
                                                <li class="breadcrumb-item"><a href="#!">Lembur</a></li>
                                                <li class="breadcrumb-item"><a href="<?= base_url('User'); ?>"><?=$nav;?></a></li>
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
                                            <div class="row">
                                                <div class="col-10">
                                                <h5>Daftar Pengajuan Lembur</h5>
                                                </div>
                                                
                                            </div>                    
                                        </div>
                                        <div class="card-body table-border-style">
                                        <div class="table-responsive">
                                            <table class="table table-hover">
                                                <thead>
                                                    <tr>
                                                        <th>#</th>
                                                        <th>Tanggal Pengajuan</th>
                                                        <th>NIP</th>
                                                        <th>Nama Pegawai</th>
                                                        <th>Jam</th>
                                                        <th>Jenis Kerja</th>
                                                        <th>Alasan</th>
                                                        <th>Status</th>
                                                        <th>Foto</th>
                                                        <th>Approve Line</th>
                                                        <th>Approve</th>
                                                        <th>Ditolak</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <?php $no = 0; ?>
                                                    <?php foreach ($getLembur as $data): ?>
                                                        <?php $no++; ?>
                                                        <?php $id = $data['id_ajuan']; ?>
                                                        <tr>
                                                            <td><?= $no; ?></td>
                                                            <td><?= formatTanggal($data['tgl_pengajuan']); ?></td>
                                                            <td><?= $data['nip']; ?></td>
                                                            <td><?= $data['nama_ptk']; ?></td>
                                                            <td><?=$data['jam1'];?> - <?=$data['jam2'];?></td>
                                                            <td><?= $data['nama_jenis_ptk']; ?></td>
                                                            <td><?= $data['alasan']; ?></td>
                                                            <td>
                                                                <?php if ($data['sts_ajuan'] == 1): ?>
                                                                    <span class="badge badge-pill badge-info"><?= stsajuan($data['sts_ajuan']); ?></span>
                                                                <?php elseif ($data['sts_ajuan'] == 2): ?>
                                                                    <span class="badge badge-pill badge-success"><?= stsajuan($data['sts_ajuan']); ?></span>
                                                                <?php elseif ($data['sts_ajuan'] == 3): ?>
                                                                    <span class="badge badge-pill badge-danger"><?= stsajuan($data['sts_ajuan']); ?></span>
                                                                <?php endif; ?>
                                                            </td>
                                                            <td>
                                                                <?php if (!empty($data['file'])): ?>
                                                                    <button type="button" class="btn btn-success btn-rounded btn-icon" data-toggle="modal" data-target="#eyeModal<?= $id; ?>">
                                                                        <i class="feather icon-eye"></i>
                                                                    </button>
                                                                <?php else: ?>
                                                                    <button type="button" class="btn btn-warning btn-rounded btn-icon">
                                                                        <i class="feather icon-image"></i>
                                                                    </button>
                                                                <?php endif; ?>
                                                            </td>
                                                            <td><?= date('d-m-Y H:i:s', strtotime($data['tgl_approve_line'])); ?></td>
                                                            <td align="center">
                                                                <button class="btn btn-success btn-sm" data-toggle="modal" data-target="#approveModal<?= $id; ?>">
                                                                    <i class="feather icon-check-square"></i>
                                                                </button>
                                                            </td>
                                                            <td align="center">
                                                                <button class="btn btn-danger btn-sm" data-toggle="modal" data-target="#rejectModal<?= $id; ?>">
                                                                    <i class="feather icon-x-square"></i>
                                                                </button>
                                                            </td>
                                                        </tr>

                                                        <!-- Eye Modal -->
                                                        <div id="eyeModal<?= $id; ?>" class="modal fade" tabindex="-1" role="dialog" aria-labelledby="eyeModalLabel<?= $id; ?>" aria-hidden="true">
                                                            <div class="modal-dialog modal-lg" role="document">
                                                                <div class="modal-content">
                                                                    <div class="modal-header">
                                                                        <h5 class="modal-title" id="eyeModalLabel<?= $id; ?>">Lihat Foto</h5>
                                                                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                                                                            <span aria-hidden="true">&times;</span>
                                                                        </button>
                                                                    </div>
                                                                    <div class="modal-body">
                                                                        <center>
                                                                            <img src="<?= base_url('/file/' . $data['file']); ?>" class="img-fluid img-thumbnail" alt="Foto Lembur">
                                                                        </center>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>

                                                        <!-- Approve Modal -->
                                                        <div id="approveModal<?= $id; ?>" class="modal fade" tabindex="-1" role="dialog" aria-labelledby="approveLabel<?= $id; ?>" aria-hidden="true">
                                                            <div class="modal-dialog" role="document">
                                                                <div class="modal-content">
                                                                    <div class="modal-header">
                                                                        <h5 class="modal-title" id="approveLabel<?= $id; ?>">Konfirmasi Approve</h5>
                                                                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                                                                            <span aria-hidden="true">&times;</span>
                                                                        </button>
                                                                    </div>
                                                                    <form method="post" action="<?= base_url('Pengajuanlembur/approve'); ?>">
                                                                        <div class="modal-body">
                                                                            Apakah Anda yakin ingin menyetujui pengajuan lembur ini?
                                                                            <input type="hidden" name="id" value="<?= $id; ?>">
                                                                            <input type="hidden" name="sts" value="2">
                                                                        </div>
                                                                        <div class="modal-footer">
                                                                            <button type="button" class="btn btn-secondary" data-dismiss="modal">Batal</button>
                                                                            <button type="submit" class="btn btn-success">Setujui</button>
                                                                        </div>
                                                                    </form>
                                                                </div>
                                                            </div>
                                                        </div>

                                                        <!-- Reject Modal -->
                                                        <div id="rejectModal<?= $id; ?>" class="modal fade" tabindex="-1" role="dialog" aria-labelledby="rejectLabel<?= $id; ?>" aria-hidden="true">
                                                            <div class="modal-dialog" role="document">
                                                                <div class="modal-content">
                                                                    <div class="modal-header">
                                                                        <h5 class="modal-title" id="rejectLabel<?= $id; ?>">Konfirmasi Reject</h5>
                                                                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                                                                            <span aria-hidden="true">&times;</span>
                                                                        </button>
                                                                    </div>
                                                                    <form method="post" action="<?= base_url('Pengajuanlembur/reject'); ?>">
                                                                        <div class="modal-body">
                                                                            Apakah Anda yakin ingin menolak pengajuan lembur ini?
                                                                            <input type="hidden" name="id" value="<?= $id; ?>">
                                                                            <input type="hidden" name="sts" value="3">
                                                                        </div>
                                                                        <div class="modal-footer">
                                                                            <button type="button" class="btn btn-secondary" data-dismiss="modal">Batal</button>
                                                                            <button type="submit" class="btn btn-danger">Tolak</button>
                                                                        </div>
                                                                    </form>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    <?php endforeach; ?>
                                                </tbody>
                                            </table>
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

    <?php 
    foreach ($getLembur as $data) {  
    $id =$data['id_ajuan'];                                                    
     ?>
    <div id="eye<?=$id;?>" class="modal fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel" aria-hidden="true">
      <div class="modal-dialog">
        <div class="modal-content modal-lg">
            <div class="modal-body">
              
                <center>
                <img src="<?=base_url()?>/file/<?=$data['file'];?>" class="img-responsive">
                </center>
              
            </div>
        </div>
      </div>
    </div>
    <?php } ?>