<?php
require __DIR__ . '/config/db.php';

try {
    $pdo = getPDO();
    $tablas = $pdo->query('SHOW TABLES')->fetchAll(PDO::FETCH_COLUMN);
    echo '<h1>Conexión OK</h1><pre>' . print_r($tablas, true) . '</pre>';
} catch (PDOException $e) {
    echo 'Error: ' . $e->getMessage();
}