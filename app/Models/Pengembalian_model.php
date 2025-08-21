<?php

namespace App\Models;

use CodeIgniter\Model;

class Pengembalian_model extends Model
{
    protected $table = 't_transaksi';

    public function getPengembalian()
    {
        return $this->db->table($this->table)
        ->join('t_barang', 't_barang.id_barang = t_transaksi.id_barang')
        ->join('t_ptk', 't_ptk.id_ptk = t_transaksi.id_peminjam')
        ->orderBy('id_transaksi', 'asc')
        ->where('sts_transaksi', 3)
        ->get()->getResultArray();
    }

    public function getAsset()
    {
        return $this->db->table('t_barang')
        ->orderBy('id_barang', 'asc')
        ->where('sts_barang', 2)
        ->get()->getResultArray();
    }

    public function editBarang($data, $id)
    {
        $builder = $this->db->table('t_barang');
        $builder->where('id_barang', $id);
        return $builder->update($data);
    }
    
    public function getKaryawan()
    {
        return $this->db->table('t_ptk')
        ->orderBy('id_ptk', 'asc')
        ->get()->getResultArray();
    }
    public function getKondisi()
    {
        return $this->db->table('r_kondisi')
        ->orderBy('id_kondisi', 'asc')
        ->get()->getResultArray();
    }

    public function saveTransaksi($data)
    {
        $builder = $this->db->table($this->table);
        return $builder->insert($data);
    }

    public function editPengembalian($data, $id)
    {
        $builder = $this->db->table($this->table);
        $builder->where('id_transaksi', $id);
        return $builder->update($data);
    }
    public function editPengembalianstspinjam($data, $idbarang, $idpeminjam)
    {
        $builder = $this->db->table($this->table);
        $builder->where('id_barang', $idbarang);
        $builder->where('id_peminjam', $idpeminjam);
        $builder->where('sts_transaksi', 2);
        return $builder->update($data);
    }
   
    public function hapusPengembalian($id)
    {
        $builder = $this->db->table($this->table);
        return $builder->delete(['id_transaksi' => $id]);
    }

    
}
