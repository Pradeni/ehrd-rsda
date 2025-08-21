<!-- Load Stylesheet & Library -->
<link rel="stylesheet" href="https://cdn.datatables.net/1.13.6/css/dataTables.bootstrap4.min.css">
<link rel="stylesheet" href="https://cdn.datatables.net/buttons/2.3.6/css/buttons.dataTables.min.css">

<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>
<script src="https://cdn.datatables.net/buttons/2.3.6/js/dataTables.buttons.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jszip/3.10.1/jszip.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/xlsx/dist/xlsx.full.min.js"></script>
<script src="https://cdn.datatables.net/buttons/2.3.6/js/buttons.html5.min.js"></script>

<!-- [ Main Content ] -->
<div class="pcoded-main-container">
    <div class="pcoded-content">
        <div class="page-wrapper">
            <div class="page-header">
                <div class="row align-items-center">
                    <div class="col-md-12">
                        <h5 class="m-b-10"><?= $title; ?></h5>
                        <ul class="breadcrumb">
                            <li class="breadcrumb-item"><a href="<?= base_url('Home'); ?>"><i class="feather icon-home"></i></a></li>
                            <li class="breadcrumb-item"><a href="#!"> Info Absensi</a></li>
                            <li class="breadcrumb-item"><a href="<?= base_url($nav); ?>"><?= $nav; ?></a></li>
                        </ul>
                    </div>
                </div>
            </div>

            <div class="row">
                <!-- Filter Data -->
                <div class="col-sm-12">
                    <div class="card">
                        <div class="card-header">
                            <h5>Filter Data Berdasarkan Tanggal Awal dan Akhir</h5>
                        </div>
                        <form method="post" action="<?= base_url('Absensi/pertanggal'); ?>">
                            <div class="card-body">
                                <div class="row">
                                    <div class="col-2">
                                        <input type="date" class="form-control" name="tgl1" required>
                                    </div>
                                    <div class="col-2">
                                        <input type="date" class="form-control" name="tgl2" required>
                                    </div>
                                    <div class="col-3">
                                        <select class="form-control" name="jenis" required>
                                            <option>Pilih Jabatan</option>
                                            <option value="All">All</option>
                                            <?php foreach ($getJenis as $data) { ?>
                                            <option value="<?= $data['id_jenis_ptk'] ?>"><?= $data['nama_jenis_ptk'] ?></option>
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
            </div>

            <?php if ($Jenis > 0 || $Jenis == "All") { ?>
            <div class="row">
                <div class="col-sm-12">
                    <div class="card">
                        <div class="card-header">
                            <h5>Data Absensi Dari <?= formatTanggal($getTanggal1); ?> s/d <?= formatTanggal($getTanggal2); ?></h5>
                            <button id="exportExcel" class="btn btn-success float-right">Export Excel</button>
                        </div>
                        <div class="card-body">
                            <div class="table-responsive">
                                <table id="example2" class="table table-striped table-hover">
                                    <thead>
                                        <tr>
                                            <th>#</th>
                                            <th>Nomor Finger</th>
                                            <th>Nip</th>
                                            <th>Nama Pegawai</th>
                                            <th>Jenis Kerja</th>
                                            <th>Masuk</th>
                                            <th>Terlambat</th>
                                            <th>Sakit</th>
                                            <th>Izin</th>
                                            <th>Alpha</th>
                                            <th>Cuti</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <?php 
                                        $no = 0;
                                        foreach ($getPegawai as $data) {  
                                            $no++;
                                            $id = $data['id_ptk'];
                                        ?>
                                        <tr>
                                            <td><?= $no ?></td>
                                            <td><?= $data['nomor_absensi'] ?></td>
                                            <td><?= $data['nip'] ?></td>
                                            <td><?= $data['nama_ptk'] ?></td>
                                            <td><?= $data['nama_jenis_ptk'] ?></td>
                                            <td><?= jummasukpertanggal($id, $getTanggal1, $getTanggal2) ?></td>
                                            <td><?= jumterlambatpertanggal($id, $getTanggal1, $getTanggal2) ?></td>
                                            <td><?= jumsakitpertanggal($id, $getTanggal1, $getTanggal2) ?></td>
                                            <td><?= jumizinpertanggal($id, $getTanggal1, $getTanggal2) ?></td>
                                            <td><?= jumalphapertanggal($id, $getTanggal1, $getTanggal2) ?></td>
                                            <td><?= $cutiModel->jumcutipertanggal($data['id_ptk'], $getTanggal1, $getTanggal2) ?></td>

                                        </tr>    
                                        <?php } ?> 
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <?php } ?>
        </div>
    </div>
</div>

<script>
$(document).ready(function() {
    let table = $('#example2').DataTable({
        "paging": true, // Paging tetap diaktifkan
        "ordering": true,
        "info": true,
        "searching": true,
        "retrieve": true,
        "pageLength": 10, // Menampilkan 10 data per halaman
        "language": {
            "paginate": {
                "previous": "<",
                "next": ">"
            }
        }
    });

    // Tombol Export Excel
    document.getElementById('exportExcel').addEventListener('click', function() {
        // Ambil semua data dari DataTables API
        let data = table.rows({ search: 'applied' }).data().toArray();

        // Buat tabel HTML sementara
        let tableHTML = '<table border="1"><thead><tr>';
        $('#example2 thead tr th').each(function() {
            tableHTML += '<th>' + $(this).text() + '</th>';
        });
        tableHTML += '</tr></thead><tbody>';

        // Tambahkan data dari DataTables ke tabel HTML sementara
        data.forEach(row => {
            tableHTML += '<tr>';
            row.forEach(cell => {
                tableHTML += '<td>' + cell + '</td>';
            });
            tableHTML += '</tr>';
        });

        tableHTML += '</tbody></table>';

        // Konversi tabel HTML ke Excel
        let wb = XLSX.utils.table_to_book($(tableHTML)[0], { sheet: "Sheet1" });
        XLSX.writeFile(wb, 'Data_Absensi.xlsx');
    });
});
</script>
