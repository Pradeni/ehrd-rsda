<?php
$text = "1048	2021-02-10 11:48:16	0	1		0	0";
		$pieces = explode("\n", $text);
		foreach($pieces as $element)
		{
		$pecahtext = explode("\t", $element);
		$pin = (str_replace("\n","", $pecahtext[0]));
		$datetime = (str_replace("\n","", $pecahtext[1]));
		$pecahdatetime = explode(" ", $datetime);
		$date = $pecahdatetime[0];
		$time = $pecahdatetime[1];
		$status = (str_replace("\n","", $pecahtext[2]));
		if(is_numeric($pin) == TRUE){
			echo 'berhasil';
		}
		}
		?>