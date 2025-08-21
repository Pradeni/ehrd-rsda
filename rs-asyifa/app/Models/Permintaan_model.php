<?php

namespace App\Models;

use CodeIgniter\Model;

class Permintaan_model extends Model
{
    protected $table = 'permintaan_asset';

    public function getPermintaan($id_kary)
    {
        return $this->db->table($this->table)
        ->select('id_permintaan,kode_barang,nm_barang,permintaan_asset.jumlah as jumlah,sts_permintaan,keterangan,tgl_permintaan')
        ->join('t_barang', 't_barang.id_barang = permintaan_asset.id_asset')
        ->join('t_ptk', 't_ptk.id_ptk = permintaan_asset.id_ptk')
        ->orderBy('id_permintaan', 'asc')
        ->where('permintaan_asset.id_ptk', $id_kary)
        ->get()->getResultArray(); 
    }
    public function getPermintaanadmin()
    {
        return $this->db->table($this->table)
        ->join('t_barang', 't_barang.id_barang = permintaan_asset.id_asset')
        ->join('t_ptk', 't_ptk.id_ptk = permintaan_asset.id_ptk')
        ->orderBy('id_permintaan', 'asc')
        ->where('sts_permintaan', 2)
        ->get()->getResultArray();
    } 
    public function getPermintaanapprove()
    {
        return $this->db->table($this->table)
        ->select('id_permintaan,kode_barang,nm_barang,nama_ptk,permintaan_asset.jumlah as jumlah,keterangan,tgl_permintaan,permintaan_asset.id_asset as id_barang')
        ->join('t_barang', 't_barang.id_barang = permintaan_asset.id_asset')
        ->join('t_ptk', 't_ptk.id_ptk = permintaan_asset.id_ptk')
        ->orderBy('id_permintaan', 'asc')
        ->where('sts_permintaan', 1)
        ->get()->getResultArray();
    }

    public function savePermintaan($data)
    {
        $builder = $this->db->table($this->table);
        return $builder->insert($data);
    }

    public function editPermintaan($data, $id)
    {
        $builder = $this->db->table($this->table);
        $builder->where('id_permintaan', $id);
        return $builder->update($data);
    }


    public function hapusPermintaan($id)
    {
        $builder = $this->db->table($this->table);
        return $builder->delete(['id_permintaan' => $id]);
    }

    
}
