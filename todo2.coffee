todo 
SQL
    Creation de la base de donnee
    Insertion de donnee
    Effectuer les requetes 

vehicule
chauffeur
    1 chauffeur = 1 vehicule/jour
trajet (point A et B) => ALLER(AB) ET RETOUR(BA)
    -> vehicule 
    -> chauffeur
    distance (definis a l avance)
    debut du trajet (DATETIME)
    fin du trajet (DATETIME)
    recette 
    carburant
    
1. Liste par jour des véhicules et son chauffeur correspondant
    a. Rajouter une colonne : kilomètre effectué
    b. Rajouter une colonne : Montant Recette
    c. Rajouter une colonne : Montant carburant
2. Total montant bénéfice par véhicule
3. Total montant bénéfice par jour
4. Afficher les trajets les plus rentables par jour.

panne
    Creation de la table panne:
        date de la panne
        id_vehicule

    Afficher les vehicule disponibles dans une date donnee
        trajet et vehicule group by date on prend les voitures non presents
    
    Le taux de pourcentage de panne par mois
        25j/mois -> 100%
        sum date travail = ?
        X = (100 * (sum date panne)) / 25

Gérer le salaire du chauffeur.
- On doit rentrer le montant du versement minimum par véhicule.
    -> ajouter une colonne versement minimum dans la table vehicule
- Le chauffeur gagne 25% du montant du versement si celui-ci est supérieur au montant du
versement minimum. Et 8% si c’est inférieur.
    -> Recette => group by : day
    -> Salaire = 25% si recette >= versement minimum
                  8% si recette < versement minimum
    salaire = ((25 ou 8) * recette) / 100
    Afficher le salaire journalier de chaque chauffeur