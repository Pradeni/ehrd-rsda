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
                                               
                                                <li class="breadcrumb-item"><a href="<?= base_url('User'); ?>"><?=$nav;?></a></li>
                                            </ul>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <!-- [ breadcrumb ] end -->
                            <!-- [ Main Content ] start -->
                            <div class="row">
                                <!-- [ static-layout ] start -->
                                <div class="col-sm-4">
                                    <div class="card">
                                        <div class="card-header">
                                            <div class="row">
                                                <div class="col-10">
                                                <h5>Pengajuan Lembur</h5>
                                                </div>
                                                
                                            </div>
                                            
                                        <?php if(session()->get('success')) : ?>
                                            <div class="alert alert-success alert-dismissible">
                                            <button type="button" class="close" data-dismiss="alert" aria-hidden="true">&times;</button>
                                            <center><h5><i class="icon fas fa-check"></i> Data sukses <strong><?= session()->getFlashdata('success'); ?></strong></h5></center> 
                                            </div>
                                        <?php endif; ?>

                                        <?php if(session()->get('error')) : ?>
                                            <div class="alert alert-danger alert-dismissible">
                                            <button type="button" class="close" data-dismiss="alert" aria-hidden="true">&times;</button>
                                            <center><h5><i class="icon fas fa-check"></i> Data gagal <strong><?= session()->getFlashdata('error'); ?></strong></h5></center> 
                                            </div>
                                        <?php endif; ?>
                                        </div>
                                        <div class="card-body table-border-style">
                                        <form class="was-validated" method="post" action="<?= base_url('Pengajuanlembur/add'); ?>" enctype="multipart/form-data">
                                            <div class="col-sm-12">
                                                <div class="form-group">
                                                    <label>Tanggal Pengajuan Lembur</label>
                                                    <input type="date" class="form-control" value="<?=date('Y-m-d');?>" name="tgl" required>
                                                </div>
                                            </div>
                                            <div class="col-sm-12">
                                                <div class="form-group">
                                                    <label>Jam</label>
                                                    <input type="time" class="form-control" name="jam1" required>
                                                    <input type="time" class="form-control" name="jam2" required>
                                                </div>
                                            </div>
                                            <div class="col-sm-12">
                                                <div class="form-group">
                                                    <label>Alasan</label>
                                                    <input type="text" class="form-control" name="alasan" required>
                                                </div>
                                                 
                                            </div>
                                            <div class="col-sm-12">
                                                <div class="form-group">
                                                    <label>Foto</label>
                                                    <div class="custom-file">
                                                        <input type="file" name="file" class="custom-file-input" id="fileInput" required>
                                                        <label class="custom-file-label">Pilih file...</label>
                                                    </div>
                                                </div>
                                            </div>
                                            <button type="submit" class="btn btn-danger">Save</button>
                                        </form>
                                        </div>
                                    </div>
                                   
                                </div>
                                <!-- [ static-layout ] end -->
                                <div class="col-sm-8">
                                    <div class="card">
                                        <div class="card-header">
                                            <div class="row">
                                                <div class="col-10">
                                                <h5>History Pengajuan Lembur</h5>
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
                                                            <th>Jam</th>
                                                            <th>Total Jam</th>
                                                            <th>Tgl Approve HRD</th>
                                                            <th>Tgl Approve Leader</th>
                                                            <th>Alasan</th>
                                                            <th>Status Approve HRD</th>
                                                            <th>Status Approve Leader</th>
                                                            <th>Aksi</th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <?php 
                                                        $no=0;
                                                        foreach ($getLembur as $data) {  
                                                            $id = $data['id_ajuan'];
                                                        $no++;
                                                        ?>
                                                        <tr>
                                                            <td><?=$no;?></td>
                                                            <td><?=formatTanggal($data['tgl_pengajuan']);?></td>
                                                            <td><?=$data['jam1'];?> - <?=$data['jam2'];?></td>
                                                            <td>
                                                            <?php 
                                                            $jam1 = strtotime($data['jam1']);
                                                            $jam2 = strtotime($data['jam2']);
                                                            $selisih = $jam2 - $jam1;

                                                            // Jika lembur melewati tengah malam
                                                            if ($selisih < 0) {
                                                                $selisih += 24 * 3600; // Tambahkan 24 jam (dalam detik)
                                                            }

                                                            // Konversi selisih ke jam dan menit
                                                            $totalJam = floor($selisih / 3600);
                                                            $totalMenit = floor(($selisih % 3600) / 60);

                                                            // Kurangi 1 jam dari total durasi
                                                            $totalJam -= 1;

                                                            // Tampilkan jam dan menit
                                                            echo $totalJam . " jam " . $totalMenit . " menit";
                                                            ?>
                                                        </td>

                                                            <td>
                                                                <?php 
                                                                if(empty($data['tgl_approve'])){
                                                                    echo "";
                                                                }else{
                                                                    echo date('d-m-Y H:i:s', strtotime($data['tgl_approve']));
                                                                }
                                                                ?>
                                                              
                                                            </td>
                                                            <td>
                                                                <?php 
                                                                if(empty($data['tgl_approve_line'])){
                                                                    echo "";
                                                                }else{
                                                                    echo date('d-m-Y H:i:s', strtotime($data['tgl_approve_line']));
                                                                }
                                                                ?>
                                                              
                                                            </td>
                                                            
                                                            <td><?=$data['alasan'];?></td>
                                                            <td>
                                                                <?php if($data['sts_ajuan']==1){ ?>
                                                                    <span class="badge badge-pill badge-info"><?= stsajuan($data['sts_ajuan']) ?></span>
                                                                <?php }elseif($data['sts_ajuan']==2){ ?>
                                                                    <span class="badge badge-pill badge-success"><?= stsajuan($data['sts_ajuan']) ?></span>
                                                                <?php }elseif($data['sts_ajuan']==3){ ?>
                                                                    <span class="badge badge-pill badge-danger"><?= stsajuan($data['sts_ajuan']) ?></span>
                                                                <?php } ?>
                                                            </td>
                                                            <td>
                                                                <?php if($data['sts_approve_manajer']==1){ ?>
                                                                    <span class="badge badge-pill badge-info"><?= stsajuan($data['sts_approve_manajer']) ?></span>
                                                                <?php }elseif($data['sts_approve_manajer']==2){ ?>
                                                                    <span class="badge badge-pill badge-success"><?= stsajuan($data['sts_approve_manajer']) ?></span>
                                                                <?php }elseif($data['sts_approve_manajer']==3){ ?>
                                                                    <span class="badge badge-pill badge-danger"><?= stsajuan($data['sts_approve_manajer']) ?></span>
                                                                <?php } ?>
                                                            </td>
                                                            <td>
                                                                <button class="btn btn-warning btn-sm" <?php if($data['sts_ajuan']!=1){?>disabled<?php } ?> type="submit" data-toggle="modal" data-target="#edit<?=$id;?>"><i class="feather icon-edit-2"></i></button>
                                                            
                                                                <!-- Tombol Hapus -->
                                                                <button class="btn btn-danger btn-sm" 
                                                                data-toggle="modal" data-target="#hapusModal<?= $data['id_ajuan']; ?>"
                                                                    <?php if ($data['sts_ajuan'] != 1) { ?>disabled<?php } ?>>
                                                                    <i class="feather icon-trash-2"></i>
                                                                </button>

                                                                <!-- Modal Hapus -->
                                                                <div class="modal fade" id="hapusModal<?= $data['id_ajuan']; ?>" tabindex="-1" role="dialog" aria-labelledby="hapusModalLabel" aria-hidden="true">
                                                                    <div class="modal-dialog" role="document">
                                                                        <div class="modal-content">
                                                                            <div class="modal-header">
                                                                                <h5 class="modal-title" id="hapusModalLabel">Konfirmasi Hapus</h5>
                                                                                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                                                                                    <span aria-hidden="true">&times;</span>
                                                                                </button>
                                                                            </div>
                                                                            <form method="post" action="<?= base_url('Pengajuanlembur/delete/' . $data['id_ajuan']); ?>">
                                                                                <div class="modal-body">
                                                                                    Apakah Anda yakin ingin menghapus pengajuan lembur ini?
                                                                                    <input type="hidden" name="id_ajuan" value="<?= $data['id_ajuan']; ?>">
                                                                                </div>
                                                                                <div class="modal-footer">
                                                                                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Batal</button>
                                                                                    <button type="submit" class="btn btn-danger">Hapus</button>
                                                                                </div>
                                                                            </form>
                                                                        </div>
                                                                    </div>
                                                                </div>

                                                                <!-- Edit The Modal -->
                                                                <div class="modal fade" id="edit<?=$id;?>">
                                                                    <div class="modal-dialog">
                                                                    <div class="modal-content">
                                                                                
                                                                    <!-- Modal Header -->
                                                                    <div class="modal-header">
                                                                    <h4 class="modal-title">Edit Data</h4>
                                                                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                                                                    </div>
                                                                                    
                                                                    <!-- Modal body -->
                                                                    <form method="post" action="<?= base_url('Pengajuanlembur/update'); ?>">
                                                                        <div class="modal-body">
                                                                            <div class="row">
                                                                               
                                                                                <div class="col-sm-12">
                                                                                    <div class="form-group">
                                                                                        <label>Tanggal Pengajuan</label>
                                                                                        <input type="date" class="form-control" name="tgl" value="<?=$data['tgl_pengajuan']?>" required>
                                                                                    </div>
                                                                                </div>
                                                                                <div class="col-sm-12">
                                                                                    <div class="form-group">
                                                                                        <label>Alasan</label>
                                                                                        <input type="text" class="form-control" name="alasan" value="<?=$data['alasan']?>" required>
                                                                                    </div>
                                                                                </div>
                                                                            </div>
                                                                            <input type="hidden" class="form-control" name="id" value="<?=$id;?>" required>   
                                                                            <button type="submit" class="btn btn-danger">Save</button>
                                                                        </div>
                                                                    </form>
                                                                </div>
                                                                </div>
                                                                </div>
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
                            <!-- [ Main Content ] end -->
                           
                            
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <script>
    document.getElementById('fileInput').addEventListener('change', function(event) {
        let fileName = event.target.files[0]?.name || "Pilih Foto...";
        if (fileName.length > 10) {
            fileName = fileName.substring(0, 10) + '...'; // Potong nama file jika lebih dari 10 karakter
        }
        event.target.nextElementSibling.innerText = fileName;
    });
</script>