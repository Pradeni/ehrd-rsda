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
                                               
                                                <li class="breadcrumb-item"><a href="<?= base_url('User'); ?>"><?=$nav;?></a></li>
                                            </ul>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <!-- [ breadcrumb ] end -->
                            <!-- [ Main Content ] start -->
                            <div class="row">
                               
                                <div class="col-sm-12">
                                    <div class="card">
                                        <div class="card-header">
                                            <div class="row">
                                                <div class="col-10">
                                                <h5>Approve ijin</h5>
                                                </div>
                                                
                                            </div>
                                      
                                        </div>
                                        <div class="card-body table-border-style">
                                            <div class="table-responsive">
                                          
                                                <table class="table table-hover">
                                                    <thead>
                                                        <tr>
                                                            <th>#</th>
                                                            <th>Nama Pegawai</th>
                                                            <th>Tanggal Pengajuan</th>
                                                            <th>Alasan</th>
                                                            <th>File</th>
                                                            <th>Approve</th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <?php 
                                                        $no=0;
                                                        foreach ($getIjin as $data) {  
                                                          
                                                        $no++;
                                                        $id =session()->get('id_user');
                                                        $id_ijin =$data['id_ajuan'];
                                                       
                                                        ?>
                                                        <tr>
                                                            <td><?=$no;?></td>
                                                            <td><?=$data['nama_ptk'];?></td>
                                                            <td><?=formatTanggal($data['tgl_pengajuan']);?></td>
                                                            <td><?=$data['alasan'];?></td>
                                                            <td>
                                                                <?php if(isset($data['file'])) { ?>
                                                                    <button class="btn btn-info btn-sm" data-toggle="modal" data-target="#file<?=$id;?>"><i class="feather icon-eye"></i></button>
                                                                
                                                                    <!-- file The Modal -->
                                                                    <div class="modal fade" id="file<?=$id?>">
                                                                    <div class="modal-dialog">
                                                                    <div class="modal-content">
                                                                                                                        
                                                                        <!-- Modal Header -->
                                                                        <div class="modal-header">
                                                                        <h4 class="modal-title">File PDF</h4>
                                                                        <button type="button" class="close" data-dismiss="modal">&times;</button>
                                                                        </div>
                                                                                                                            
                                                                        <!-- Modal body -->                              
                                                                        <div class="modal-body">
                                                                            <embed src="<?=base_url()?>/file/<?= $data['file'] ?>" frameborder="0" width="100%" height="400px">
                                                                        </div>
                                                                                                        
                                                                    </div>
                                                                    </div>
                                                                    </div>
                                                                <?php }else{ ?>
                                                                    <button class="btn btn-danger btn-sm"><i class="feather icon-eye"></i></button>
                                                                <?php } ?>
                                                            </td>
                                                            <td>
                                                                <button class="btn btn-success btn-sm" type="submit" data-toggle="modal" data-target="#approve<?=$id_ijin;?>"><i class="feather icon-check-circle"></i></button>
                                                                <button class="btn btn-danger btn-sm" type="submit" data-toggle="modal" data-target="#reject<?=$id_ijin;?>"><i class="feather icon-user-x"></i></button>
                                                            

                                                            <!-- approve The Modal -->
                                                            <div class="modal fade" id="approve<?=$id_ijin;?>">
                                                                <div class="modal-dialog">
                                                                    <div class="modal-content">
                                                                                
                                                                    <!-- Modal Header -->
                                                                    <div class="modal-header">
                                                                    <h4 class="modal-title">Approve</h4>
                                                                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                                                                    </div>
                                                                                
                                                                    <!-- Modal body -->
                                                                    <form method="post" action="<?= base_url('Pengajuanijin/prosesapprove'); ?>">
                                                                    <div class="modal-body">
                                                                    Apakah anda yakin ingin menyetujui pengajuan ijin ?
                                                                    <input type="hidden" name="id" value="<?=$id_ijin;?>">
                                                                
                                                                    <br>
                                                                    <br>
                                                                    <button type="submit" class="btn btn-danger">Approve</button>
                                                                    </div>
                                                                    </form>
                                                                    </div>
                                                                </div>
                                                            </div>

                                                            <!-- reject The Modal -->
                                                            <div class="modal fade" id="reject<?=$id_ijin;?>">
                                                                <div class="modal-dialog">
                                                                    <div class="modal-content">
                                                                                
                                                                    <!-- Modal Header -->
                                                                    <div class="modal-header">
                                                                    <h4 class="modal-title">Reject</h4>
                                                                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                                                                    </div>
                                                                                
                                                                    <!-- Modal body -->
                                                                    <form method="post" action="<?= base_url('Pengajuanijin/prosesreject'); ?>">
                                                                    <div class="modal-body">
                                                                    Apakah anda yakin ingin menolak pengajuan ijin ?
                                                                    <input type="hidden" name="id" value="<?=$id_ijin;?>">
                                                                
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
