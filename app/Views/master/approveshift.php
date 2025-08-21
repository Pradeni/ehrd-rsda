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
           
              <div class="col-lg-12">
                <div class="card">
                  <div class="card-body">
                    <h4 class="card-title">Tabel Pengajuan Ganti Shift <?= date('Y') ?></h4>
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
                            <th>NIP</th>
                            <th>Nama Pegawai</th>
                            <th>Jabatan</th>
                            <th>Tanggal Ajuan</th>
                            <th>Nama Shift</th>
                            <th>Alasan</th>
                            <th>Status Approve Kanit</th>
                            <th>Status Approve</th>
                            <th>Approve</th>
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
                            <td><?=$data['nip'];?></td>
                            <td><?=$data['nama_ptk'];?></td>
                            <td><?=$data['nama_jenis_ptk'];?></td>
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
                              <?php if($data['sts_approve']==2){ ?>
                                  <span class="badge badge-pill badge-success"><?= sts_cuti($data['sts_approve']) ?></span>
                              <?php }elseif($data['sts_approve']==1){ ?>
                                  <span class="badge badge-pill badge-warning"><?= sts_cuti($data['sts_approve']) ?></span>
                              <?php }else{ ?>
                                  <span class="badge badge-pill badge-danger"><?= sts_cuti($data['sts_approve']) ?></span>
                              <?php } ?>
                            </td>
                            <td>
                             
                                <button class="btn btn-success btn-sm" type="submit" data-toggle="modal" data-target="#approve<?=$id;?>"><i class="feather icon-check-circle"></i></button>
                                <button class="btn btn-danger btn-sm" type="submit" data-toggle="modal" data-target="#reject<?=$id;?>"><i class="feather icon-trash"></i></button>
                             

                              <!-- approve The Modal -->
                              <div class="modal fade" id="approve<?=$id;?>">
                                  <div class="modal-dialog">
                                    <div class="modal-content">
                                                
                                    <!-- Modal Header -->
                                    <div class="modal-header">
                                    <h4 class="modal-title">Approve</h4>
                                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                                    </div>
                                                  
                                    <!-- Modal body -->
                                    <form method="post" action="<?= base_url('Pengajuanshift/prosesapproveadmin'); ?>">
                                    <div class="modal-body">
                                    Apakah anda yakin ingin menyetujui pengajuan ganti shift ?
                                    <input type="hidden" name="id" value="<?=$id;?>">
                                    <input type="hidden" name="tgl" value="<?=$data['tgl_ajuan'];?>">
                                    <input type="hidden" name="id_shift" value="<?=$data['id_shift'];?>">
                                    <input type="hidden" name="id_ptk" value="<?=$data['id_ptk'];?>">
                                   
                                    <br>
                                    <br>
                                    <button type="submit" class="btn btn-danger">Approve</button>
                                    </div>
                                    </form>
                                    </div>
                                  </div>
                              </div>

                              <!-- reject The Modal -->
                              <div class="modal fade" id="reject<?=$id;?>">
                                  <div class="modal-dialog">
                                    <div class="modal-content">
                                                
                                    <!-- Modal Header -->
                                    <div class="modal-header">
                                    <h4 class="modal-title">Reject</h4>
                                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                                    </div>
                                                  
                                    <!-- Modal body -->
                                    <form method="post" action="<?= base_url('Pengajuanshift/prosesrejectadmin'); ?>">
                                    <div class="modal-body">
                                    Apakah anda yakin ingin menolak pengajuan ganti shift ?
                                    <input type="hidden" name="id" value="<?=$id;?>">
                                   
                                    <br>
                                    <br>
                                    <button type="submit" class="btn btn-danger">Reject</button>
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
