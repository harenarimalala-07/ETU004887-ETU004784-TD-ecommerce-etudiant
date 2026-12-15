<?php

// Chargement automatique des dépendances Composer
require_once __DIR__ . '/../vendor/autoload.php';

// Définition de la route d'accueil
Flight::route('/', function () {

    echo "Bienvenue sur notre site E-commerce !";

});

// Démarrage de FlightPHP
Flight::start();