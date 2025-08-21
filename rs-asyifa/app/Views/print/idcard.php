
<!DOCTYPE html>
<html>
<head>
    <meta charset='utf-8'>
    <meta http-equiv='X-UA-Compatible' content='IE=edge'>
    <title>Absensi Online</title>
    <meta name='viewport' content='width=device-width, initial-scale=1'>
    <link rel='stylesheet' type='text/css' media='screen' href='main.css'>
    <script src='main.js'></script>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/css/bootstrap.min.css" integrity="sha384-Gn5384xqQ1aoWXA+058RXPxPg6fy4IWvTNh0E263XmFcJlSAwiGgFAW/dAiS6JXm" crossorigin="anonymous">
</head>
<body onload="window.print();">

<div class="card-body table-border-style">
    <div class="container">

                            <div class="row">
                                <!-- [ static-layout ] start -->
                                <div class="col-sm-12">
                                    <div class="card">
                                        
                                        <div class="card-body table-border-style">
                                            <div class="table-responsive">
                                                <table background="<?=base_url()?>/image/idcard.PNG" width="300" height="510" align="center" border="0">

                                                    <?php $no = 0;
                                                        foreach ($getPegawai as $data) {
                                                    ?>
                                                        <tr align="center">
                                                            <td>
                                                                <br>
                                                                <img class="img-radius" src="<?=base_url()?>/image/<?=$data['photo'];?>" width="100"><br><br>
                                                                <h4><?= $data['nama_ptk']?></h4><br><br>
                                                                <img src="<?=$getUri ?>" >
                                                            </td>
                                                        </tr>
                                                        
                                                        <?php 
                                                        } 
                                                        ?>
                                                    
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

</body>
</html>