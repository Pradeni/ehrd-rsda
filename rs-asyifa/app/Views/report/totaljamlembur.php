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
                                                <li class="breadcrumb-item"><a href="#!"> Lembur</a></li>
                                                <li class="breadcrumb-item"><a href="<?= base_url($nav); ?>">Total Jam Lembur</a></li>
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
                                        <form method="post" action="<?= base_url('Lembur/totaljam'); ?>">
                                        <div class="card-body table-border-style">
                                            <div class="row">
                                                <div class="col-3">
                                                    <select class="form-control" name="bln" required>
                                                        <option>Pilih Bulan</option>
                                                        <option value="1">Januari</option>
                                                        <option value="2">Februari</option>
                                                        <option value="3">Maret</option>
                                                        <option value="4">April</option>
                                                        <option value="5">Mei</option>
                                                        <option value="6">Juni</option>
                                                        <option value="7">Juli</option>
                                                        <option value="8">Agustus</option>
                                                        <option value="9">September</option>
                                                        <option value="10">Oktober</option>
                                                        <option value="11">November</option>
                                                        <option value="12">Desember</option>
                                                    </select>
                                                </div>
                                                <div class="col-3">
                                                    <select class="form-control" name="jenis" required>
                                                        <option>Pilih Jenis Ketenagaan</option>
                                                        <option value="All">All</option>
                                                        <?php foreach ($getJenis as $data) { ?>
                                                        <option value="<?=$data['id_jenis_ptk'] ?>"><?=$data['nama_jenis_ptk'] ?></option>
                                                        <?php } ?>
                                                    </select>
                                                </div>
                                                <div class="col-3">
                                                    <select class="form-control" name="shift" required>
                                                        <option>Pilih Shift</option>
                                                        <option value="All">All</option>
                                                        <?php foreach ($getShift as $data) { ?>
                                                        <option value="<?=$data['id_shift'] ?>"><?=$data['nm_shift'] ?></option>
                                                        <?php } ?>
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
                                                <h5>Tabel Data Total jam Lembur Bulan <?=bulan($getBulan);?></h5>
                                                </div>
                                                <div class="col-md-auto">
                                                    <form class="was-validated" method="post" action="<?= base_url('Export/bulanan'); ?>">
                                                        <input type="hidden" name="bln" value="<?=$getBulan;?>">
                                                        <button class="btn btn-success btn-sm" type="submit"><i class="feather icon-external-link"></i> Export</button>
                                                    </form>
                                                </div>
                                                <div class="col-md-auto">
                                                    <a href="<?= base_url('Absensi/cetakbulanan'); ?>/?bln=<?=$getBulan;?>&jen=<?=$Jenis;?>&sh=<?=$Shift;?>" target="_blank">
                                                        <button class="btn btn-danger btn-sm" type="submit"><i class="feather icon-printer"></i> PDF</button>
                                                    </a>
                                                </div>
                                            </div>
                                            
                                        </div>
                                        <div class="card-body table-border-style">
                                            <div class="table-responsive">
                                                <table id="example" class="table table-striped table-hover">
                                                    <thead>
                                                        <tr>
                                                            <th>#</th>
                                                          
                                                            <th>Nip</th>
                                                            <th>Nama Pegawai</th>
                                                            <th>Jenis Kerja</th>
                                                            <th>Hari Biasa</th>
                                                            <th>Hari Minggu/LB Biasa</th>
                                                            <th>LB Jum-Sab</th>
                                                           
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <?php 
                                                        $no=0;
                                                        foreach ($getPegawai as $data) {  
                                                        $no++;
                                                       
                                                        $id =$data['id_ptk'];
                                                        ?>
                                                        <tr>
                                                            <td><?= $no ?></td>
                                                           
                                                            <td><?= $data['nip'] ?></td>
                                                            <td><?= $data['nama_ptk'] ?></td>
                                                            <td><?= $data['nama_jenis_ptk'] ?></td>
                                                            <td>
                                                                <?php 
                                                                $masuk = totjamefektif($id,$getBulan);
                                                                $jamlemburjam1 = totlemburhb1($id,$getBulan) - $masuk;
                                                                $tollemburhb = ($jamlemburjam1*1.5) + (totlemburhb2($id,$getBulan)*2);
                                                                if($tollemburhb>0){
                                                                    echo $tollemburhb;
                                                                }else{
                                                                    echo 0;
                                                                }

                                                                ?>
                                                                Jam
                                                            </td>
                                                            <td>
                                                                <?php 
                                                                $totlbhl1 = totlemburhl1($id,$getBulan);
                                                                $jmlhari = $totlbhl1/8;
                                                                $jam1 = $jmlhari*7;
                                                                $jam2 = $jmlhari;
                                                                $totlbhl2 = totlemburhl2($id,$getBulan);

                                                                
                                                                $totakhirlemburhl1 = ($jam1*2) + ($jam2*3) + ($totlbhl2*4);
                                                                echo $totakhirlemburhl1;
                                                                ?>
                                                                jam
                                                            </td>
                                                            <td>
                                                                <?php 
                                                                $totliburjumsab1 = totlemburlibjumsab1($id,$getBulan);
                                                                $jmlhari = $totliburjumsab1/8;
                                                                $jam1 = $jmlhari*5;
                                                                $jam2 = $jmlhari;
                                                                $jam3 = $jmlhari*2;
                                                                $totakhirlemburjs = ($jam1*2) + ($jam2*3) + ($jam3*4);
                                                                echo $totakhirlemburjs;
                                                                ?>
                                                                jam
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
