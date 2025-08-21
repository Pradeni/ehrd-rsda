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
                                                <li class="breadcrumb-item"><a href="#!"> Master Asset</a></li>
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
                                                <h5>Tabel Asset</h5>
                                                </div>
                                                <div class="col-2">
                                                    <button class="btn btn-primary btn-sm" type="submit" data-toggle="modal" data-target="#add"><i class="feather icon-plus"></i> Tambah</button>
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
                                                            <th>Foto</th>
                                                            <th>Kode Asset</th>
                                                            <th>Nama Asset</th>
                                                            <th>Jenis</th>
                                                            <th>Lokasi</th>
                                                            <th>Kondisi</th>
                                                            <th>Status Barang</th>
                                                            <th>Jumlah</th>
                                                            <th>Tanggal Masuk</th>
                                                            <th>Aksi</th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <?php 
                                                        $no=0;
                                                        foreach ($getBarang as $data) { 
                                                            $id= $data['id_barang'];
                                                            $no++;
                                                        ?>
                                                        <tr>
                                                            <td><?= $no ?></td>
                                                            <td><img class="img-radius" src="<?=base_url()?>/image/asset/<?=$data['file'];?>" alt="User-Profile-Image" width="80"></td>
                                                            <td><?=$data['kode_barang'];?></td>
                                                            <td><?=$data['nm_barang'];?></td>
                                                            <td><?=$data['nm_jenis'];?></td>
                                                            <td><?=$data['nm_lokasi'];?></td>
                                                            <td><?=$data['nm_kondisi'];?></td>
                                                            <td><?=sts_barang($data['sts_barang']);?></td>
                                                            <td><?=jmlasset($id);?></td> 
                                                            <td><?=formatTanggal($data['tgl_barang']);?></td>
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
                                                                    <form method="post" action="<?= base_url('Barang/update'); ?>" enctype="multipart/form-data">
                                                                        <div class="modal-body">
                                                                            <div class="row">
                                                                               
                                                                                <div class="col-sm-12">
                                                                                    <div class="form-group">
                                                                                    <label>Kode Asset</label>                                                   
                                                                                    <input type="text" name="kode" value="<?=$data['kode_barang'];?>" class="form-control" required>
                                                                                    <br>        
                                                                                    <label>Nama Asset</label>                                                   
                                                                                    <input type="text" name="nm_barang" value="<?=$data['nm_barang'];?>" class="form-control" required>
                                                                                    <br>   
                                                                                    <label>Jenis Asset</label>                                                   
                                                                                    <select class="form-control" name="id_jenis" required>
                                                                                        <option>Pilih</option>
                                                                                        <?php foreach ($getJenis as $data_jenis) { ?>
                                                                                        <option value="<?=$data_jenis['id_jenis_asset'];?>" <?php if($data_jenis['id_jenis_asset']==$data['id_jenis']) {?> selected="" <?php } ?>><?=$data_jenis['nm_jenis'];?></option>
                                                                                        <?php } ?>
                                                                                    </select>
                                                                                    <br>       
                                                                                    <label>Lokasi</label>                                                   
                                                                                    <select class="form-control" name="id_lokasi" required>
                                                                                        <option>Pilih</option>
                                                                                        <?php foreach ($getLokasi as $data_lok) { ?>
                                                                                        <option value="<?=$data_lok['id_lokasi'];?>" <?php if($data_lok['id_lokasi']==$data['id_lok']) {?> selected="" <?php } ?>><?=$data_lok['nm_lokasi'];?></option>
                                                                                        <?php } ?>
                                                                                    </select>
                                                                                    <br>       
                                                                                    <label>Kondisi</label>                                                   
                                                                                    <select class="form-control" name="id_kondisi" required>
                                                                                        <option>Pilih</option>
                                                                                        <?php foreach ($getKondisi as $data_kond) { ?>
                                                                                        <option value="<?=$data_kond['id_kondisi'];?>" <?php if($data_kond['id_kondisi']==$data['id_kond']) {?> selected="" <?php } ?>><?=$data_kond['nm_kondisi'];?></option>
                                                                                        <?php } ?>
                                                                                    </select>
                                                                                    <br>    
                                                                                    <label>Jumlah</label>                                                   
                                                                                    <input type="number" name="jumlah" value="<?=$data['jumlah'];?>" class="form-control" required>
                                                                                    <br> 
                                                                                    <label>Tanggal Masuk</label>                                                   
                                                                                    <input type="date" name="tgl" value="<?=$data['tgl_barang'];?>" class="form-control" required>
                                                                                    <br>     
                                                                                   
                                                                                    <div class="form-group">
                                                                                        <div class="custom-file">
                                                                                            <input type="file" name="file" class="custom-file-input">
                                                                                            <label class="custom-file-label">Pilih Foto (kosongi jika tidak ada perubahan)...</label>
                                                                                        </div>
                                                                                    </div>
                                                                              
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
                                                                    <form method="post" action="<?= base_url('Barang/hapus'); ?>">
                                                                        <div class="modal-body">
                                                                            Apakah anda yakin ingin menghapus Data user <?=$data['nm_barang'];?>?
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
                                <!-- [ static-layout ] end -->
                            </div>
                            <!-- [ Main Content ] end -->
                           
                            
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

<!-- Edit The Modal -->
<div class="modal fade" id="add">
<div class="modal-dialog">
<div class="modal-content">
            
<!-- Modal Header -->
<div class="modal-header">
<h4 class="modal-title">Tambah Data</h4>
<button type="button" class="close" data-dismiss="modal">&times;</button>
</div>
                
<!-- Modal body -->
<form class="was-validated" method="post" action="<?= base_url('Barang/add'); ?>" enctype="multipart/form-data">
    <div class="modal-body">
        <div class="row">
            <div class="col-sm-12">
            <?php 
            $db      = \Config\Database::connect();
            $query_kd = $db->query("SELECT max(kode_barang) as kode FROM t_barang");
            $row_kd = $query_kd->getRow();
            $kd_max = $row_kd->kode;
            $urutan = (int) substr($kd_max, 1,2);
            $urutan++;
            $text = "B";
            $kd_baru = $text . sprintf("%02s", $urutan);
            ?> 
            <div class="form-group">
                <label for="exampleInputUsername1">Kode Asset</label>
                <input type="text" name="kode" value="<?=$kd_baru;?>" class="form-control" id="exampleInputUsername1" readonly>
            </div>
            <div class="form-group">
                <label for="exampleInputUsername1">Nama Asset</label>
                <input type="text" name="nm_barang" class="form-control" id="exampleInputUsername1" placeholder="Nama Barang" required>
            </div>
            <div class="form-group">
                <label for="exampleInputUsername1">Jenis Asset</label>
                <select class="form-control" name="id_jenis" required>
                    <option>Pilih</option>
                    <?php foreach ($getJenis as $data_jenis) { ?>
                    <option value="<?=$data_jenis['id_jenis_asset'];?>"><?=$data_jenis['nm_jenis'];?></option>
                    <?php } ?>
                </select>
            </div>
            <div class="form-group">
                <label for="exampleInputUsername1">Lokasi</label>
                <select class="form-control" name="id_lokasi" required>
                    <option>Pilih</option>
                    <?php foreach ($getLokasi as $data_lok) { ?>
                    <option value="<?=$data_lok['id_lokasi'];?>"><?=$data_lok['nm_lokasi'];?></option>
                    <?php } ?>
                </select>
            </div>
            <div class="form-group">
                <label for="exampleInputUsername1">Kondisi</label>
                <select class="form-control" name="id_kondisi" required>
                    <option>Pilih</option>
                    <?php foreach ($getKondisi as $data_kond) { ?>
                    <option value="<?=$data_kond['id_kondisi'];?>"><?=$data_kond['nm_kondisi'];?></option>
                    <?php } ?>
                </select>
            </div>
            <div class="form-group">
                <label for="exampleInputUsername1">Jumlah</label>
                <input type="number" name="jumlah" class="form-control" id="exampleInputUsername1" required>
            </div>
            <div class="form-group">
                <div class="custom-file">
                    <input type="file" name="file" class="custom-file-input" required>
                    <label class="custom-file-label">Pilih Foto Asset...</label>
                </div>
            </div>
            </div>
           
        </div>
         
        <button type="submit" class="btn btn-danger">Save</button>
    </div>
</form>

</div>
</div>
</div>