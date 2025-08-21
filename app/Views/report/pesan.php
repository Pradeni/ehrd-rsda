<div class="form-group">
    <label for="exampleInputUsername1">Nama Pegawai</label>
    <input type="text" class="form-control" value="<?= $getNamaptk ?>" placeholder="result here" readonly="">
                                                    
</div>
<div class="form-group">
    <label for="exampleInputUsername1">Waktu</label>
    <input type="text" class="form-control" value="<?= hari(date('l')) ?>, <?= formatTanggal($getTgl) ?> <?= $getJam?>" readonly="">
                                                    
</div>
<div class="form-group">
    <label for="exampleInputUsername1">Status Absen</label>
    <div class="alert alert-success alert-dismissible">
       
        <center><h5><i class="icon fas fa-check"></i> <strong><?= $nmsts ?></strong></h5></center> 
    </div>                                            
</div>

