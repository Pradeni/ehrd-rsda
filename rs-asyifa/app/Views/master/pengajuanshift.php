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
                                                <li class="breadcrumb-item"><a href="<?= base_url($nav); ?>"><?=$nav;?></a></li>
                                            </ul>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <!-- [ breadcrumb ] end -->
                           
                            
          <div class="row"> 
            <div class="col-sm-4">
                <div class="card">
                  <div class="card-body">
                    <h4 class="card-title">Pengajuan Ganti Shift</h4>
                    <form class="was-validated" action="<?= base_url('Pengajuanshift/add'); ?>" method="post">
                    
                    <div class="form-group">
                    <label>Pilih Shift</label>
                    <select class="form-control" name="id_shift" required>
                        <option value="" disabled selected>Pilih</option>
                        <?php foreach ($getShift as $data) { ?>
                        <option value="<?=$data['id_shift'];?>"><?=$data['nm_shift'];?></option>
                        <?php } ?>
                    </select>
                </div>
                    <div class="form-group">
                      <label>Tanggal Pengajuan</label>
                      <input type="date" name="tgl" class="form-control" required>
                    </div>
                    
                    <div class="form-group">
                      <label>Alasan</label>
                      <input type="text" name="alasan" class="form-control" required>
                    </div>

                    <button type="submit" class="btn btn-danger" >Save</button>
                    </form>
                  </div>
                </div>
              </div>
              
              <div class="col-lg-8">
                <div class="card">
                  <div class="card-body">
                    <h4 class="card-title">Tabel History Pengajuan Shift <?= date('Y') ?></h4>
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
                  <div class="card-body table-border-style">
                    <div class="table-responsive">
                        <table class="table table-striped table-hover">
                        <thead>
                          <tr>
                            <th>No</th>
                            <th>Tanggal Pengajuan</th>
                            <th>Nama Shift</th>
                            <th>Alasan</th>
                            <th>Approve Kabag/Kanit</th>
                            <th>Approve HRD</th>
                            <th>Aksi</th>
                          </tr>
                        </thead>
                        <tbody>
                        <?php
                        $no=0;
                          foreach ($getAjuan as $data) { 
                          $id= $data['id_ajuan'];
                          $no++;
    
                        ?>
                          <tr>
                            <td><?=$no;?></td>
                            <td><?=formatTanggal($data['tgl_ajuan']);?></td>
                            <td><?=$data['nm_shift'];?></td>
                            <td><?=$data['alasan'];?></td>
                            <td>
                              <?php if($data['sts_approve_line']==2){ ?>
                                  <span class="badge badge-pill badge-success"><?= sts_cuti($data['sts_approve_line']) ?></span>
                              <?php }elseif($data['sts_approve_line']==1){ ?>
                                  <span class="badge badge-pill badge-warning"><?= sts_cuti($data['sts_approve_line']) ?></span>
                              <?php }else{ ?>
                                  <span class="badge badge-pill badge-danger"><?= sts_cuti($data['sts_approve_line']) ?></span>
                              <?php } ?>
                            </td>
                            <td>
                            <?php if($data['sts_approve_line']==3){ ?>
                              <span class="badge badge-pill badge-danger">Otomatis Reject</span>
                            <?php }else{ 

                              if($data['sts_approve']==2){ ?>
                                  <span class="badge badge-pill badge-success"><?= sts_cuti($data['sts_approve']) ?></span>
                              <?php }elseif($data['sts_approve']==1){ ?>
                                  <span class="badge badge-pill badge-warning"><?= sts_cuti($data['sts_approve']) ?></span>
                              <?php }else{ ?>
                                  <span class="badge badge-pill badge-danger"><?= sts_cuti($data['sts_approve']) ?></span>
                              <?php } 
                              }
                              ?>
                            </td>
                            <td>
                              <?php 
                              if($data['sts_approve']==1 AND $data['sts_approve_line']==1 ){
                              ?>
                                <button class="btn btn-warning btn-sm" type="submit" data-toggle="modal" data-target="#edit<?=$id;?>"><i class="feather icon-edit-2"></i></button>
                                <button class="btn btn-danger btn-sm" type="submit" data-toggle="modal" data-target="#delete<?=$id;?>"><i class="feather icon-trash"></i></button>
                              <?php 
                              }
                              ?>
                                  <!-- edit Data The Modal -->
                                  <div class="modal fade" id="edit<?=$id;?>">
                                      <div class="modal-dialog modal-sm">
                                        <div class="modal-content">
                                                                                          
                                        <!-- Modal Header -->
                                        <div class="modal-header">
                                        <h4 class="modal-title">Edit Data</h4>
                                          <button type="button" class="close" data-dismiss="modal">&times;</button>
                                        </div>
                                                                                              
                                        <!-- Modal body -->
                                        <form method="post" action="<?= base_url('Pengajuanshift/update'); ?>">
                                        <div class="modal-body">
                                          <label>Tanggal Ganti Shift</label>                                                   
                                          <input type="date" name="tgl" value="<?=$data['tgl_ajuan'];?>" class="form-control">
                                          <br>        
                                          <label>Alasan</label>                                                   
                                          <input type="text" name="alasan" value="<?=$data['alasan'];?>" class="form-control">
                                          <br>      
                                           
                                          <input type="hidden" name="id" value="<?=$id;?>">
                                        <button type="submit" class="btn btn-primary">Save</button>
                                        </div>
                                        </form>
                                                                                          
                                        </div>
                                      </div>
                                  </div>
  
  
                                   
                              <!-- delete The Modal -->
                              <div class="modal fade" id="delete<?=$id;?>">
                                  <div class="modal-dialog modal-sm">
                                    <div class="modal-content">
                                                
                                    <!-- Modal Header -->
                                    <div class="modal-header">
                                    <h4 class="modal-title">Hapus Data</h4>
                                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                                    </div>
                                                  
                                    <!-- Modal body -->
                                    <form method="post" action="<?= base_url('Pengajuanshift/hapus'); ?>">
                                    <div class="modal-body">
                                    Apakah anda yakin ingin menghapus Data ajuan ganti shift?
                                    <input type="hidden" name="id" value="<?=$id;?>">
                                   
                                    <br>
                                    <br>
                                    <button type="submit" class="btn btn-danger">Delete</button>
                                    </div>
                                    </form>
                                    </div>
                                  </div>
                              </div>
                            </td>
                          </tr>
                          <?php 
                            }
                          ?>
                        </tbody>
                      </table>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
  
            </div>
          </div>
          <!-- content-wrapper ends -->

                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
