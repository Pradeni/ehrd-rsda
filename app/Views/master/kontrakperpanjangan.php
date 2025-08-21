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
                                                <li class="breadcrumb-item"><a href="#!"> Kontrak Kerja</a></li>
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
                                                <h5>Entri Perpanjangan Kontrak</h5>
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
                                        
                                        <form class="was-validated" method="post" action="<?= base_url('Kontrak/addpanjang'); ?>">
                                        <div class="card-body table-border-style">
                                            <div class="container">
                                                <div class="row">
                                                    <div class="col-3">
                                                        <div class="form-group">
                                                            <label>Nama Pegawai</label>
                                                            <select class="form-control" id="single-select-field" name="id_ptk" required>
                                                                <option>Pilih</option>    
                                                                <?php foreach ($getPegawai as $data) { ?>
                                                                <option value="<?=$data['id_ptk'] ?>"><?=$data['nama_ptk'] ?> - <?=$data['nomor_absensi'] ?></option>
                                                                <?php } ?>
                                                            </select>
                                                        </div>
                                                    </div>
                                                    <div class="col-3">
                                                        <div class="form-group">
                                                            <label>Jenis Kontrak</label>
                                                            <select class="form-control" id="single-select-field" name="jenis" required>
                                                                <option>Pilih</option>    
                                                                <?php foreach ($getJenis as $data) { ?>
                                                                <option value="<?=$data['id_jenis_kontrak'] ?>"><?=$data['nm_jenis_kontrak'] ?></option>
                                                                <?php } ?>
                                                            </select>
                                                        </div>
                                                    </div>
                                                    <div class="col-3">
                                                        <div class="form-group">
                                                            <label>Mulai Kontrak</label>
                                                            <input type="date" class="form-control" name="tgl_mulai" required>
                                                        </div>
                                                    </div>
                                                    <div class="col-3">
                                                        <div class="form-group">
                                                            <label>Akhir Kontrak</label>
                                                            <input type="date" class="form-control" name="tgl_akhir" required>
                                                        </div>
                                                    </div>
                                                    <div class="col-3">
                                                        <div class="form-group">
                                                            <label>Salary</label>
                                                            <input type="number" class="form-control" name="salary" required>
                                                        </div>
                                                    </div>
                                                    <div class="col-3">
                                                        <div class="form-group">
                                                            <label>Rapelan</label>
                                                            <input type="number" class="form-control" name="rapelan" required>
                                                        </div>
                                                    </div>
                                                   
                                                </div>
                                                <button type="submit" class="btn btn-danger">Simpan</button>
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
                                                <h5>Rekap Kontrak Pegawai </h5>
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
                                                            <th>Aksi</th>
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
                                                            <td>
                                                                <button class="btn btn-warning btn-sm" type="submit" data-toggle="modal" data-target="#edit<?=$id;?>"><i class="feather icon-edit-2"></i></button>
                                                                <button class="btn btn-danger btn-sm" type="submit" data-toggle="modal" data-target="#delete<?=$id;?>"><i class="feather icon-trash"></i></button>
                                                            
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
                                                                    <form method="post" action="<?= base_url('Kontrak/updatepanjang'); ?>">
                                                                        <div class="modal-body">
                                                                            <div class="row">
                                                                               
                                                                                <div class="col-sm-12">
                                                                                    <div class="form-group">
                                                                                        <label>Mulai Kontrak</label>
                                                                                        <input type="date" class="form-control" name="tgl_mulai" value="<?=$data['mulai_kontrak']?>" required>
                                                                                    </div>
                                                                                    <div class="form-group">
                                                                                        <label>Akhir Kontrak</label>
                                                                                        <input type="date" class="form-control" name="tgl_akhir" value="<?=$data['akhir_kontrak']?>" required>
                                                                                    </div>
                                                                                    <div class="form-group">
                                                                                        <label>Salary</label>
                                                                                        <input type="number" class="form-control" name="salary" value="<?=$data['salary']?>" required>
                                                                                    </div>
                                                                                    <div class="form-group">
                                                                                        <label>Rapelan</label>
                                                                                        <input type="number" class="form-control" name="rapelan" value="<?=$data['rapelan']?>" required>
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

                                                             
                                                                <!-- delete The Modal -->
                                                                <div class="modal fade" id="delete<?=$id?>">
                                                                    <div class="modal-dialog">
                                                                    <div class="modal-content">
                                                                                
                                                                    <!-- Modal Header -->
                                                                    <div class="modal-header">
                                                                    <h4 class="modal-title">Hapus Data</h4>
                                                                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                                                                    </div>
                                                                                    
                                                                    <!-- Modal body -->
                                                                    <form method="post" action="<?= base_url('Kontrak/hapuspanjang'); ?>">
                                                                        <div class="modal-body">
                                                                            Apakah anda yakin ingin menghapus Data?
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
