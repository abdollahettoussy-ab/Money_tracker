<?php 
$pdo = new PDO(
    'mysql: host=db; dbname=money_tracker;charset=utf8mb4',
'root', 'root123',
)

$dbHost = getenv('DB_HOST');
echo($dbHost)