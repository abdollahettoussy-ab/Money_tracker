<?php
session_start();

if (!isset($_SESSION['user_id'])) {
    header('Location: login.php');
    exit;
}
?>

<h1>Bienvenue dans votre dashboard</h1>

<a href="logout.php">Se déconnecter</a>
?>