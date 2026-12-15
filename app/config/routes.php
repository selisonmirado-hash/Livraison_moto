<?php

use app\controllers\ApiExampleController;
use app\controllers\LivraisonController;
use app\middlewares\SecurityHeadersMiddleware;
use flight\Engine;
use flight\net\Router;

/** 
 * @var Router $router 
 * @var Engine $app
 */

$router->group('', function (Router $router) use ($app) {

    $router->get('/', [LivraisonController::class, 'form']);
    $router->post('/tournees', [LivraisonController::class, 'save']);

    $router->get('/hello-world/@name', function ($name) {
        echo '<h1>Hello world! Oh hey ' . $name . '!</h1>';
    });

    $router->group('/api', function () use ($router) {
        $router->get('/users', [ApiExampleController::class, 'getUsers']);
        $router->get('/users/@id:[0-9]', [ApiExampleController::class, 'getUser']);
        $router->post('/users/@id:[0-9]', [ApiExampleController::class, 'updateUser']);
    });

}, [SecurityHeadersMiddleware::class]);

$router->get('/livraison', function () use ($app) {
    $app->db()->query('SELECT 1');
    echo 'Connexion OK';
});
