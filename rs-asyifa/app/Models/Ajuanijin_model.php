<?php

namespace App\Models;

use CodeIgniter\Model;

class Ajuanijin_model extends Model
{
    protected $table = 'ajuan_ijin';

    public function getAjuanijin($id)
    {
        return $this->db->table($this->table)
        ->select('t_ptk.id_jenis_ptk as id_jenis_ptk,nip,nik,nama_ptk,nama_jenis_ptk,tgl_pengajuan,tgl_approve,tgl_approve_line,alasan,id_ajuan,sts_ajuan,sts_approve_line,file,sts_ijin')
        ->join('t_ptk','t_ptk.id_ptk = ajuan_ijin.id_ptk')
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        ->where('ajuan_ijin.id_ptk', $id)
        ->get()->getResultArray();
    }
    
    public function getAjuan()
    {
        return $this->db->table($this->table)
        ->select('ajuan_ijin.id_ptk as id_ptk,t_ptk.id_jenis_ptk as id_jenis_ptk,nip,nomor_absensi,nik,nama_ptk,nama_jenis_ptk,tgl_pengajuan,tgl_approve,alasan,id_ajuan,sts_ajuan,file,sts_ijin,no_hp')
        ->join('t_ptk','t_ptk.id_ptk = ajuan_ijin.id_ptk')
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        ->where('ajuan_ijin.sts_ajuan', 1)
        ->get()->getResultArray();
    }
    public function getAjuanijintgl($tgl1,$tgl2)
    {
        return $this->db->table($this->table)
        ->select('t_ptk.id_jenis_ptk as id_jenis_ptk,nip,nik,nama_ptk,nama_jenis_ptk,tgl_pengajuan,tgl_approve,alasan,id_ajuan,sts_ajuan,tgl_approve_line')
        ->join('t_ptk','t_ptk.id_ptk = ajuan_ijin.id_ptk')
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        ->where('ajuan_ijin.tgl_pengajuan >=', $tgl1)
        ->where('ajuan_ijin.tgl_pengajuan <=', $tgl2)
        ->where('ajuan_ijin.sts_ajuan', 2)
        ->orderby('tgl_pengajuan', 'Desc')
        ->get()->getResultArray();
    }
    public function getAjuanijinapproveman($id)
    {
        return $this->db->table($this->table)
        ->select('id_ajuan,nama_ptk,tgl_pengajuan,alasan,file')
        ->join('t_ptk', 't_ptk.id_ptk = ajuan_ijin.id_ptk')
        ->join('manajer_line','manajer_line.id_ptk = ajuan_ijin.id_ptk')
        ->join('manajer','manajer.id_manajer = manajer_line.id_manajer')
        ->orderBy('id_ajuan', 'asc')
        ->where('sts_approve_line', 1)
        ->where('manajer_line.id_manajer', $id)
        ->get()->getResultArray();
    }
    public function getAjuanijinapprove()
    { 
        return $this->db->table($this->table)
        ->select('ajuan_ijin.id_ptk as id_ptk, t_ptk.id_jenis_ptk as id_jenis_ptk,nip,nik,nama_ptk,nama_jenis_ptk,tgl_pengajuan,tgl_approve,alasan,id_ajuan,sts_ajuan,t_anggota_shift.id_shift as id_shift,jam_pulang,jam1,jam2')
        ->join('t_ptk','t_ptk.id_ptk = ajuan_ijin.id_ptk')
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        ->join('t_anggota_shift', 'ajuan_ijin.id_ptk = t_anggota_shift.id_ptk')
        ->join('r_shift', 't_anggota_shift.id_shift = r_shift.id_shift')
        ->where('ajuan_ijin.sts_ajuan', 2)
        ->get()->getResultArray();
    } 
    public function getAjuanijinperpegawai($id)
    {
        return $this->db->table($this->table)
        ->select('ajuan_ijin.id_ptk as id_ptk, t_ptk.id_jenis_ptk as id_jenis_ptk,nip,nik,nama_ptk,nama_jenis_ptk,tgl_pengajuan,tgl_approve,alasan,id_ajuan,sts_ajuan,t_anggota_shift.id_shift as id_shift,jam_pulang,file')
        ->join('t_ptk','t_ptk.id_ptk = ajuan_ijin.id_ptk')
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        ->join('t_anggota_shift', 'ajuan_ijin.id_ptk = t_anggota_shift.id_ptk')
        ->join('r_shift', 't_anggota_shift.id_shift = r_shift.id_shift')
        ->where('ajuan_ijin.sts_ajuan', 2)
        ->where('ajuan_ijin.id_ptk', $id)
        ->get()->getResultArray();
    } 
    
    public function saveAjuanijin($data)
    {
        $builder = $this->db->table($this->table);
        return $builder->insert($data);
    } 
    public function saveAjuanijinmasal($data)
    {
        $builder = $this->db->table($this->table);
        return $builder->insertBatch($data);
    }

    public function editAjuanijin($data, $id)
    {
        $builder = $this->db->table($this->table);
        $builder->where('id_ajuan', $id);
        return $builder->update($data);
    }
    public function hapusAjuanijin($id)
    {
        $builder = $this->db->table($this->table);
        return $builder->delete(['id_ajuan' => $id]);
    }
}
