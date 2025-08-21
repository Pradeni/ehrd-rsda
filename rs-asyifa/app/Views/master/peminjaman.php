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
                                                <li class="breadcrumb-item"><a href="#!"> Transaksi</a></li>
                                                <li class="breadcrumb-item"><a href="<?= base_url($nav); ?>"><?=$nav;?></a></li>
                                            </ul>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <!-- [ breadcrumb ] end -->
                            <!-- [ Main Content ] start -->
                            <div class="row">
                                <!-- [ static-layout ] start -->
                                <div class="col-sm-12">
                                    <div class="card">
                                        <div class="card-header">
                                            <div class="row">
                                                <div class="col-10">
                                                <h5>Tabel Pengajuan Peminjaman</h5>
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
                                            <div class="table-responsive">
                                                <table class="table table-striped table-hover">
                                                    <thead>
                                                        <tr>
                                                            <th>#</th>
                                                            <th>Kode Asset</th>
                                                            <th>Nama Asset</th>
                                                            <th>Peminjam</th>
                                                            <th>Jumlah</th>
                                                            <th>Keterangan</th>
                                                            <th>Tanggal Pinjam</th>
                                                            <th>Aksi</th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <?php 
                                                        $no=0;
                                                        foreach ($getPeminjamanapprove as $data) { 
                                                            $id= $data['id_transaksi'];
                                                            $no++;
                                                        ?>
                                                        <tr>
                                                            <td><?= $no ?></td>
                                                            <td><?=$data['kode_barang'];?></td>
                                                            <td><?=$data['nm_barang'];?></td>
                                                            <td><?=$data['nama_ptk'];?></td>
                                                            <td><?=$data['jml_pinjam'];?></td>
                                                            <td><?=$data['keterangan'];?></td>
                                                            <td><?=formatTanggal($data['tgl_transaksi']);?></td>
                                                            <td>
                                                                <button class="btn btn-success btn-sm" type="submit" data-toggle="modal" data-target="#approve<?=$id;?>"><i class="feather icon-edit-2"></i></button>
                                                                
                                                               
                                                                <!-- delete The Modal -->
                                                                <div class="modal fade" id="approve<?=$id?>">
                                                                    <div class="modal-dialog">
                                                                    <div class="modal-content">
                                                                                
                                                                    <!-- Modal Header -->
                                                                    <div class="modal-header">
                                                                    <h4 class="modal-title">Approve Data</h4>
                                                                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                                                                    </div>
                                                                                     
                                                                    <!-- Modal body -->
                                                                    <form method="post" action="<?= base_url('Peminjaman/approve'); ?>">
                                                                        <div class="modal-body">
                                                                            Apakah anda yakin ingin menyetujui peminjaman <?=$data['nm_barang'];?>?
                                                                            <input type="hidden" name="id" value="<?=$id;?>">
                                                                            <br>
                                                                            <br>
                                                                            <button type="submit" class="btn btn-danger">Approve</button>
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
                                <!-- [ static-layout ] end -->
                            </div>
                            <!-- [ Main Content ] end -->
                           
                            <div class="row">
            
            <div class="col-sm-4">
                <div class="card">
                  <div class="card-body">
                    <h4 class="card-title">Peminjaman</h4>
                    <form class="forms-sample was-validated" action="<?= base_url('Peminjaman/add'); ?>" method="post">
                    <div class="form-group">
                      <select class="form-control" name="id_asset" id="single-select-field">
                        <option>Pilih Asset</option>
                        <?php foreach ($getAsset as $data_as) { 
                        $jml = jmlasset($data_as['id_barang']);  
                        ?>
                        <option value="<?=$data_as['id_barang'];?>" <?php if($jml<1){ ?> disabled <?php } ?>><?=$data_as['nm_barang'];?> - sisa <?= jmlasset($data_as['id_barang']) ?></option>
                        <?php } ?>
                      </select>
                    </div> 
                    <div class="form-group">
                      <select class="form-control" id="single-select-field" name="id_peminjam">
                        <option>Pilih Peminjam</option>
                        <?php foreach ($getPegawai as $data_kr) { ?>
                        <option value="<?=$data_kr['id_ptk'];?>"><?=$data_kr['nama_ptk'];?></option>
                        <?php } ?>
                      </select>
                    </div>
                    <div class="form-group">
                    <label>Jumlah</label>
                      <input type="number" name="jml" class="form-control" required>
                    </div>
                    <div class="form-group">
                    <input type="text" name="ket" placeholder="Keterangan" class="form-control" required>
                    </div>
              
                    <button type="submit" class="btn btn-danger">Save</button>
                    </form>
                  </div>
                </div>
              </div>
              
              <div class="col-lg-8">
                <div class="card">
                  <div class="card-body">
                    <h4 class="card-title">Tabel Peminjaman</h4>
                  <?php if(session()->get('successpinjam')) : ?>
                      <div class="alert alert-success alert-dismissible">
                        <button type="button" class="close" data-dismiss="alert" aria-hidden="true">&times;</button>
                        <center><h5><i class="icon fas fa-check"></i> Data sukses <strong><?= session()->getFlashdata('successpinjam'); ?></strong></h5></center> 
                      </div>
                  <?php endif; ?>
  
                  <?php if(session()->get('errorpinjam')) : ?>
                      <div class="alert alert-danger alert-dismissible">
                        <button type="button" class="close" data-dismiss="alert" aria-hidden="true">&times;</button>
                        <center><h5><i class="icon fas fa-check"></i> Data gagal <strong><?= session()->getFlashdata('errorpinjam'); ?></strong></h5></center> 
                      </div>
                  <?php endif; ?>
                  <div class="card-body table-border-style">
                    <div class="table-responsive">
                        <table class="table table-striped table-hover">
                        <thead>
                          <tr>
                            <th>No</th>
                            <th>Kode Asset</th>
                            <th>Nama Asset</th>
                            <th>Peminjam</th>
                            <th>Jumlah</th>
                            <th>Keterangan</th>
                            <th>Tanggal Pinjam</th>
                            <th>Aksi</th>
                          </tr>
                        </thead>
                        <tbody>
                        <?php
                        $no=0;
                          foreach ($getPeminjaman as $data) { 
                          $id= $data['id_transaksi'];
                          $no++;
    
                        ?>
                          <tr>
                            <td><?=$no;?></td>
                            <td><?=$data['kode_barang'];?></td>
                            <td><?=$data['nm_barang'];?></td>
                            <td><?=$data['nama_ptk'];?></td>
                            <td><?=$data['jml_pinjam'];?></td>
                            <td><?=$data['keterangan'];?></td>
                            <td><?=formatTanggal($data['tgl_transaksi']);?></td>
                            <td>
                                <button class="btn btn-warning btn-sm" type="submit" data-toggle="modal" data-target="#edit<?=$id;?>"><i class="feather icon-edit-2"></i></button>
                                <button class="btn btn-danger btn-sm" type="submit" data-toggle="modal" data-target="#delete<?=$id;?>"><i class="feather icon-trash"></i></button>
  
                                  <!-- edit Data The Modal -->
                                  <div class="modal fade" id="edit<?=$id;?>">
                                      <div class="modal-dialog">
                                        <div class="modal-content">
                                                                                          
                                        <!-- Modal Header -->
                                        <div class="modal-header">
                                        <h4 class="modal-title">Edit Data</h4>
                                          <button type="button" class="close" data-dismiss="modal">&times;</button>
                                        </div>
                                                                                              
                                        <!-- Modal body -->
                                        <form method="post" action="<?= base_url('Peminjaman/update'); ?>">
                                        <div class="modal-body">
                                          <label>Kode Asset</label>                                                   
                                          <input type="text" name="kode" value="<?=$data['kode_barang'];?>" class="form-control" readonly>
                                          <br>        
                                          <label>Nama Asset</label>                                                   
                                          <input type="text" name="nm_Penyusutan" value="<?=$data['nm_barang'];?>" class="form-control" readonly>
                                          <br>      
                                          <label>Peminjam</label>                                                   
                                          <select class="form-control" name="id_peminjam" required>
                                              <option>Pilih</option>
                                              <?php foreach ($getPegawai as $data_kar) { ?>
                                              <option value="<?=$data_kar['id_ptk'];?>" <?php if($data_kar['id_ptk']==$data['id_ptk']) {?> selected="" <?php } ?>><?=$data_kar['nama_ptk'];?></option>
                                              <?php } ?>
                                          </select>
                                          <br>   
                                          <label>Jumlah</label>                                                   
                                          <input type="number" name="jml" value="<?=$data['jml_pinjam'];?>" class="form-control" required>
                                          <br> 
                                          <label>Keterangan</label>                                                   
                                          <input type="text" name="ket" value="<?=$data['keterangan'];?>" class="form-control" required>
                                          <br>     
                                          <label>Tanggal Peminjaman</label>                                                   
                                          <input type="date" name="tgl" value="<?=$data['tgl_transaksi'];?>" class="form-control" required>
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
                                  <div class="modal-dialog">
                                    <div class="modal-content">
                                                
                                    <!-- Modal Header -->
                                    <div class="modal-header">
                                    <h4 class="modal-title">Hapus Data</h4>
                                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                                    </div>
                                                  
                                    <!-- Modal body -->
                                    <form method="post" action="<?= base_url('Peminjaman/hapus'); ?>">
                                    <div class="modal-body">
                                    Apakah anda yakin ingin menghapus Data <?=$data['nm_barang'];?>?
                                    <input type="hidden" name="id" value="<?=$id;?>">
                                    <input type="hidden" name="id_asset" value="<?=$data['id_barang'];?>">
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
