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
                                                <li class="breadcrumb-item"><a href="#!"> Report</a></li>
                                                <li class="breadcrumb-item"><a href="<?= base_url($nav); ?>"><?=$nav;?></a></li>
                                            </ul>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            
                           
                            <div class="row">
                                <!-- [ static-layout ] start -->
                                <div class="col-sm-12">
                                    <div class="card">
                                        <div class="card-header">
                                            <div class="row">
                                                <div class="col-10">
                                                <h5>Rekap Kontrak Pegawai Aktif </h5>
                                                </div>
                                              
                                            </div>
                                      
                                        </div>
                                        <div class="card-body table-border-style">
                                            <div class="table-responsive">
                                                <table class="table table-striped table-hover">
                                                    <thead>
                                                        <tr>
                                                            <th>#</th>
                                                            <th>Nama Pegawai</th>
                                                            <th>Jabatan</th>
                                                            <th>Kontrak Ke</th>
                                                            <th>Jenis Kontrak</th>
                                                            <th>Status Kontrak</th>
                                                            <th>Mulai Kontrak</th>
                                                            <th>Akhir Kontrak</th>
                                                            <th>Salary</th>
                                                            <th>Rapelan</th>
                                                         
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <?php 
                                                        $no=0;
                                                        foreach ($getKontrak as $data) {  
                                                            $id = $data['id_kontrak'];
                                                        $no++;
                                                        ?>
                                                        <tr>
                                                            <td><?= $no ?></td>
                                                            <td><?= $data['nama_ptk'] ?></td>
                                                            <td><?= $data['nama_jenis_ptk'] ?></td>
                                                            <td><?= $data['kontrak_ke'] ?></td>
                                                            <td><?= $data['nm_jenis_kontrak'] ?></td>
                                                            <td>
                                                                <?php if(($data['akhir_kontrak']) > date('Y-m-d')){ ?>
                                                                    <span class="badge badge-pill badge-success">Aktif</span>
                                                                <?php }else{ ?>
                                                                    <span class="badge badge-pill badge-danger">Expired</span>
                                                                <?php } ?>
                                                            </td>
                                                            <td><?= formatTanggal($data['mulai_kontrak']) ?></td>
                                                            <td><?= formatTanggal($data['akhir_kontrak']) ?></td>
                                                            <td><?= rupiah($data['salary']) ?></td>
                                                            <td><?= rupiah($data['rapelan']) ?></td>
                                                            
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
    </div>
