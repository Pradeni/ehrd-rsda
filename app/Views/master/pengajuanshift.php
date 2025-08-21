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
                                            <li class="breadcrumb-item">
                                                <a href="<?= base_url('Home'); ?>">
                                                    <i class="feather icon-home"></i>
                                                </a>
                                            </li>
                                            <li class="breadcrumb-item">
                                                <a href="<?= base_url($nav); ?>"><?=$nav;?></a>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <!-- [ breadcrumb ] end -->
                        <div class="row"> 
                            <div class="col-sm-4">
                                <div class="card">
                                    <div class="card-body">
                                        <h4 class="card-title">Pengajuan Ganti Shift</h4>
                                        <form class="was-validated" action="<?= base_url('Pengajuanshift/add'); ?>" method="post">
                                            <div class="form-group">
                                                <label>Pilih Shift</label>
                                                <select class="form-control" name="id_shift">
                                                    <option>Pilih</option>
                                                    <option value="99">Libur</option>
                                                    <?php foreach ($getShift as $data) { ?>
                                                        <option value="<?=$data['id_shift'];?>"><?=$data['nm_shift'];?></option>
                                                    <?php } ?>
                                                </select>
                                            </div>
                                            <div class="form-group">
                                                <label>Tanggal Pengajuan</label>
                                                <input type="date" name="tgl" class="form-control" required>
                                            </div>
                                            <div class="form-group">
                                                <label>Alasan</label>
                                                <input type="text" name="alasan" class="form-control" required>
                                            </div>
                                            <button type="submit" class="btn btn-danger">Save</button>
                                        </form>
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