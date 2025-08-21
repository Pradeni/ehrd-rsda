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
                                                <li class="breadcrumb-item"><a href="#!"> Ijin</a></li>
                                                <li class="breadcrumb-item"><a href="<?= base_url($nav); ?>">Ijin Jam Kerja</a></li>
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
                                        <form method="post" action="<?= base_url('Ijin/reportjk'); ?>">
                                        <div class="card-body table-border-style">
                                            <div class="row">
                                                <div class="col-3">
                                                    Dari <input type="date" class="form-control" name="tgl1" required>
                                                </div>
                                                <div class="col-3">
                                                   Sampai <input type="date" class="form-control" name="tgl2" required>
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
                                                <div class="col-10">
                                                <h5>Tabel Data Ijin Jam Kerja Tanggal <?=formatTanggal($getTanggal1);?> s/d <?=formatTanggal($getTanggal2);?></h5>
                                                </div>
                                               
                                            </div>
                                        
                                        </div>
                                      
                                        <div class="card-body table-border-style">
                                            <div class="table-responsive">
                                                <table id="example" class="table table-striped table-hover">
                                                    <thead>
                                                        <tr>
                                                            <th>#</th>
                                                            <th>Tanggal Pengajuan</th>
                                                            <th>Nama Pegawai</th>
                                                            <th>Jenis Kerja</th>
                                                            <th>Jam Awal</th>
                                                            <th>Jam Akhir</th>
                                                            <th>Total Jam</th>
                                                            <th>Alasan</th>
                                                          
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                       <?php 
                                                        $no=0;
                                                        foreach ($getIjin as $data) {
                                                        $no++;
                                                        $id = $data['id_ajuan'];
                                                        $jam1 = strtotime($data['jam1']);
                                                        $jam2 = strtotime($data['jam2']);
                                                        $selisih = $jam2 - $jam1;
                                                        $jam    =floor($selisih / (60 * 60));
                                                       ?>
                                                        <tr>
                                                            <td><?= $no ?></td>
                                                            <td><?=formatTanggal($data['tgl_ajuan']);?></td>
                                                            <td><?= $data['nama_ptk'] ?></td>
                                                            <td><?= $data['nama_jenis_ptk'] ?></td>
                                                            <td><?=$data['jam1'];?></td>
                                                            <td><?=$data['jam2'];?></td>
                                                            <td><?=$jam;?> jam</td>
                                                            <td><?=$data['alasan'];?></td>
                                                            
                                                        </tr>    
                                                       <?php 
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
