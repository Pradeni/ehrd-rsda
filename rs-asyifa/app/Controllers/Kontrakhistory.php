<?php

namespace App\Controllers;
use App\Models\Kontrak_model;

use CodeIgniter\Controller;

class Kontrakhistory extends Controller
{
    public function index()
    {
        if(empty(session()->get('logged_in'))) {
            return redirect()->to('Cpanel');
        }
        $model = new Kontrak_model;
        $id_ptk = session()->get('id_user');
        $nm = session()->get('nama');
        $datanav = array(
            'nama' => session()->get('nama'),
            'title' => 'Kontrak History',
            'nav' => 'Kontrakhistory'
        );

        $data = array(
            'getKontrak' => $model->getKontrakdetail($id_ptk),
            'nm' => $nm
        );

        echo view('index/sidebar');
        echo view('func');
        echo view('index/navbar', $datanav);
        echo view('report/kontrakhistory', $data);
        echo view('index/footer');
    }
  
}
