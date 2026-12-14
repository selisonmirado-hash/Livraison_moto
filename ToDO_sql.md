les Datetime ont des heur et date
 

create database

##Table livreur :
-id
-nom
-prenom

##Table moto :
-id
-immatriculation

##Table zone :
-id
-Depot_depart
-zone_livraison
-distance_km

##Table tournee :
-id
-id_livreur
-zone_livraison
-zone_livraison
-id_moto
-DateTime debut
-DateTime Fin
-frais de livraison
-montant_du_carburant

##Table panne :
-id
-id_moto
-DateTime debut
-DateTime Fin

##Table config_salaire :
-id
-pourcentage_sup
-pourcentage_inf
-montant_versement_min
-date_modification


##Table reference :
-id
-id_moto
-id_livreurs
-Depot_depart
-zone_livraison