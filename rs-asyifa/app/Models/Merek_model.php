<?php

namespace App\Models;

use CodeIgniter\Model;

class Merek_model extends Model
{
    protected $table = 'r_merek_asset';

    public function getMerek()
    {
        return $this->db->table($this->table)
        ->orderBy('id_merek', 'asc')
        ->get()->getResultArray();
    }

    public function saveMerek($data)
    {
        $builder = $this->db->table($this->table);
        return $builder->insert($data);
    }

    public function editMerek($data, $id)
    {
        $builder = $this->db->table($this->table);
        $builder->where('id_merek', $id);
        return $builder->update($data);
    }


    public function hapusMerek($id)
    {
        $builder = $this->db->table($this->table);
        return $builder->delete(['id_merek' => $id]);
    }

    
}
