<?php

namespace App\Models;

use CodeIgniter\Model;

class Kontrak_model extends Model
{
    protected $table = 'kontrak';

    public function getKontrak()
    {
        return $this->db->table($this->table)
        ->join('t_ptk','t_ptk.id_ptk=kontrak.id_ptk')
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        ->join('r_jenis_kontrak','r_jenis_kontrak.id_jenis_kontrak=kontrak.sts_kontrak')
        ->get()->getResultArray();
    }
    public function getKontrakdetail($id)
    {
        return $this->db->table($this->table)
        ->join('t_ptk','t_ptk.id_ptk=kontrak.id_ptk')
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        ->join('r_jenis_kontrak','r_jenis_kontrak.id_jenis_kontrak=kontrak.sts_kontrak')
        ->where('kontrak.id_ptk', $id)
        ->orderBy('kontrak_ke', 'asc')
        ->get()->getResultArray();
    }
    public function getKontrakbaru()
    {
        return $this->db->table($this->table)
        ->join('t_ptk','t_ptk.id_ptk=kontrak.id_ptk')
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        ->join('r_jenis_kontrak','r_jenis_kontrak.id_jenis_kontrak=kontrak.sts_kontrak')
        ->where('kontrak_ke', 1)
        ->get()->getResultArray();
    }
    public function getKontrakperpanjangan()
    {
        return $this->db->table($this->table)
        ->join('t_ptk','t_ptk.id_ptk=kontrak.id_ptk')
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        ->join('r_jenis_kontrak','r_jenis_kontrak.id_jenis_kontrak=kontrak.sts_kontrak')
        ->where('kontrak_ke !=', 1)
        ->groupBy('kontrak.id_ptk')
        ->get()->getResultArray();
    }
   
    public function saveKontrak($data)
    {
        $builder = $this->db->table($this->table);
        return $builder->insert($data);
    }
   
    public function editKontrak($data, $id)
    {
        $builder = $this->db->table($this->table);
        $builder->where('id_kontrak', $id);
        return $builder->update($data);
    }
    public function editKontrakaktif($data, $id, $ke)
    {
        $builder = $this->db->table($this->table);
        $builder->where('id_ptk', $id);
        $builder->where('kontrak_ke', $ke);
        return $builder->update($data);
    }
    public function hapusKontrak($id)
    {
        $builder = $this->db->table($this->table);
        return $builder->delete(['id_kontrak' => $id]);
    }
 
}
