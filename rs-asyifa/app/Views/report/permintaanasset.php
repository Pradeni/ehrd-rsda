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
                           
                           
            <div class="row">

              <div class="col-lg-12">
                <div class="card">
                  <div class="card-body">
                      <div class="row">
                        <div class="col-8">
                        <h5>Tabel Permintaan</h5>
                        </div>
                        <div class="col-md-auto">
                          <a href="<?= base_url('Reportpermintaan/print'); ?>" target="_blank">
                            <button class="btn btn-danger btn-sm" type="submit"><i class="feather icon-printer"></i> PDF</button>
                          </a>
                        </div>
                                               
                    </div>
                  <div class="card-body table-border-style">
                    <div class="table-responsive">
                        <table class="table table-striped table-hover">
                        <thead>
                          <tr>
                            <th>No</th>
                            <th>Kode Asset</th>
                            <th>Nama Asset</th>
                            <th>Pegawai</th>
                            <th>Jumlah</th>
                            <th>Keterangan</th>
                            <th>Tanggal Pinjam</th>
                          </tr>
                        </thead>
                        <tbody>
                        <?php
                        $no=0;
                          foreach ($getPermintaan as $data) { 
                          $id= $data['id_permintaan'];
                          $no++;
    
                        ?>
                          <tr>
                            <td><?=$no;?></td>
                            <td><?=$data['kode_barang'];?></td>
                            <td><?=$data['nm_barang'];?></td>
                            <td><?=$data['nama_ptk'];?></td>
                            <td><?=$data['jumlah'];?></td>
                            <td><?=$data['keterangan'];?></td>
                            <td><?=formatTanggal($data['tgl_permintaan']);?></td>
                            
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
