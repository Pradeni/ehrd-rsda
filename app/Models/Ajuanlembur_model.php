<?php

namespace App\Models;

use CodeIgniter\Model;

class Ajuanlembur_model extends Model
{
    protected $table = 'ajuan_lembur';

    public function getAjuanlembur($id)
    {
        return $this->db->table($this->table)
        ->select('t_ptk.id_jenis_ptk as id_jenis_ptk,nip,nik,nama_ptk,nama_jenis_ptk,tgl_pengajuan,tgl_approve,tgl_approve_line,alasan,id_ajuan,sts_ajuan,sts_approve_manajer,jam1,jam2')
        ->join('t_ptk','t_ptk.id_ptk = ajuan_lembur.id_ptk')
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        ->where('ajuan_lembur.id_ptk', $id)
        ->orderBy('id_ajuan','DESC')
        ->get()->getResultArray();
    }
    public function getAjuanlemburtgl($tgl1,$tgl2)
    {
        return $this->db->table($this->table)
        ->select('t_ptk.id_jenis_ptk as id_jenis_ptk,nip,nik,nama_ptk,nama_jenis_ptk,tgl_pengajuan,tgl_approve,tgl_approve_line,alasan,id_ajuan,sts_ajuan,jam1,jam2,nama,sts_approve_manajer,ajuan_lembur.id_user as id_user,id_user_line')
        ->join('t_ptk','t_ptk.id_ptk = ajuan_lembur.id_ptk')
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        ->join('t_user','t_user.id_user = ajuan_lembur.id_user')
        ->where('ajuan_lembur.tgl_pengajuan >=', $tgl1)
        ->where('ajuan_lembur.tgl_pengajuan <=', $tgl2)
        ->where('ajuan_lembur.sts_ajuan', 2)
        ->where('ajuan_lembur.sts_approve_manajer', 2)
        ->get()->getResultArray();
    }
    public function getAjuan()
    {
        return $this->db->table($this->table)
        ->select('ajuan_lembur.id_ptk as id_ptk,t_ptk.id_jenis_ptk as id_jenis_ptk,nip,nik,nama_ptk,nama_jenis_ptk,tgl_pengajuan,tgl_approve,alasan,id_ajuan,sts_ajuan,jam1,jam2,tgl_approve_line,file')
        ->join('t_ptk','t_ptk.id_ptk = ajuan_lembur.id_ptk')
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        ->where('ajuan_lembur.sts_ajuan', 1)
        ->where('ajuan_lembur.sts_approve_manajer', 2)
        ->get()->getResultArray();
    }
    public function getAjuanlemburapprove()
    {
        return $this->db->table($this->table)
        ->select('ajuan_lembur.id_ptk as id_ptk, t_ptk.id_jenis_ptk as id_jenis_ptk,nip,nik,nama_ptk,nama_jenis_ptk,tgl_pengajuan,tgl_approve,alasan,id_ajuan,sts_ajuan,t_anggota_shift.id_shift as id_shift,jam_pulang,jam1,jam2,file')
        ->join('t_ptk','t_ptk.id_ptk = ajuan_lembur.id_ptk')
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        ->join('t_anggota_shift', 'ajuan_lembur.id_ptk = t_anggota_shift.id_ptk')
        ->join('r_shift', 't_anggota_shift.id_shift = r_shift.id_shift')
        ->where('ajuan_lembur.sts_ajuan', 2)
        ->get()->getResultArray();
    } 
    public function getAjuanlemburperpegawai($id)
    {
        return $this->db->table($this->table)
        ->select('ajuan_lembur.id_ptk as id_ptk, t_ptk.id_jenis_ptk as id_jenis_ptk,nip,nik,nama_ptk,nama_jenis_ptk,tgl_pengajuan,tgl_approve,alasan,id_ajuan,sts_ajuan,t_anggota_shift.id_shift as id_shift,jam_pulang,jam1,jam2,file')
        ->join('t_ptk','t_ptk.id_ptk = ajuan_lembur.id_ptk')
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        ->join('t_anggota_shift', 'ajuan_lembur.id_ptk = t_anggota_shift.id_ptk','LEFT')
        ->join('r_shift', 't_anggota_shift.id_shift = r_shift.id_shift','LEFT')
        ->where('ajuan_lembur.sts_ajuan', 2)
        ->where('ajuan_lembur.id_ptk', $id)
        ->get()->getResultArray();
    }  
    public function getAjuanlemburapproveman()
    { 
        return $this->db->table($this->table)
        ->join('t_ptk', 't_ptk.id_ptk = ajuan_lembur.id_ptk')
        ->join('manajer_line','manajer_line.id_ptk = ajuan_lembur.id_ptk')
        ->join('manajer','manajer.id_manajer = manajer_line.id_manajer')
        ->orderBy('id_ajuan', 'asc')
        ->where('sts_approve_manajer', 1)
        ->where('manajer.id_ptk', session()->get('id_user'))
        ->get()->getResultArray();
    }
    public function deleteAjuanlembur($id_ajuan)
{
    return $this->db->table('ajuan_lembur')
        ->where('id_ajuan', $id_ajuan)
        ->where('sts_ajuan', 1) // Hanya hapus jika belum di-approve
        ->delete();
}

    public function saveAjuanlembur($data)
    {
        $builder = $this->db->table($this->table);
        return $builder->insert($data);
    } 
    public function saveAjuanlemburmasal($data)
    {
        $builder = $this->db->table($this->table);
        return $builder->insertBatch($data);
    }

    public function editAjuanlembur($data, $id)
    {
        $builder = $this->db->table($this->table);
        $builder->where('id_ajuan', $id);
        return $builder->update($data);
    }
    public function hapusAjuanlembur($id)
    {
        $builder = $this->db->table($this->table);
        return $builder->delete(['id_ajuan' => $id]);
    }
}
