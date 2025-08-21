<?php

namespace App\Models;

use CodeIgniter\Model;

class Lokasi_model extends Model
{
    protected $table = 'r_lokasi';

    public function getLokasi()
    {
        return $this->db->table($this->table)
        ->orderBy('id_lokasi', 'asc')
        ->get()->getResultArray();
    }

    public function saveLokasi($data)
    {
        $builder = $this->db->table($this->table);
        return $builder->insert($data);
    }

    public function editLokasi($data, $id)
    {
        $builder = $this->db->table($this->table);
        $builder->where('id_lokasi', $id);
        return $builder->update($data);
    }


    public function hapusLokasi($id)
    {
        $builder = $this->db->table($this->table);
        return $builder->delete(['id_lokasi' => $id]);
    }

    
}
