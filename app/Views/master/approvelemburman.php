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
                                                <h5>Approve Lembur</h5>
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
                                                            <th>Tanggal Lembur</th>
                                                            <th>Jam</th>
                                                            <th>Total Jam</th>
                                                            <th>Alasan</th>
                                                            <th>Approve</th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <?php 
                                                        $no=0;
                                                        foreach ($getLembur as $data) {  
                                                          
                                                        $no++;
                                                        $id =session()->get('id_user');
                                                        $id_lembur =$data['id_ajuan'];
                                                       
                                                        ?>
                                                        <tr>
                                                            <td><?=$no;?></td>
                                                            <td><?=$data['nama_ptk'];?></td>
                                                            <td><?=formatTanggal($data['tgl_pengajuan']);?></td>
                                                            <td>
                                                            <?php 
                                                            $jam1 = strtotime($data['jam1']);
                                                            $jam2 = strtotime($data['jam2']);
                                                            $selisih = $jam2 - $jam1;

                                                            // Jika lembur melewati tengah malam
                                                            if ($selisih < 0) {
                                                                $selisih += 24 * 3600; // Tambahkan 24 jam (dalam detik)
                                                            }

                                                            // Konversi selisih ke jam dan menit
                                                            $totalJam = floor($selisih / 3600);
                                                            $totalMenit = floor(($selisih % 3600) / 60);

                                                            // Kurangi 1 jam dari total durasi
                                                            $totalJam -= 1;

                                                            // Tampilkan jam dan menit
                                                            echo $totalJam . " jam " . $totalMenit . " menit";
                                                            ?>
                                                            </td>
                                                            <td><?=$data['jam1'];?> - <?=$data['jam2'];?></td>
                                                            
                                                            <td><?=$data['alasan'];?></td>
                                                            <td>
                                                                <button class="btn btn-success btn-sm" type="submit" data-toggle="modal" data-target="#approve<?=$id_lembur;?>"><i class="feather icon-check-circle"></i></button>
                                                                <button class="btn btn-danger btn-sm" type="submit" data-toggle="modal" data-target="#reject<?=$id_lembur;?>"><i class="feather icon-user-x"></i></button>

                                                            <!-- approve The Modal -->
                                                            <div class="modal fade" id="approve<?=$id_lembur;?>">
                                                                <div class="modal-dialog">
                                                                    <div class="modal-content">
                                                                                
                                                                    <!-- Modal Header -->
                                                                    <div class="modal-header">
                                                                    <h4 class="modal-title">Approve</h4>
                                                                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                                                                    </div>
                                                                                
                                                                    <!-- Modal body -->
                                                                    <form method="post" action="<?= base_url('Pengajuanlembur/prosesapprove'); ?>">
                                                                    <div class="modal-body">
                                                                    Apakah anda yakin ingin menyetujui pengajuan lembur ?
                                                                    <input type="hidden" name="id" value="<?=$id_lembur;?>">
                                                                
                                                                    <br>
                                                                    <br>
                                                                    <button type="submit" class="btn btn-danger">Approve</button>
                                                                    </div>
                                                                    </form>
                                                                    </div>
                                                                </div>
                                                            </div>

                                                            <!-- reject The Modal -->
                                                            <div class="modal fade" id="reject<?=$id_lembur;?>">
                                                                <div class="modal-dialog">
                                                                    <div class="modal-content">
                                                                                
                                                                    <!-- Modal Header -->
                                                                    <div class="modal-header">
                                                                    <h4 class="modal-title">Reject</h4>
                                                                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                                                                    </div>
                                                                                
                                                                    <!-- Modal body -->
                                                                    <form method="post" action="<?= base_url('Pengajuanlembur/prosesreject'); ?>">
                                                                    <div class="modal-body">
                                                                    Apakah anda yakin ingin menolak pengajuan lembur ?
                                                                    <input type="hidden" name="id" value="<?=$id_lembur;?>">
                                                                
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
