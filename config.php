<?php

$host = "db";
$port = "3306";
$dbname = "floradesk";
$user = "root";
$password = "root";

$dsn = "mysql:host=$host;port=$port;dbname=$dbname;charset=utf8mb4";

try {
    $pdo = new PDO($dsn, $user, $password);

    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

    echo "Connexion réussie !";

} catch (PDOException $e) {
    die("Erreur : " . $e->getMessage());
}