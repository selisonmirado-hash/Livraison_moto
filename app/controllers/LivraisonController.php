<?php

namespace app\controllers;

use app\models\LivraisonModel;
use flight\Engine;

class LivraisonController
{
    private Engine $app;
    private LivraisonModel $model;

    public function __construct(Engine $app)
    {
        $this->app = $app;
        $this->model = new LivraisonModel($app->db());
    }

    // Affiche le formulaire
    public function form(): void
    {
        $this->app->render('form', [
            'livreurs' => $this->model->getAllLivreurs(),
            'motos' => $this->model->getAllMotos(),
            'zones' => $this->model->getAllZones(),
        ]);
    }

    // Enregistre la tournée
    public function save(): void
    {
        $d = $this->app->request()->data;

        $this->model->save(
            $d->id_livreur,
            $d->id_moto,
            $d->id_zone,
            $d->date_debut,
            $d->date_fin,
            $d->frais_livraison,
            $d->montant_carburant
        );

        $this->app->redirect('/?message=' . urlencode('Tournée enregistrée'));
    }
}