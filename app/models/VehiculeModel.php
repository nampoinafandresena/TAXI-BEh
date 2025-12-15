<?php

namespace app\models;
use flight\Flight;
use PDO;
class VehiculeModel{
    
     private $db;

     	public function __construct($db) {
		$this->db = $db;
	}


         public  function getVehicules(){
             $stmt = $this->db->query("SELECT * FROM vehicule");
             return $stmt->fetchAll(PDO::FETCH_ASSOC);
        }


}


?>