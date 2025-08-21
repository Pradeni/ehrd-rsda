<?php

namespace App\Models;

use CodeIgniter\Model;

class Pendidikan_model extends Model
{
    protected $table = 'pendidikan';

    public function getPendidikan()
    {
    return $this->db->table($this->table)
        ->orderBy('id_pendidikan', 'ASC') // Mengurutkan berdasarkan id_pendidikan
        ->get()
        ->getResultArray();
    }

    public function savePendidikan($data)
    {
        $builder = $this->db->table($this->table);
        return $builder->insert($data);
    }

    public function editPendidikan($data, $id)
    {
        $builder = $this->db->table($this->table);
        $builder->where('id_pendidikan', $id);
        return $builder->update($data);
    }

    public function hapusPendidikan($id)
    {
        $builder = $this->db->table($this->table);
        return $builder->delete(['id_pendidikan' => $id]);
    }
}
