<?php

namespace App\Controllers;

use Endroid\QrCode\Color\Color;
use Endroid\QrCode\Encoding\Encoding;
use Endroid\QrCode\ErrorCorrectionLevel\ErrorCorrectionLevelLow;
use Endroid\QrCode\QrCode;
use Endroid\QrCode\Label\Label;
use Endroid\QrCode\Logo\Logo;
use Endroid\QrCode\RoundBlockSizeMode\RoundBlockSizeModeMargin;
use Endroid\QrCode\Writer\PngWriter;

use CodeIgniter\Controller;

class QrBarcode extends Controller
{
 
    public function index()
    {
        
        $writer = new PngWriter();
        $no = $this->request->getVar('no');
        // Create QR code
        $qrCode = QrCode::create('http://localhost:8080/Cek/process/?no_pelanggan='.$no)
            ->setEncoding(new Encoding('UTF-8'))
            ->setErrorCorrectionLevel(new ErrorCorrectionLevelLow())
            ->setSize(150)
            ->setMargin(10)
            ->setRoundBlockSizeMode(new RoundBlockSizeModeMargin())
            ->setForegroundColor(new Color(0, 0, 0))
            ->setBackgroundColor(new Color(255, 255, 255));

        // Create generic logo
        $logo = Logo::create( FCPATH .'logo.png')
            ->setResizeToWidth(0);

        // Create generic label
        $label = Label::create('')
            ->setTextColor(new Color(255, 0, 0));

        $result = $writer->write($qrCode, $logo, $label);
        
        $dataUri = $result->getDataUri();

        $data = array(
            'getUri' => $dataUri
        );
        echo view('print/qrcode', $data);

    }

}