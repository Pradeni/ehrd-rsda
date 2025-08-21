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
                                            <li class="breadcrumb-item"><a href="#!">Master</a></li>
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
                                                <h5>Tabel Data Dokter</h5>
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
                                                <center><h5><i class="icon fas fa-times"></i> Data gagal <strong><?= session()->getFlashdata('error'); ?></strong></h5></center> 
                                            </div>
                                        <?php endif; ?>
                                    </div>
                                    <div class="card-body table-border-style">
                                        <div class="table-responsive">
                                            <table id="example" class="table table-striped table-hover">
                                                <thead>
                                                    <tr>
                                                        <th>#</th>
                                                        <th>NIP</th>
                                                        <th>Nama</th>
                                                        <th>NIK</th>
                                                        <th>Jenis Kelamin</th>
                                                        <th>SIP</th>
                                                        <th>Tempat Lahir</th>
                                                        <th>Tanggal Lahir</th>
                                                        <th>Alamat</th>
                                                        <th>No. HP</th>
                                                        <th>Spesialis</th>
                                                        <th>Tanggal Join</th>
                                                        <th>Aksi</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <?php 
                                                    $no = 0;
                                                    foreach ($dokter as $data) {  
                                                        $no++;
                                                    ?>
                                                    <tr>
                                                        <td><?= $no ?></td>
                                                        <td><?= esc($data['nip']); ?></td>
                                                        <td><?= esc($data['nama']); ?></td>
                                                        <td><?= esc($data['nik']); ?></td>
                                                        <td><?= esc($data['jenis_kelamin'] == 'L' ? 'Laki-laki' : 'Perempuan'); ?></td>
                                                        <td><?= esc($data['sip']); ?></td>
                                                        <td><?= esc($data['tempat_lahir']); ?></td>
                                                        <td><?= esc($data['tgl_lahir']); ?></td>
                                                        <td><?= esc($data['alamat']); ?></td>
                                                        <td><?= esc($data['no_hp']); ?></td>
                                                        <td><?= esc($data['spesialis']); ?></td>
                                                        <td><?= esc($data['tgl_join']); ?></td>
                                                        <td>
                                                            <a href="<?= site_url('dokter/edit/'.$data['id_dokter']); ?>" class="btn btn-warning btn-sm">Edit</a>
                                                            <a href="<?= site_url('dokter/delete/'.$data['id_dokter']); ?>" class="btn btn-danger btn-sm" onclick="return confirm('Apakah Anda yakin ingin menghapus data ini?');">Hapus</a>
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

<!-- Modal Tambah Dokter -->
<div class="modal fade" id="add" tabindex="-1" role="dialog" aria-labelledby="addDokterModalLabel" aria-hidden="true">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <form action="<?= site_url('dokter/create'); ?>" method="post">
                <?= csrf_field() ?>
                <div class="modal-header">
                    <h5 class="modal-title" id="addDokterModalLabel">Tambah Dokter</h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body">
                    <label for="nip">NIP:</label>
                    <input type="text" name="nip" id="nip" class="form-control" required>

                    <label for="nama">Nama:</label>
                    <input type="text" name="nama" id="nama" class="form-control" required>

                    <label for="nik">NIK:</label>
                    <input type="text" name="nik" id="nik" class="form-control">

                    <label for="jenis_kelamin">Jenis Kelamin:</label>
                    <select name="jenis_kelamin" id="jenis_kelamin" class="form-control" required>
                        <option value="L">Laki-laki</option>
                        <option value="P">Perempuan</option>
                    </select>

                    <label for="sip">SIP:</label>
                    <input type="text" name="sip" id="sip" class="form-control">

                    <label for="tempat_lahir">Tempat Lahir:</label>
                    <input type="text" name="tempat_lahir" id="tempat_lahir" class="form-control">

                    <label for="tgl_lahir">Tanggal Lahir:</label>
                    <input type="date" name="tgl_lahir" id="tgl_lahir" class="form-control">

                    <label for="alamat">Alamat:</label>
                    <textarea name="alamat" id="alamat" class="form-control"></textarea>

                    <label for="no_hp">No. HP:</label>
                    <input type="text" name="no_hp" id="no_hp" class="form-control">

                    <label for="spesialis">Spesialis:</label>
                    <input type="text" name="spesialis" id="spesialis" class="form-control">

                    <label for="tgl_join">Tanggal Join:</label>
                    <input type="date" name="tgl_join" id="tgl_join" class="form-control">
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Tutup</button>
                    <button type="submit" class="btn btn-primary">Tambah</button>
                </div>
            </form>
        </div>
    </div>
</div>
<!-- Modal Tambah Dokter End -->
