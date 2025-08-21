<?php
$db = \Config\Database::connect();
$thn = date('Y'); 
$bln = date('m'); 

$id_ptk = session()->get('id_user');
?>

<script>
'use strict';
$(document).ready(function() {
    setTimeout(function() {
        $(function() {
            var options = {
                chart: {
                    height: 350,
                    type: 'bar',
                },
                plotOptions: {
                    bar: {
                        horizontal: false,
                        columnWidth: '55%',
                        endingShape: 'rounded'
                    },
                },
                dataLabels: {
                    enabled: false
                },
                colors: ["#0e9e4a", "#4680ff", "#ff5252"],
                stroke: {
                    show: true,
                    width: 2,
                    colors: ['transparent']
                },
                series: [{
                    name: 'Hadir',
                    data: [<?=jummasukblnadmin(1);?>, <?=jummasukblnadmin(2);?>, <?=jummasukblnadmin(3);?>, <?=jummasukblnadmin(4);?>, <?=jummasukblnadmin(5);?>, <?=jummasukblnadmin(6);?>, <?=jummasukblnadmin(7);?>, <?=jummasukblnadmin(8);?>, <?=jummasukblnadmin(9);?>, <?=jummasukblnadmin(10);?>, <?=jummasukblnadmin(11);?>, <?=jummasukblnadmin(12);?>]
                }, {
                    name: 'Terlambat',
                    data: [<?=jumterlambatblnadmin(1);?>, <?=jumterlambatblnadmin(2);?>, <?=jumterlambatblnadmin(3);?>, <?=jumterlambatblnadmin(4);?>, <?=jumterlambatblnadmin(5);?>, <?=jumterlambatblnadmin(6);?>, <?=jumterlambatblnadmin(7);?>, <?=jumterlambatblnadmin(8);?>, <?=jumterlambatblnadmin(9);?>, <?=jumterlambatblnadmin(10);?>, <?=jumterlambatblnadmin(11);?>, <?=jumterlambatblnadmin(12);?>]
                }, {
                    name: 'Tidak Hadir',
                    data: [<?=jumalphablnadmin(1);?>, <?=jumalphablnadmin(2);?>, <?=jumalphablnadmin(3);?>, <?=jumalphablnadmin(4);?>, <?=jumalphablnadmin(5);?>, <?=jumalphablnadmin(6);?>, <?=jumalphablnadmin(7);?>, <?=jumalphablnadmin(8);?>, <?=jumalphablnadmin(9);?>, <?=jumalphablnadmin(10);?>, <?=jumalphablnadmin(11);?>, <?=jumalphablnadmin(12);?>]
                }],
                xaxis: {
                    categories: ['Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun', 'Jul', 'Ags','Sept','Okt','Nov','Des'],
                },
                yaxis: {
                    title: {
                        text: 'Jumlah'
                    }
                },
                fill: {
                    opacity: 1

                },
                tooltip: {
                    y: {
                        formatter: function(val) {
                            return val
                        }
                    }
                }
            }
            var chart = new ApexCharts(
                document.querySelector("#bar-chart-1"),
                options
            );
            chart.render();
        });
        <?php 
        $tgl_now = date('Y-m-d');
        $tgl1 = strtotime($tgl_now);
        //jumlah kontrak aktif
        $db = \Config\Database::connect();
        $builder_ka = $db->table('kontrak');
        $builder_ka->where('akhir_kontrak >=', date('Y-m-d'));
        $builder_ka->where('sts_aktif', 1);
        $all_ka =  $builder_ka->countAllResults();

        //kontrak expired
        $builder_xp = $db->table('kontrak');
        $builder_xp->where('akhir_kontrak <', date('Y-m-d'));
        $builder_xp->where('sts_aktif', 1);
        $all_xp =  $builder_xp->countAllResults();

        //jumlah mendekati kontrak habis
        if($all_ka>0){
            $query_wr = $db->query("SELECT akhir_kontrak FROM kontrak 
            where akhir_kontrak >='$tgl_now' and sts_aktif =1");
            foreach ($query_wr->getResult() as $row) {
                $akhir_kontrak = strtotime($row->akhir_kontrak);
                $jarak = $akhir_kontrak - $tgl1;
                $hari = $jarak / 60 / 60 / 24;
                if($hari<30){
                    $jml_wr[]=1;
                }else{
                    $jml_wr[]=0;
                }
            }
            $all_wr = array_sum($jml_wr);
        }else{
            $all_wr = 0;
        }
        ?>
        $(function() {
            var options = {
                chart: {
                    height: 320,
                    type: 'pie',
                },
                labels: ['Active', 'Warning', 'Expired'],
                series: [<?= $all_ka ?>, <?= $all_wr ?>, <?= $all_xp ?>],
                colors: ["#0e9e4a", "#ffba57", "#ff5252"],
                legend: {
                    show: true,
                    position: 'bottom',
                },
                dataLabels: {
                    enabled: true,
                    dropShadow: {
                        enabled: false,
                    }
                },
                responsive: [{
                    breakpoint: 480,
                    options: {
                        legend: {
                            position: 'bottom'
                        }
                    }
                }]
            }
            var chart = new ApexCharts(
                document.querySelector("#pie-chart-1"),
                options
            );
            chart.render();
        }); 
        $(function() {
            var options = {
                chart: {
                    height: 320,
                    type: 'donut',
                },
                series: [<?= approvecutibln($bln, $thn) ?>, <?= waitingcutibln($bln, $thn) ?>, <?= rejectcutibln($bln, $thn) ?>],
                labels: ['Approve', 'Waiting', 'Reject'],
                colors: ["#0e9e4a", "#ffba57", "#ff5252"],
                legend: {
                    show: true,
                    position: 'bottom',
                },
                plotOptions: {
                    pie: {
                        donut: {
                            labels: {
                                show: true,
                                name: {
                                    show: true
                                },
                                value: {
                                    show: true
                                }
                            }
                        }
                    }
                },
                dataLabels: {
                    enabled: true,
                    dropShadow: {
                        enabled: false,
                    }
                },
                responsive: [{
                    breakpoint: 480,
                    options: {          
                        legend: {
                            position: 'bottom'
                        }
                    }
                }]
            }
            var chart = new ApexCharts(
                document.querySelector("#pie-chart-3"),
                options
            );
            chart.render();
        });
        
        });
    }, 700);
</script>