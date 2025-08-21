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
                                                <li class="breadcrumb-item"><a href="#!"> Master</a></li>
                                                <li class="breadcrumb-item"><a href="<?= base_url($nav); ?>">Pegawai Shift/Non Shift</a></li>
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
                                                <div class="col-6">
                                                <h5>Filter Data</h5>
                                                </div>
                                                
                                            </div>
                                            
                                        </div>
                                        <form method="post" action="<?= base_url('Pegawai/reportshift'); ?>">
                                        <div class="card-body table-border-style">
                                            <div class="row">
                                               
                                                <div class="col-3">
                                                    <select class="form-control" name="id_pilih" required>
                                                        <option>Pilih Kategori</option>
                                                        <option value="1">Shift</option>
                                                        <option value="2">Non Shift</option>
                                                    </select>
                                                </div>
                                                
                                                <div class="col-2">
                                                <button type="submit" class="btn btn-danger">Cari Data</button>
                                                </div>
                                            </div>
                                        </div>
                                        </form>
                                    </div>
                                </div>
                                <!-- [ static-layout ] end -->
                            </div>
                            <div class="row">
                                <!-- [ static-layout ] start -->
                                <div class="col-sm-12">
                                    <div class="card">
                                        <div class="card-header">
                                            <div class="row">
                                                <div class="col">
                                                <h5>Tabel Data Pegawai <?= $nmshift ?></h5>
                                                </div>
                                                
                                            </div>
                                            
                                        </div>
                                        <div class="card-body table-border-style">
                                            <div class="table-responsive">
                                                <table id="example" class="table table-striped table-hover">
                                                    <thead>
                                                        <tr>
                                                            <th>#</th>
                                                            <th>Nomor Finger</th>
                                                            <th>NIP</th>
                                                            <th>Nama Pegawai</th>
                                                            <th>Nama Panggilan</th>
                                                            <th>Divisi</th>
                                                            <th>Jabatan</th>
                                                            <th>Nomor HP</th>
                                                            <th>Tanggal Join</th>
                                                            <th>Maks Cuti</th>
                                                            <th>Status Pegawai</th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <?php 
                                                        if($pilih==1){
                                                        $no=0;
                                                        foreach ($getPegawai as $data) {  
                                                        $no++;
                                                        
                                                        ?>
                                                        <tr>
                                                            <td><?= $no ?></td>
                                                            <td><?= $data['nomor_absensi'] ?></td>
                                                            <td><?= $data['nip'] ?></td>
                                                            <td><?= $data['nama_ptk'] ?></td>
                                                            <td><?= $data['nama_panggilan'] ?></td>
                                                            <td><?= $data['nm_divisi'] ?></td>
                                                            <td><?= $data['nama_jenis_ptk'] ?></td>
                                                            <td><?= $data['no_hp'] ?></td>
                                                            <td>
                                                                <?php 
                                                                if(empty($data['tgl_join'])){
                                                                    echo "";
                                                                }else{
                                                                    echo formatTanggal($data['tgl_join']);
                                                                }
                                                                ?>
                                                            </td>
                                                            <td>
                                                                <?php 
                                                                if($data['batas_cuti']==0){
                                                                    echo "Tidak ada";
                                                                }else{
                                                                   echo  $data['batas_cuti'];
                                                                   echo " hari";
                                                                }
                                                                ?>
                                                              
                                                            </td>
                                                            <td>
                                                                <?php if($data['status_ptk']==1){ ?>
                                                                    <span class="badge badge-pill badge-success"><?= stsptk($data['status_ptk']) ?></span>
                                                                <?php }else{ ?>
                                                                    <span class="badge badge-pill badge-danger"><?= stsptk($data['status_ptk']) ?></span>
                                                                <?php } ?>
                                                            </td>
                                                        </tr>    
                                                       <?php }
                                                       } ?>
                                                    </tbody>
                                                </table>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <!-- [ static-layout ] end -->
                            </div>
                            <!-- [ Main Content ] end -->
                           
                            
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
