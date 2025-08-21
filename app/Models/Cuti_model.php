<?php

namespace App\Models;

use CodeIgniter\Model;

class Cuti_model extends Model
{
    protected $table = 'cuti';

    public function getCutikaryawan($id_kary,$thn)
    {
        return $this->db->table($this->table)
        ->join('t_ptk', 't_ptk.id_ptk = cuti.id_ptk')
        ->orderBy('id_cuti', 'asc')
        ->where('cuti.id_ptk', $id_kary)
        ->where('Year(tgl_cuti)', $thn)
        ->get()->getResultArray();
    }
    public function getCutikhusus($thn)
    {
        return $this->db->table($this->table)
        ->join('t_ptk', 't_ptk.id_ptk = cuti.id_ptk')
        ->orderBy('id_cuti', 'asc')
        ->where('cuti.sts_khusus', 1)
        ->where('Year(tgl_cuti)', $thn)
        ->get()->getResultArray();
    }
    public function getCutiapprove()
    {
        return $this->db->table($this->table)
        ->join('t_ptk', 't_ptk.id_ptk = cuti.id_ptk')
        ->orderBy('id_cuti', 'asc')
        ->where('sts_approve', 1)
        ->where('sts_approve_manajer', 2)
        ->where('Year(tgl_cuti)', date('Y'))
        ->get()->getResultArray();
    } 
    public function getCutiapprovebulan($bln)
    {
        return $this->db->table($this->table)
        ->join('t_ptk', 't_ptk.id_ptk = cuti.id_ptk')
        ->orderBy('id_cuti', 'asc')
        ->where('sts_approve', 2)
        ->where('sts_approve_manajer', 2)
        ->where('Year(tgl_cuti)', date('Y'))
        ->where('MONTH(tgl_cuti)', $bln)
        ->get()->getResultArray();
    }
    public function getCutirejectbulan($bln)
    {
        return $this->db->table($this->table)
        ->join('t_ptk', 't_ptk.id_ptk = cuti.id_ptk')
        ->orderBy('id_cuti', 'asc')
        ->where('sts_approve_manajer', 3)
        ->where('Year(tgl_cuti)', date('Y'))
        ->where('MONTH(tgl_cuti)', $bln)
        ->get()->getResultArray();
    }
    public function getCutiapproveman($id)
    {
        return $this->db->table($this->table)
        ->join('t_ptk', 't_ptk.id_ptk = cuti.id_ptk')
        ->join('manajer_line','manajer_line.id_ptk = cuti.id_ptk')
        ->join('manajer','manajer.id_manajer = manajer_line.id_manajer')
        ->orderBy('id_cuti', 'asc')
        ->where('sts_approve_manajer', 1)
        ->where('manajer_line.id_manajer', $id)
        ->where('Year(tgl_cuti)', date('Y'))
        ->get()->getResultArray();
    }
    
    public function getCutibulan($bln)
    {
        return $this->db->table($this->table)
        ->join('t_ptk', 't_ptk.id_ptk = cuti.id_ptk')
        ->orderBy('id_cuti', 'asc')
        ->where('MONTH(tgl_cuti)', $bln)
        ->where('Year(tgl_cuti)', date('Y'))
        ->get()->getResultArray();
    }
    public function getCutibulanthn($bln,$thn)
    {
        return $this->db->table($this->table)
        ->join('t_ptk', 't_ptk.id_ptk = cuti.id_ptk')
        ->orderBy('id_cuti', 'asc')
        ->where('MONTH(tgl_cuti)', $bln)
        ->where('Year(tgl_cuti)', $thn)
        ->get()->getResultArray();
    }
    public function getCutiperpegawai($id)
    {
        return $this->db->table($this->table)
        ->join('t_ptk', 't_ptk.id_ptk = cuti.id_ptk')
        ->join('t_user', 't_user.id_user = cuti.id_user')
        ->orderBy('id_cuti', 'asc')
        ->where('cuti.id_ptk', $id)
        ->where('Year(tgl_cuti)', date('Y'))
        ->get()->getResultArray();
    }

    public function getCutiByTanggal($tgl1 = null, $tgl2 = null, $bln = null, $thn = null)
{
    $builder = $this->db->table($this->table)
        ->join('t_ptk', 't_ptk.id_ptk = cuti.id_ptk')
        ->orderBy('id_cuti', 'asc');

    if (!empty($tgl1) && !empty($tgl2)) {
        $builder->where('tgl_cuti >=', $tgl1)
                ->where('tgl_cuti <=', $tgl2);
    }

    if (!empty($bln)) {
        $builder->where('MONTH(tgl_cuti)', $bln);
    }

    if (!empty($thn)) {
        $builder->where('YEAR(tgl_cuti)', $thn);
    }

    return $builder->get()->getResultArray();
}


    public function jumcutipertanggal($id_ptk, $tgl1, $tgl2)
{
    $result = $this->db->table('cuti')
        ->select('COALESCE(SUM(jml_cuti), 0) as total_cuti') // Gunakan COALESCE untuk mengganti NULL dengan 0
        ->where('id_ptk', $id_ptk)
        ->where('tgl_cuti >=', $tgl1)
        ->where('tgl_cuti <=', $tgl2)
        ->get()
        ->getRowArray();

    return $result['total_cuti']; // Langsung return nilai total_cuti
}


    public function saveCuti($data)
    {
        $builder = $this->db->table($this->table);
        return $builder->insert($data);
    }

    public function editCuti($data, $id)
    {
        $builder = $this->db->table($this->table);
        $builder->where('id_cuti', $id);
        return $builder->update($data);
    }


    public function hapusCuti($id)
    {
        $builder = $this->db->table($this->table);
        return $builder->delete(['id_cuti' => $id]);
    }

    
}
