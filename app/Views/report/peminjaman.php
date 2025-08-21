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
                            <!-- [ breadcrumb ] end -->
                         
                            <div class="row">
                                <!-- [ static-layout ] start -->
                                <div class="col-sm-12">
                                    <div class="card">
                                        <div class="card-header">
                                            <div class="row">
                                                <div class="col-8">
                                                <h5>Tabel Peminjaman</h5>
                                                </div>
                                                <div class="col-md-auto">
                                                    <a href="<?= base_url('Reportpeminjaman/print'); ?>" target="_blank">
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
                                                            <th>Kode Asset</th>
                                                            <th>Nama Asset</th>
                                                            <th>Peminjam</th>
                                                            <th>Jumlah</th>
                                                            <th>Keterangan</th>
                                                            <th>Tanggal Pinjam</th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <?php 
                                                        $no=0;
                                                        foreach ($getPeminjaman as $data) { 
                                                        $id= $data['id_transaksi'];
                                                        $no++;
                                                       
                                                        ?>
                                                        <tr>
                                                            <td><?= $no ?></td>
                                                            <td><?=$data['kode_barang'];?></td>
                                                            <td><?=$data['nm_barang'];?></td>
                                                            <td><?=$data['nama_ptk'];?></td>
                                                            <td><?=$data['jml_pinjam'];?></td>
                                                            <td><?=$data['keterangan'];?></td>
                                                            <td><?=formatTanggal($data['tgl_transaksi']);?></td>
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
