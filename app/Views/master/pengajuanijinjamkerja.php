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
                                               
                                                <li class="breadcrumb-item"><a href="<?= base_url($nav); ?>">Pengajuan Ijin</a></li>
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
                                                <h5>Pengajuan Ijin</h5>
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
                                        <form class="was-validated" method="post" action="<?= base_url('Pengajuanijin/addjamkerja'); ?>" enctype="multipart/form-data">
                                            <div class="col-sm-12">
                                                <div class="form-group">
                                                    <label>Tanggal Pengajuan izin</label>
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
                                                <h5>Daftar Pengajuan Ijin</h5>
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
                                                            <th>Jam Awal</th>
                                                            <th>Jam Akhir</th>
                                                            <th>Total Jam</th>
                                                            <th>Alasan</th>
                                                            <th>Status Approve HRD</th>
                                                            <th>Status Approve Leader</th>
                                                            <th>Aksi</th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <?php 
                                                        $no=0;
                                                        foreach ($getIjin as $data) {  
                                                            $id = $data['id_ajuan'];
                                                            $no++;
                                                            $jam1 = strtotime($data['jam1']);
                                                            $jam2 = strtotime($data['jam2']);
                                                            $selisih = $jam2 - $jam1;
                                                            $jam    =floor($selisih / (60 * 60));
                                                        ?>
                                                        <tr>
                                                            <td><?=$no;?></td>
                                                            <td><?=formatTanggal($data['tgl_ajuan']);?></td>
                                                            <td><?=$data['jam1'];?></td>
                                                            <td><?=$data['jam2'];?></td>
                                                            <td><?=$jam;?> jam</td>
                                                           
                                                            <td><?=$data['alasan'];?></td>
                                                            
                                                            <td>
                                                                <?php if($data['sts_approve']==1){ ?>
                                                                    <span class="badge badge-pill badge-info"><?= stsajuan($data['sts_approve']) ?></span>
                                                                <?php }elseif($data['sts_approve']==2){ ?>
                                                                    <span class="badge badge-pill badge-success"><?= stsajuan($data['sts_approve']) ?></span>
                                                                <?php }elseif($data['sts_approve']==3){ ?>
                                                                    <span class="badge badge-pill badge-danger"><?= stsajuan($data['sts_approve']) ?></span>
                                                                <?php } ?>
                                                            </td>
                                                            <td>
                                                                <?php if($data['sts_approve_line']==1){ ?>
                                                                    <span class="badge badge-pill badge-info"><?= stsajuan($data['sts_approve_line']) ?></span>
                                                                <?php }elseif($data['sts_approve_line']==2){ ?>
                                                                    <span class="badge badge-pill badge-success"><?= stsajuan($data['sts_approve_line']) ?></span>
                                                                <?php }elseif($data['sts_approve_line']==3){ ?>
                                                                    <span class="badge badge-pill badge-danger"><?= stsajuan($data['sts_approve_line']) ?></span>
                                                                <?php } ?>
                                                            </td>
                                                            <td>
                                                                <button class="btn btn-warning btn-sm" <?php if($data['sts_approve']!=1){?>disabled<?php } ?> type="submit" data-toggle="modal" data-target="#edit<?=$id;?>"><i class="feather icon-edit-2"></i></button>
                                                                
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
                                                                    <form method="post" action="<?= base_url('Pengajuanijin/updatejamkerja'); ?>" enctype="multipart/form-data">
                                                                        <div class="modal-body">
                                                                            <div class="row">
                                                                               
                                                                                <div class="col-sm-12">
                                                                                    <div class="form-group">
                                                                                        <label>Tanggal Pengajuan</label>
                                                                                        <input type="date" class="form-control" name="tgl" value="<?=$data['tgl_ajuan']?>" required>
                                                                                    </div>
                                                                                </div>
                                                                                <div class="col-sm-12">
                                                                                    <div class="form-group">
                                                                                        <label>Jam</label>
                                                                                        <input type="time" class="form-control" value="<?=$data['jam1']?>" name="jam1" required>
                                                                                        <input type="time" class="form-control" value="<?=$data['jam2']?>" name="jam2" required>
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
