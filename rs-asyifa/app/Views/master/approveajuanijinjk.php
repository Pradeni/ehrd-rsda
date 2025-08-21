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
                                                <li class="breadcrumb-item"><a href="#!">Ijin</a></li>
                                                <li class="breadcrumb-item"><a href="<?= base_url($nav); ?>">Pengajuan Ijin Jam Kerja</a></li>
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
                                                <h5>Daftar Pengajuan Ijin Jam Kerja</h5>
                                                </div>
                                                
                                            </div>
                                      
                                        </div>
                                        <div class="card-body table-border-style">
                                            <div class="table-responsive">
                                                
                                                <table class="table table-hover">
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
                                                            <th>Status Approve HRD</th>
                                                            <th>Status Approve Leader</th>
                                                            <th>Approve</th>
                                                            <th>Ditolak</th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <?php 
                                                        $no=0;
                                                        foreach ($getIjin as $data) {  
                                                        $id =$data['id_ajuan'];  
                                                        $no++;
                                                        $jam1 = strtotime($data['jam1']);
                                                        $jam2 = strtotime($data['jam2']);
                                                        $selisih = $jam2 - $jam1;
                                                        $jam    =floor($selisih / (60 * 60));
                                                       
                                                        ?>
                                                        <tr>
                                                            <td><?=$no;?></td>
                                                            <td><?=formatTanggal($data['tgl_ajuan']);?></td>
                                                            <td><?= $data['nama_ptk'] ?></td>
                                                            <td><?= $data['nama_jenis_ptk'] ?></td>
                                                            <td><?=$data['jam1'];?></td>
                                                            <td><?=$data['jam2'];?></td>
                                                            <td><?=$jam;?> jam</td>
                                                            <td><?=$data['alasan'];?></td>
                                                            
                                                            <td>
                                                                <?php if($data['sts_approve']==1){ ?>
                                                                    <span class="badge badge-pill badge-info"><?= stsajuan($data['sts_approve']) ?></span>
                                                                <?php }elseif($data['sts_approve']==2){ ?>
                                                                    <span class="badge badge-pill badge-success"><?= stsajuan($data['sts_approve']) ?></span>
                                                                <?php }elseif($data['sts_approve']==3){ ?>
                                                                    <span class="badge badge-pill badge-danger"><?= stsajuan($data['sts_approve']) ?></span>
                                                                <?php } ?>
                                                            </td>
                                                            <td>
                                                                <?php if($data['sts_approve_line']==1){ ?>
                                                                    <span class="badge badge-pill badge-info"><?= stsajuan($data['sts_approve_line']) ?></span>
                                                                <?php }elseif($data['sts_approve_line']==2){ ?>
                                                                    <span class="badge badge-pill badge-success"><?= stsajuan($data['sts_approve_line']) ?></span>
                                                                <?php }elseif($data['sts_approve_line']==3){ ?>
                                                                    <span class="badge badge-pill badge-danger"><?= stsajuan($data['sts_approve_line']) ?></span>
                                                                <?php } ?>
                                                            </td>
                                                            <td align="center">
                                                                <form method="post" action="<?= base_url('Ijin/approvejk'); ?>">
                                                                    <input type="hidden" class="form-control" name="id" value="<?=$id;?>" required>   
                                                                    
                                                                    <button class="btn btn-success btn-sm" type="submit" ><i class="feather icon-check-square"></i></button>
                                                                </form>

                                                            </td>
                                                            <td align="center">
                                                               
                                                                <form method="post" action="<?= base_url('Ijin/rejectjk'); ?>">
                                                                    <input type="hidden" class="form-control" name="id" value="<?=$id;?>" required>   
                                                                    <button class="btn btn-danger btn-sm" type="submit"><i class="feather icon-x-square"></i></button>
                                                                </form>
                                                            </td>
                                                        </tr>
                                                        <?php } ?>
                                                        
                                                    </footer>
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
