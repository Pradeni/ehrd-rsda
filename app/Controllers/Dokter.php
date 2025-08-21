<?php

namespace App\Controllers;

use App\Models\Dokter_model;

class Dokter extends BaseController
{
    public function index()
    {
        $model = new Dokter_model();
        $data['dokter'] = $model->getDokter();
        
        return view('dokter_view', $data);
    }

    public function create()
    {
        $model = new Dokter_model();

        // Ambil data dari request
        $data = [
            'nip' => $this->request->getPost('nip'),
            'nama' => $this->request->getPost('nama'),
            'nik' => $this->request->getPost('nik'),
            'jenis_kelamin' => $this->request->getPost('jenis_kelamin'),
            'sip' => $this->request->getPost('sip'),
            'tempat_lahir' => $this->request->getPost('tempat_lahir'),
            'tgl_lahir' => $this->request->getPost('tgl_lahir'),
            'alamat' => $this->request->getPost('alamat'),
            'no_hp' => $this->request->getPost('no_hp'),
            'spesialis' => $this->request->getPost('spesialis'),
            'tgl_join' => $this->request->getPost('tgl_join'),
        ];

        // Validasi data
        if (!$model->save($data)) {
            return redirect()->back()->with('errors', $model->errors())->withInput();
        }

        return redirect()->to('/dokter')->with('message', 'Data dokter berhasil ditambahkan');
    }

    public function update($id)
    {
        $model = new Dokter_model();

        // Ambil data dari request
        $data = [
            'nip' => $this->request->getPost('nip'),
            'nama' => $this->request->getPost('nama'),
            'nik' => $this->request->getPost('nik'),
            'jenis_kelamin' => $this->request->getPost('jenis_kelamin'),
            'sip' => $this->request->getPost('sip'),
            'tempat_lahir' => $this->request->getPost('tempat_lahir'),
            'tgl_lahir' => $this->request->getPost('tgl_lahir'),
            'alamat' => $this->request->getPost('alamat'),
            'no_hp' => $this->request->getPost('no_hp'),
            'spesialis' => $this->request->getPost('spesialis'),
            'tgl_join' => $this->request->getPost('tgl_join'),
        ];

        // Validasi data
        if (!$model->update($id, $data)) {
            return redirect()->back()->with('errors', $model->errors())->withInput();
        }

        return redirect()->to('/dokter')->with('message', 'Data dokter berhasil diperbarui');
    }

    public function delete($id)
    {
        $model = new Dokter_model();

        // Hapus data dokter berdasarkan ID
        if ($model->delete($id)) {
            return redirect()->to('/dokter')->with('message', 'Data dokter berhasil dihapus');
        } else {
            return redirect()->back()->with('errors', 'Gagal menghapus data dokter');
        }
    }
}
