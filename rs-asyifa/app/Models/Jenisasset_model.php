<?php

namespace App\Models;

use CodeIgniter\Model;

class Jenisasset_model extends Model
{
    protected $table = 'r_jenis_asset';

    public function getJenisasset()
    {
        return $this->db->table($this->table)
        ->orderBy('id_jenis_asset', 'asc')
        ->get()->getResultArray();
    }

    public function saveJenisasset($data)
    {
        $builder = $this->db->table($this->table);
        return $builder->insert($data);
    }

    public function editJenisasset($data, $id)
    {
        $builder = $this->db->table($this->table);
        $builder->where('id_jenis_asset', $id);
        return $builder->update($data);
    }

    public function editPass($data, $id)
    {
        $builder = $this->db->table($this->table);
        $builder->where('id_Jenisasset', $id);
        return $builder->update($data);
    }

    public function hapusJenisasset($id)
    {
        $builder = $this->db->table($this->table);
        return $builder->delete(['id_jenis_asset' => $id]);
    }

    
}
