<?php
// app/models/produit.php

function produits_par_categorie(int $idCategorie): array {
    $st = Flight::db()->prepare('SELECT * FROM produit WHERE categorie_id = :id');
    $st->execute([':id' => $idCategorie]);
    return $st->fetchAll();
}

function fiche_produit(int $id): ?array {
    $st = Flight::db()->prepare('SELECT * FROM produit WHERE id = :id');
    $st->execute([':id' => $id]);
    return $st->fetch() ?: null;
}
