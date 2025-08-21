<?php

namespace App\Models;

use CodeIgniter\Model;

class Printasset_model extends Model
{
    protected $table = 't_barang';

    public function getPrintasset()
    {
        return $this->db->table($this->table)
        ->join('r_kondisi', 'r_kondisi.id_kondisi = t_barang.id_kond', 'left')
        ->join('r_lokasi', 'r_lokasi.id_lokasi = t_barang.id_lok')
        ->join('r_jenis_asset', 'r_jenis_asset.id_jenis_asset = t_barang.id_jenis')
        ->orderBy('id_barang', 'asc')
        ->get()->getResultArray();
    }

   
}
