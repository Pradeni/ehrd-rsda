<?php

namespace App\Models;

use CodeIgniter\Model;

class Penghapusan_model extends Model
{
    protected $table = 't_transaksi';

    public function getPenghapusan()
    {
        return $this->db->table($this->table)
        ->join('t_barang', 't_barang.id_barang = t_transaksi.id_barang')
        ->orderBy('id_transaksi', 'asc')
        ->where('sts_transaksi', 4)
        ->get()->getResultArray();
    }

    public function getAsset()
    {
        return $this->db->table('t_barang')
        ->orderBy('id_barang', 'asc')
        ->where('sts_barang', 1)
        ->get()->getResultArray();
    }

    public function saveTransaksi($data)
    {
        $builder = $this->db->table($this->table);
        return $builder->insert($data);
    }

    public function editPenghapusan($data, $id)
    {
        $builder = $this->db->table($this->table);
        $builder->where('id_transaksi', $id);
        return $builder->update($data);
    }

    public function editBarang($data, $id)
    {
        $builder = $this->db->table('t_barang');
        $builder->where('id_barang', $id);
        return $builder->update($data);
    }


    public function hapusPenghapusan($id)
    {
        $builder = $this->db->table($this->table);
        return $builder->delete(['id_transaksi' => $id]);
    }

    
}
