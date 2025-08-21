<?php

namespace App\Models;

use CodeIgniter\Model;

class Dokter_model extends Model
{
    protected $table = 't_dokter'; // Nama tabel yang digunakan
    protected $primaryKey = 'id_dokter'; // Nama kolom primary key

    // Kolom-kolom yang dapat diisi
    protected $allowedFields = [
        'nip', 'nama', 'nik', 'jenis_kelamin', 'sip', 'tempat_lahir', 'tgl_lahir', 'alamat', 'no_hp', 'spesialis', 'tgl_join'
    ];

    // Validasi input
    protected $validationRules = [
        'nip'           => 'required|is_unique[t_dokter.nip,id_dokter,{id_dokter}]',
        'nama'          => 'required|min_length[3]|max_length[100]',
        'nik'           => 'permit_empty|max_length[20]',
        'jenis_kelamin' => 'required|in_list[L,P]', // L untuk Laki-laki, P untuk Perempuan
        'sip'           => 'permit_empty|max_length[50]',
        'tempat_lahir'  => 'permit_empty|max_length[50]',
        'tgl_lahir'     => 'permit_empty|valid_date',
        'alamat'        => 'permit_empty',
        'no_hp'         => 'permit_empty|max_length[15]',
        'spesialis'     => 'permit_empty|max_length[50]',
        'tgl_join'      => 'permit_empty|valid_date',
    ];

    protected $validationMessages = [
        'nip' => [
            'required' => 'NIP harus diisi',
            'is_unique' => 'NIP sudah digunakan'
        ],
        'nama' => [
            'required' => 'Nama harus diisi',
            'min_length' => 'Nama terlalu pendek',
            'max_length' => 'Nama terlalu panjang'
        ],
        'jenis_kelamin' => [
            'required' => 'Jenis kelamin harus dipilih',
            'in_list' => 'Jenis kelamin harus L (Laki-laki) atau P (Perempuan)'
        ],
        'tgl_lahir' => [
            'valid_date' => 'Tanggal lahir tidak valid'
        ],
        'tgl_join' => [
            'valid_date' => 'Tanggal join tidak valid'
        ]
    ];

    // Mengambil semua data dokter atau berdasarkan ID
    public function getDokter($id = false)
    {
        if ($id === false) {
            return $this->findAll();
        }
        return $this->asArray()->where(['id_dokter' => $id])->first();
    }

    // Menyimpan data dokter (insert/update)
    public function saveDokter($data)
    {
        if (isset($data[$this->primaryKey]) && $data[$this->primaryKey]) {
            // Jika ada ID, maka lakukan update
            return $this->update($data[$this->primaryKey], $data);
        } else {
            // Jika tidak ada ID, maka lakukan insert
            return $this->insert($data);
        }
    }

    // Mengupdate data dokter berdasarkan ID
    public function editDokter($data, $id)
    {
        return $this->update($id, $data);
    }

    // Menghapus data dokter berdasarkan ID
    public function hapusDokter($id)
    {
        return $this->delete($id);
    }
}
