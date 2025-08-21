<?php

namespace App\Models;

use CodeIgniter\Model;

class Ajuangantishift_model extends Model
{
    protected $table = 'ajuan_ganti_shift';

    public function getAjuangantishiftkaryawan($id)
    {
        return $this->db->table($this->table)
        ->select('t_ptk.id_jenis_ptk as id_jenis_ptk,nip,nik,nama_ptk,nama_jenis_ptk,tgl_ajuan,alasan,id_ajuan,sts_approve,sts_approve_line,nm_shift')
        ->join('t_ptk','t_ptk.id_ptk = ajuan_ganti_shift.id_ptk')
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        ->join('r_shift', 'r_shift.id_shift = ajuan_ganti_shift.id_shift')
        ->where('ajuan_ganti_shift.id_ptk', $id)
        ->get()->getResultArray();
    }
    
    public function getAjuangantishift()
    {
        return $this->db->table($this->table)
        ->select('t_ptk.id_jenis_ptk as id_jenis_ptk,nip,nik,nama_ptk,nama_jenis_ptk,tgl_ajuan,alasan,id_ajuan,sts_approve,sts_approve_line,nm_shift')
        ->join('t_ptk','t_ptk.id_ptk = ajuan_ganti_shift.id_ptk')
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        ->join('r_shift', 'r_shift.id_shift = ajuan_ganti_shift.id_shift')
        ->where('ajuan_ganti_shift.sts_approve', 2)
        ->where('ajuan_ganti_shift.sts_approve_line', 2)
        ->get()->getResultArray();
    }
    public function getAjuangantishifttgl($tgl1,$tgl2)
    {
        return $this->db->table($this->table)
        ->select('t_ptk.id_jenis_ptk as id_jenis_ptk,nip,nik,nama_ptk,nama_jenis_ptk,tgl_ajuan,alasan,id_ajuan,sts_approve,sts_approve_line,nm_shift')
        ->join('t_ptk','t_ptk.id_ptk = ajuan_ganti_shift.id_ptk')
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        ->join('r_shift', 'r_shift.id_shift = ajuan_ganti_shift.id_shift')
        ->where('ajuan_ganti_shift.sts_approve', 2)
        ->where('ajuan_ganti_shift.sts_approve_line', 2)
        ->where('tgl_ajuan >=', $tgl1)
        ->where('tgl_ajuan <=', $tgl2)
        ->get()->getResultArray();
    }
    public function getAjuangantishiftapprove()
    {
        return $this->db->table($this->table)
        ->select('t_ptk.id_jenis_ptk as id_jenis_ptk,nip,nik,nama_ptk,nama_jenis_ptk,tgl_ajuan,alasan,id_ajuan,sts_approve,sts_approve_line,nm_shift,ajuan_ganti_shift.id_shift as id_shift,ajuan_ganti_shift.id_ptk as id_ptk')
        ->join('t_ptk','t_ptk.id_ptk = ajuan_ganti_shift.id_ptk')
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        ->join('r_shift', 'r_shift.id_shift = ajuan_ganti_shift.id_shift')
        ->where('ajuan_ganti_shift.sts_approve', 1)
        ->where('ajuan_ganti_shift.sts_approve_line', 2)
        ->get()->getResultArray();
    }
    public function getAjuangantishiftline($id)
    {
        return $this->db->table($this->table)
        ->select('t_ptk.id_jenis_ptk as id_jenis_ptk,nip,nik,nama_ptk,nama_jenis_ptk,tgl_ajuan,alasan,id_ajuan,sts_approve,sts_approve_line,nm_shift,ajuan_ganti_shift.id_shift as id_shift,ajuan_ganti_shift.id_ptk as id_ptk')
        ->join('t_ptk','t_ptk.id_ptk = ajuan_ganti_shift.id_ptk')
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        ->join('r_shift', 'r_shift.id_shift = ajuan_ganti_shift.id_shift')
        ->join('manajer_line','manajer_line.id_ptk = ajuan_ganti_shift.id_ptk')
        ->join('manajer','manajer.id_manajer = manajer_line.id_manajer')
        ->where('ajuan_ganti_shift.sts_approve', 1)
        ->where('ajuan_ganti_shift.sts_approve_line', 1)
        ->where('manajer_line.id_manajer', $id)
        ->get()->getResultArray();
    }
    
    public function saveAjuangantishift($data)
    {
        $builder = $this->db->table($this->table);
        return $builder->insert($data);
    } 
   
    public function editAjuangantishift($data, $id)
    {
        $builder = $this->db->table($this->table);
        $builder->where('id_ajuan', $id);
        return $builder->update($data);
    }
    public function hapusAjuangantishift($id)
    {
        $builder = $this->db->table($this->table);
        return $builder->delete(['id_ajuan' => $id]);
    }
}
