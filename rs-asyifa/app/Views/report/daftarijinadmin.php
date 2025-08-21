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
                                               
                                                <li class="breadcrumb-item"><a href="<?= base_url($nav); ?>">Report ijin</a></li>
                                            </ul>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <!-- [ breadcrumb ] end -->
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
                                        <form method="post" action="<?= base_url('Ijin/report'); ?>">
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
                            <!-- [ Main Content ] start -->
                            <div class="row">
                               
                                <div class="col-sm-12">
                                    <div class="card">
                                        <div class="card-header">
                                            <div class="row">
                                                <div class="col-10">
                                                <h5>Daftar ijin</h5>
                                                </div>
                                                
                                            </div>
                                      
                                        </div>
                                        <div class="card-body table-border-style">
                                            <div class="table-responsive">
                                          
                                                <table class="table table-hover" id="example2">
                                                    <thead>
                                                        <tr>
                                                            <th>#</th>
                                                            <th>Tanggal Ijin</th>
                                                            <th>Tgl Approve HRD</th>
                                                            <th>Tgl Approve Man</th>
                                                            <th>Alasan</th>
                                                            <th>File</th>
                                                            <th>Status</th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <?php 
                                                        $no=0;
                                                        foreach ($getIjin as $data) {  
                                                          
                                                        $no++;
                                                        $id =session()->get('id_user');
                                                        $idajuan = $data['id_ajuan'];
                                                       
                                                        ?>
                                                        <tr>
                                                            <td><?=$no;?></td>
                                                            <td><?=formatTanggal($data['tgl_pengajuan']);?></td>
                                                            <td>
                                                                <?php 
                                                                if($data['tgl_approve']=='0000-00-00' || empty($data['tgl_approve'])){
                                                                    echo "";
                                                                }else{
                                                                    echo formatTanggal($data['tgl_approve']);
                                                                }
                                                                ?>
                                                              
                                                            </td>
                                                            <td>
                                                                <?php 
                                                                if($data['tgl_approve_line']=='0000-00-00' || empty($data['tgl_approve_line'])){
                                                                    echo "";
                                                                }else{
                                                                    echo formatTanggal($data['tgl_approve_line']);
                                                                }
                                                                ?>
                                                              
                                                            </td>
                                                            <td><?=$data['alasan'];?></td>
                                                            <td>
                                                                <?php if(isset($data['file'])) { ?>
                                                                    <button class="btn btn-info btn-sm" data-toggle="modal" data-target="#file<?=$idajuan;?>"><i class="feather icon-eye"></i></button>
                                                                
                                                                    <!-- file The Modal -->
                                                                    <div class="modal fade" id="file<?=$idajuan?>">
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
                                                                <?php if($data['sts_ajuan']==1){ ?>
                                                                    <span class="badge badge-pill badge-info"><?= stsajuan($data['sts_ajuan']) ?></span>
                                                                <?php }elseif($data['sts_ajuan']==2){ ?>
                                                                    <span class="badge badge-pill badge-success"><?= stsajuan($data['sts_ajuan']) ?></span>
                                                                <?php }elseif($data['sts_ajuan']==3){ ?>
                                                                    <span class="badge badge-pill badge-danger"><?= stsajuan($data['sts_ajuan']) ?></span>
                                                                <?php } ?>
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
