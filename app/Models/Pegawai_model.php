<?php

namespace App\Models;
use CodeIgniter\Database\BaseBuilder;
use CodeIgniter\Model;

class Pegawai_model extends Model
{
    protected $table = 't_ptk';

    public function getPegawai()
    {
    return $this->db->table($this->table)
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk', 'LEFT')
        ->join('r_divisi', 'r_divisi.id_divisi = t_ptk.id_divisi', 'LEFT')
        ->join('pendidikan', 'pendidikan.id_pendidikan = t_ptk.id_pendidikan', 'LEFT') // Join dengan tabel pendidikan
        ->orderBy('nama_ptk')
        ->get()
        ->getResultArray();
    }

    public function getPegawaikontrak()
    {
        return $this->db->table($this->table)
        ->WhereNotIn('id_ptk', static function (BaseBuilder $builder) {
            $builder->select('id_ptk')->from('kontrak');
        })
        ->join('r_divisi', 'r_divisi.id_divisi = t_ptk.id_divisi','LEFT')
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        ->orderBy('nama_ptk')
        ->get()->getResultArray();
    }
    public function getPegawaisihft()
    {
        return $this->db->table($this->table)
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        ->join('r_divisi', 'r_divisi.id_divisi = t_ptk.id_divisi','LEFT')
        ->join('jadwal_absen', 'jadwal_absen.id_ptk = t_ptk.id_ptk')
        ->orderBy('nama_ptk')
        ->groupBy('jadwal_absen.id_ptk')
        ->get()->getResultArray();
    }
    
    public function getPegawainonsihft()
    {
        return $this->db->table($this->table)
        ->WhereNotIn('id_ptk', static function (BaseBuilder $builder) {
            $builder->select('id_ptk')->from('t_anggota_shift');
        })
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        ->join('r_divisi', 'r_divisi.id_divisi = t_ptk.id_divisi','LEFT')
        ->orderBy('nama_ptk')
        ->get()->getResultArray();
    }
    public function getPegawainonsihftjenis($jenis)
    {
        return $this->db->table($this->table)
        ->WhereNotIn('id_ptk', static function (BaseBuilder $builder) {
            $builder->select('id_ptk')->from('t_anggota_shift');
        })
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        ->join('r_divisi', 'r_divisi.id_divisi = t_ptk.id_divisi','LEFT')
        ->where('t_ptk.id_jenis_ptk',$jenis)
        ->orderBy('nama_ptk')
        ->get()->getResultArray();
    }
    public function getPegawaiudahkontrak()
    {
        return $this->db->table($this->table)
        ->join('r_divisi', 'r_divisi.id_divisi = t_ptk.id_divisi','LEFT')
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        ->join('kontrak', 'kontrak.id_ptk = t_ptk.id_ptk')
        ->groupBy('kontrak.id_ptk')
        ->orderBy('nama_ptk')
        ->get()->getResultArray();
    }
    public function getPegawaikary()
    {
        return $this->db->table($this->table)
        ->select('id_ptk,nama_ptk')
        ->where('id_jenis_ptk',2)
        ->orderBy('nama_ptk')
        ->get()->getResultArray();
    }
    public function getPegawaidetail($id)
    {
        return $this->db->table($this->table)
        ->select('t_ptk.id_jenis_ptk as id_jenis_ptk,t_ptk.id_ptk as id_ptk,nip,nik,nama_ptk,nama_jenis_ptk,no_hp,nomor_absensi,alamat,tempat_lahir,tgl_lahir,nm_divisi,photo')
        ->join('r_divisi', 'r_divisi.id_divisi = t_ptk.id_divisi','LEFT')
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        ->where('t_ptk.id_ptk',$id)
        ->where('t_ptk.status_ptk',1)
        ->get()->getResultArray();
    }
    public function getPegawaidosen()
    {
        return $this->db->table($this->table)
        ->select('t_ptk.id_jenis_ptk as id_jenis_ptk,t_ptk.id_ptk as id_ptk,nip,nama_ptk,nama_jenis_ptk,nm_divisi')
        ->join('r_divisi', 'r_divisi.id_divisi = t_ptk.id_divisi','LEFT')
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        ->join('t_anggota_shift', 't_anggota_shift.id_ptk = t_ptk.id_ptk')
        ->where('t_ptk.id_jenis_ptk',1)
        ->get()->getResultArray();
    }
    public function getPegawaipil($jenis)
    {
        return $this->db->table($this->table)
        ->select('t_ptk.id_jenis_ptk as id_jenis_ptk,t_ptk.id_ptk as id_ptk,nip,nama_ptk,nama_jenis_ptk,nm_divisi')
        ->join('r_divisi', 'r_divisi.id_divisi = t_ptk.id_divisi','LEFT')
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        ->join('t_anggota_shift', 't_anggota_shift.id_ptk = t_ptk.id_ptk')
        ->where('t_ptk.id_jenis_ptk',$jenis)
        ->get()->getResultArray();
    }
    public function getPegawaiall()
    { 
        return $this->db->table($this->table)
        ->select('t_ptk.id_ptk as id_ptk,nama_ptk,nomor_absensi,nip,nama_jenis_ptk,nm_divisi')
        ->join('r_divisi', 'r_divisi.id_divisi = t_ptk.id_divisi','LEFT')
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        
        ->where('status_ptk', 1)
        ->get()->getResultArray();
    }
    public function getPegshift($shift)
    { 
        return $this->db->table($this->table)
        ->select('t_ptk.id_ptk as id_ptk,nama_ptk,nomor_absensi,nip,nama_jenis_ptk,nm_divisi')
        ->join('r_divisi', 'r_divisi.id_divisi = t_ptk.id_divisi','LEFT')
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        ->join('t_anggota_shift', 't_anggota_shift.id_ptk = t_ptk.id_ptk')
        ->where('status_ptk', 1)
        ->where('id_shift', $shift)
        ->get()->getResultArray();
    }
    public function getPegawaijenis($id)
    {
        return $this->db->table($this->table)
        ->select('t_ptk.id_ptk as id_ptk,nama_ptk,nomor_absensi,nip,nama_jenis_ptk,nm_divisi')
        ->join('r_divisi', 'r_divisi.id_divisi = t_ptk.id_divisi','LEFT')
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        ->where('t_ptk.id_jenis_ptk', $id)
        ->where('status_ptk', 1)
        ->get()->getResultArray();
    }
    public function getPegfilter($jenis,$shift)
    { 
        return $this->db->table($this->table)
        ->select('t_ptk.id_ptk as id_ptk,nama_ptk,nomor_absensi,nip,nama_jenis_ptk,nm_divisi')
        ->join('r_divisi', 'r_divisi.id_divisi = t_ptk.id_divisi','LEFT')
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        ->where('status_ptk', 1)
        ->where('id_shift', $shift)
        ->where('t_ptk.id_jenis_ptk', $jenis)
        ->get()->getResultArray();
    }
    public function getPegfilterdivisi($divisi)
    { 
        return $this->db->table($this->table)
        ->select('t_ptk.id_ptk as id_ptk,nama_ptk,nomor_absensi,nip,nama_jenis_ptk,nm_divisi')
        ->join('r_divisi', 'r_divisi.id_divisi = t_ptk.id_divisi','LEFT')
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        ->where('status_ptk', 1)
        ->where('t_ptk.id_divisi', $divisi)
        ->get()->getResultArray();
    }
    public function getPegawaishift()
    {
        return $this->db->table($this->table)
        ->WhereNotIn('id_ptk', static function (BaseBuilder $builder) {
            $builder->select('id_ptk')->from('t_anggota_shift');
        })
        ->join('r_divisi', 'r_divisi.id_divisi = t_ptk.id_divisi','LEFT')
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        ->get()->getResultArray();
    }
    public function getPegawailine()
    {
        return $this->db->table($this->table)
        ->select('t_ptk.id_ptk as id_ptk,nik,nama_ptk,nama_jenis_ptk,nm_divisi')
        ->WhereNotIn('id_ptk', static function (BaseBuilder $builder) {
            $builder->select('id_ptk')->from('manajer_line');
        })
        ->WhereNotIn('id_ptk', static function (BaseBuilder $builder) {
            $builder->select('id_ptk')->from('manajer');
        })
        ->join('r_divisi', 'r_divisi.id_divisi = t_ptk.id_divisi','LEFT')
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        ->get()->getResultArray();
    }
    public function getPegawaimanajer()
    {
        return $this->db->table($this->table)
        ->WhereNotIn('id_ptk', static function (BaseBuilder $builder) {
            $builder->select('id_ptk')->from('manajer');
        })
        ->join('r_divisi', 'r_divisi.id_divisi = t_ptk.id_divisi','LEFT')
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk')
        ->orderby('nama_ptk')
        ->get()->getResultArray();
    }

    public function getPegawaiByTanggal($tgl1, $tgl2)
{
    return $this->db->table('t_ptk')
        ->select('
            t_ptk.id_ptk, 
            t_ptk.nama_ptk, 
            t_ptk.nomor_absensi, 
            t_ptk.nip, 
            r_jenis_ptk.nama_jenis_ptk, 
            r_divisi.nm_divisi
        ')
        ->join('tweb_pegawai_hadir', 'tweb_pegawai_hadir.ID_PEGAWAI = t_ptk.id_ptk', 'INNER') // Ganti LEFT JOIN ke INNER JOIN
        ->join('r_divisi', 'r_divisi.id_divisi = t_ptk.id_divisi', 'LEFT')
        ->join('r_jenis_ptk', 'r_jenis_ptk.id_jenis_ptk = t_ptk.id_jenis_ptk', 'LEFT')
        ->where('tweb_pegawai_hadir.TANGGAL >=', $tgl1)
        ->where('tweb_pegawai_hadir.TANGGAL <=', $tgl2)
        ->where('t_ptk.status_ptk', 1)
        ->groupBy('t_ptk.id_ptk') // Hindari duplikasi data
        ->orderBy('tweb_pegawai_hadir.TANGGAL', 'ASC')
        ->get()->getResultArray();
}



    public function savePegawai($data)
    {
        $builder = $this->db->table($this->table);
        return $builder->insert($data);
    }

    public function editPegawai($data, $id)
    {
        $builder = $this->db->table($this->table);
        $builder->where('id_ptk', $id);
        return $builder->update($data);
    }
    public function editPegawainip($data, $id)
    {
        $builder = $this->db->table($this->table);
        $builder->where('nip', $id);
        return $builder->update($data);
    }
    public function hapusPegawai($id)
    {
        $builder = $this->db->table($this->table);
        return $builder->delete(['id_ptk' => $id]);
    }
}
