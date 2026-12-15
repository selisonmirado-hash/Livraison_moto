<?php
namespace app\models;
use PDO;
class LivraisonModel
{
    public function __construct(private PDO $db)
    {
    }

    public function getAllLivreurs(): array
    {
        return $this->db->query('select * from livreurs')->fetchAll();
    }
    public function getAllZones(): array
    {
        return $this->db->query('select * from zones')->fetchAll();
    }
    public function getAllMotos(): array
    {
        return $this->db->query('select * from motos')->fetchAll();
    }
    public function save(
        int $idLivreur,
        int $idMoto,
        int $idZone,
        string $debut,
        string $fin,
        float $recette,
        float $carburant
    ): bool {
        $st = $this->db->prepare(
            "INSERT INTO tournees
            (id_livreur, id_moto, id_zone, date_debut, date_fin, frais_livraison, montant_carburant)
         VALUES (?,?,?,?,?,?,?)"
        );
        return $st->execute([$idLivreur, $idMoto, $idZone, $debut, $fin, $recette, $carburant]);
    }
    public function livreurChangeMoto(int $idLivreur, int $idMoto, string $debut, string $fin): bool
    {
        $st = $this->db->prepare(
            "SELECT COUNT(*) FROM tournees
         WHERE id_livreur = ? AND id_moto <> ?
           AND date_debut < ? AND ? < date_fin"
        );
        $st->execute([$idLivreur, $idMoto, $fin, $debut]);
        return $st->fetchColumn() > 0;
    }

}

?>