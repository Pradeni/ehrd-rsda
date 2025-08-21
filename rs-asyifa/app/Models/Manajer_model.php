<?php

namespace App\Models;

use CodeIgniter\Model;

class Manajer_model extends Model
{
    protected $table = 'manajer';

    public function getManajer()
    {
        return $this->db->table($this->table)
        ->select('id_manajer,manajer.id_ptk as id_ptk,nama_ptk')
        ->join('t_ptk','t_ptk.id_ptk = manajer.id_ptk')
        ->orderBy('nama_ptk')
        ->get()->getResultArray();
    }
   
    public function saveManajer($data)
    {
        $builder = $this->db->table($this->table);
        return $builder->insert($data);
    }
   
    public function editManajer($data, $id)
    {
        $builder = $this->db->table($this->table);
        $builder->where('id_manajer', $id);
        return $builder->update($data);
    }
    public function hapusManajer($id)
    {
        $builder = $this->db->table($this->table);
        return $builder->delete(['id_manajer' => $id]);
    }

}
