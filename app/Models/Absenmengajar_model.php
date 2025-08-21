<?php

namespace App\Models;

use CodeIgniter\Model;

class Absenmengajar_model extends Model
{
    protected $table = 'absen_mengajar';

    public function getAbsenmengajar($bln)
    {
        return $this->db->table($this->table)
        ->select('nip,nama_ptk,nm_kegiatan,catatan,tgl_entri,id_mengajar,foto,longtitude')
        ->join('t_ptk','t_ptk.id_ptk = absen_mengajar.id_dosen')
        ->where('MONTH(tgl_entri)', $bln)
        ->get()->getResultArray();
    }
    public function getAbsenmengajardosen($bln,$id)
    {
        return $this->db->table($this->table)
        ->select('nip,nama_ptk,nm_kegiatan,catatan,tgl_entri,id_mengajar')
        ->join('t_ptk','t_ptk.id_ptk = absen_mengajar.id_dosen')
        ->where('MONTH(tgl_entri)', $bln)
        ->where('id_dosen', $id)
        ->get()->getResultArray();
    }
   
    public function saveAbsenmengajar($data)
    {
        $builder = $this->db->table($this->table);
        return $builder->insert($data);
    }
   
    public function editAbsenmengajar($data, $id)
    {
        $builder = $this->db->table($this->table);
        $builder->where('id_mengajar', $id);
        return $builder->update($data);
    }
    public function hapusAbsenmengajar($id)
    {
        $builder = $this->db->table($this->table);
        return $builder->delete(['id_mengajar' => $id]);
    }

}
