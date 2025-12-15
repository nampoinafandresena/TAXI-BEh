TO DO

Andrianina

- restructuration (Creation du dossier)
Modele:
    - ChauffeurModel.php
    - VehiculeModel.php
    
Controllers
    - TaxiBeController
    - appel des fonctions

View
    - index
        - afficher la liste des vehicule


Nampoina

- créer la base de données
- insérer des données de test

données par trajet
    - Date et heure début trajet,
    - Date et heure fin trajet
    - Le montant de la recette
    - Le montant du carburant

BASE.sql (MySQL)
    - creation de la base taxibe
    - creation des tables:
        - chauffeur(id_chauffeur, nom, prenom, telephone)
        - vehicule(id_vehicule, immatriculation, marque, modele)
        - trajet(debut_trajet DATETIME, fin_trajet DATETIME, recette FLOAT, carburant FLOAT)
        - trajet ( id_trajet ,id_vehicule INT,id_chauffeur INT,date_debut DATETIME ,date_fin DATETIME ,distance_km DECIMAL(62),montant_recette DECIMAL(102),montant_carburant DECIMAL(102),point_depart VARCHAR(100),point_arrivee VARCHAR(100))
        -> les foreign key
        # - journee(id_vehicule, id_chauffeur, kilometre_effectue, 
        # montant_recette, montant_carburant, valide(panne ou en marche))
        # - route(depart VARCHAR, arrivee VARCHAR, distance FLOAT)
    
    - Requettes a faire: 
        Liste par jour des véhicules et son chauffeur correspondant
        jour        id_v    id_c
        2-2-2025     1     3
            -> getVehiculeChauffeurParJour()
        Total montant bénéfice par véhicule
            -> getTotalMontantBeneficeParJour()
        Total montant bénéfice par jour
            -> getMontantBeneficeParJour()
        Afficher les trajets les plus rentables par jour.
            -> getTrajetPlusRentableParJour()



ny ao am public rehtra COPIENA DE atao meme niveau am le TD-PREPA-EXAM
config
    soloina le base

core config koa miova

mitovy am deploiement ihany
manova fichier ana configuration
ao am config.php  
    // Core config variables
49    $app->set('flight.base_url', '/',); 
-> $app->set('flight.base_url', '/ETU004017/NOM_PROJET',); 

BASE:
68    'database' => [
		// MySQL Example:
		'host'     => 'localhost',      // tazomina localhost ihanyyy
		'dbname'   => 'BASEAMPIASAINA',   // Database name (e.g., 'flightphp')
		'user'     => 'ovaina',  // Database user (e.g., 'root')
		'password' => 'PWD',  // Database password (never commit real passwords)

		// SQLite Example:
		// 'file_path' => __DIR__ . $ds . '..' . $ds . 'database.sqlite', // Path to SQLite file
	],


