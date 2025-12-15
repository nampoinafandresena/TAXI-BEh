<?php
namespace app\controllers;

use flight\Engine;
use app\models\VehiculeModel;
use app\models\ChauffeurMddel;
use Flight;
class TaxiBeController{
    	protected Engine $app;

	public function __construct($app) {
		$this->app = $app;
	}

      public  function getVehicules(){
            $vehicule = new VehiculeModel(Flight::db());
            $vehicules = $vehicule->getVehicules();
            return $vehicules;
        }

      public  function getChauffeurs(){
            $chauffeurs = new ChauffeurModel(Flight::db());
            $chauffeurs =$chauffeurs->getChauffeurs();
            return $chauffeurs;
        }
}

?>