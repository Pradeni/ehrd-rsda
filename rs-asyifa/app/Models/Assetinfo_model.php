<?php

namespace App\Models;

use CodeIgniter\Model;

class Assetinfo_model extends Model
{
    protected $table = 't_barang';

    public function getBarang()
    {
        return $this->db->table($this->table)
        ->join('r_kondisi', 'r_kondisi.id_kondisi = t_barang.id_kond', 'left')
        ->join('r_lokasi', 'r_lokasi.id_lokasi = t_barang.id_lok')
        ->join('r_jenis_asset', 'r_jenis_asset.id_jenis_asset = t_barang.id_jenis')
        ->orderBy('id_barang', 'asc')
        ->get()->getResultArray();
    }

    public function getLokasi()
    {
        return $this->db->table('r_lokasi')
        ->orderBy('id_lokasi', 'asc')
        ->get()->getResultArray();
    }

    public function getJenis()
    {
        return $this->db->table('r_jenis_asset')
        ->orderBy('id_jenis_asset', 'asc')
        ->get()->getResultArray();
    }

    public function getKondisi()
    {
        return $this->db->table('r_kondisi')
        ->orderBy('id_kondisi', 'asc')
        ->get()->getResultArray();
    }
    
}
