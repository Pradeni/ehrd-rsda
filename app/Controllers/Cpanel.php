<?php

namespace App\Controllers;
use App\Models\Tapel_model;

use CodeIgniter\Controller;

class Cpanel extends Controller
{
    public function index()
    {
        $model = new Tapel_model;
        $data = array(
            'getTapel' => $model->getTapel()
        );

        echo view('index/sidebar_login');
        echo view('func');
        echo view('index/navbar_login', $data);
        echo view('index/footer_login');
    }
    
    public function process()
    {
        
        $db = \Config\Database::connect();
       
        $email = $this->request->getVar('email');
        $pass = $this->request->getVar('password');
        /*
        $id_tapel = $this->request->getVar('tapel');

        //merubah id tapel ke nama tapel
        $builder_tap = $db->table('r_tapel');
        $builder_tap -> where('id_tapel', $id_tapel);
        $query_tap =  $builder_tap->get();
        $tapel = $query_tap->getRow();
        */

        $builder = $db->table('t_user');
        $builder -> where('username', $email);
        $query =  $builder->get();
        $user = $query->getRow();
        if($user){
            if (password_verify($pass, $user->password)) {
                session()->set([
                    'username' => $user->username,
                    'id_user' => $user->id_user,
                    'nama' => $user->nama,
                    'level' => $user->level,
                    /*
                    'tapel' => $tapel->nm_tapel, 
                    'id_tapel' => $tapel->id_tapel,*/
                    'logged_in' => true
                    
                ]);
                $id = $user->id_user;
                if(($user->level)==1 || ($user->level)==5){
                    return redirect()->to(base_url('Home'));
                }else{
                    return redirect()->to(base_url('Barang'));
                }
                
            } else {
                session()->setFlashdata('errorpass', 'Password Salah');
                return redirect()->back();
            }
        }else{
            $builder_ptk = $db->table('t_ptk');
            $builder_ptk -> where('nip', $email);
            $query_ptk =  $builder_ptk->get();
            $user_ptk = $query_ptk->getRow();
            
            if($user_ptk){
                $id_ptk = $user_ptk->id_ptk;

                //cek manajer
                $builder_man = $db->table('manajer');
                $builder_man -> where('id_ptk', $id_ptk);
                $jml_man =  $builder_man->countAllResults();
                if($jml_man>0){
                    $level = 4;
                }else{
                    $level = 3;
                }
                if (password_verify($pass, $user_ptk->password)) {
                    session()->set([
                        'username' => $user_ptk->nomor_absensi,
                        'id_user' => $user_ptk->id_ptk,
                        'id_jenis' => $user_ptk->id_jenis_ptk,
                        'nama' => $user_ptk->nama_ptk,
                        'level' => $level, 
                        'logged_in' => true
                        
                    ]);

                    return redirect()->to(base_url('Home'));
                } else {
                    session()->setFlashdata('errorpass', 'Password Salah');
                    return redirect()->back();
                }
            }else{
                session()->setFlashdata('error', 'Username Tidak Terdaftar');
                return redirect()->back();
            }
            
        }
        
    }
    

    function logout()
    {
        session()->destroy();
        return redirect()->to('Cpanel');
    }
    
}
