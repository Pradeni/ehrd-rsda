<?php

namespace App\Models;
use CodeIgniter\Database\BaseBuilder;
use CodeIgniter\Model;

class Manajerline_model extends Model
{
    protected $table = 'manajer_line';

    public function getMManajerline($id)
    {
        return $this->db->table($this->table)
        ->select('id_line,manajer_line.id_ptk as id_ptk,nama_ptk')
        ->join('t_ptk','t_ptk.id_ptk = manajer_line.id_ptk')
        ->WhereNotIn('manajer_line.id_ptk', static function (BaseBuilder $builder) {
            $builder->select('id_ptk')->from('t_anggota_shift');
        })
        ->where('id_manajer', $id)
        ->orderBy('nama_ptk')
        ->get()->getResultArray();
    }
   
    public function saveManajerline($data)
    {
        $builder = $this->db->table($this->table);
        return $builder->insert($data);
    }
   
    public function editManajerline($data, $id)
    {
        $builder = $this->db->table($this->table);
        $builder->where('id_liner', $id);
        return $builder->update($data);
    }
    public function hapusManajerline($id)
    {
        $builder = $this->db->table($this->table);
        return $builder->delete(['id_line' => $id]);
    }
    public function hapusManajerlineall($id)
    {
        $builder = $this->db->table($this->table);
        return $builder->delete(['id_manajer' => $id]);
    }

}
