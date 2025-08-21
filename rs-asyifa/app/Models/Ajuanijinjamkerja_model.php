<?php

namespace App\Models;

use CodeIgniter\Model;

class Ajuanijinjamkerja_model extends Model
{
    protected $table = 'ajuan_ijin_jamkerja';

    public function getAjuanjamkerjakaryawan($id)
    {
        return $this->db->table($this->table)
        ->select('t_ptk.id_jenis_ptk as id_jenis_ptk,nip,nik,nama_ptk,nama_jenis_ptk,tgl_ajuan,alasan,id_ajuan,sts_approve,sts_approve_line,jam1,jam2')
        ->join('t_ptk','t_ptk.id_ptk = ajuan_ijin_jamkerja.id_ptk')
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        ->where('ajuan_ijin_jamkerja.id_ptk', $id)
        ->get()->getResultArray();
    }
    
    public function getAjuanjamkerja()
    {
        return $this->db->table($this->table)
        ->select('t_ptk.id_jenis_ptk as id_jenis_ptk,nip,nik,nama_ptk,nama_jenis_ptk,tgl_ajuan,alasan,id_ajuan,sts_approve,sts_approve_line,jam1,jam2')
        ->join('t_ptk','t_ptk.id_ptk = ajuan_ijin_jamkerja.id_ptk')
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        ->where('ajuan_ijin_jamkerja.sts_approve', 2)
        ->where('ajuan_ijin_jamkerja.sts_approve_line', 2)
        ->get()->getResultArray();
    }
    public function getAjuanjamkerjatgl($tgl1,$tgl2)
    {
        return $this->db->table($this->table)
        ->select('t_ptk.id_jenis_ptk as id_jenis_ptk,nip,nik,nama_ptk,nama_jenis_ptk,tgl_ajuan,alasan,id_ajuan,sts_approve,sts_approve_line,jam1,jam2')
        ->join('t_ptk','t_ptk.id_ptk = ajuan_ijin_jamkerja.id_ptk')
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        ->where('ajuan_ijin_jamkerja.sts_approve', 2)
        ->where('ajuan_ijin_jamkerja.sts_approve_line', 2)
        ->where('tgl_ajuan >=', $tgl1)
        ->where('tgl_ajuan <=', $tgl2)
        ->get()->getResultArray();
    }
    public function getAjuanjamkerjaapprove()
    {
        return $this->db->table($this->table)
        ->select('t_ptk.id_jenis_ptk as id_jenis_ptk,nip,nik,nama_ptk,nama_jenis_ptk,tgl_ajuan,alasan,id_ajuan,sts_approve,sts_approve_line,jam1,jam2')
        ->join('t_ptk','t_ptk.id_ptk = ajuan_ijin_jamkerja.id_ptk')
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        ->where('ajuan_ijin_jamkerja.sts_approve', 1)
        ->where('ajuan_ijin_jamkerja.sts_approve_line', 2)
        ->get()->getResultArray();
    }
    public function getAjuanjamkerjaline($id)
    {
        return $this->db->table($this->table)
        ->select('t_ptk.id_jenis_ptk as id_jenis_ptk,nip,nik,nama_ptk,nama_jenis_ptk,tgl_ajuan,alasan,id_ajuan,sts_approve,sts_approve_line,jam1,jam2')
        ->join('t_ptk','t_ptk.id_ptk = ajuan_ijin_jamkerja.id_ptk')
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        ->join('manajer_line','manajer_line.id_ptk = ajuan_ijin_jamkerja.id_ptk')
        ->join('manajer','manajer.id_manajer = manajer_line.id_manajer')
        ->where('ajuan_ijin_jamkerja.sts_approve', 1)
        ->where('ajuan_ijin_jamkerja.sts_approve_line', 1)
        ->where('manajer_line.id_manajer', $id)
        ->get()->getResultArray();
    }
    
    public function saveAjuanijinjamkerja($data)
    {
        $builder = $this->db->table($this->table);
        return $builder->insert($data);
    } 
   
    public function editAjuanijinjamkerja($data, $id)
    {
        $builder = $this->db->table($this->table);
        $builder->where('id_ajuan', $id);
        return $builder->update($data);
    }
    public function hapusAjuanijinjamkerja($id)
    {
        $builder = $this->db->table($this->table);
        return $builder->delete(['id_ajuan' => $id]);
    }
}
