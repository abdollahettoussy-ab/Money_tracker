<?php 

require __DIR__. '/../../config/db.php';
session_start();

if ($_SERVER['REQUEST_METHOD'] === 'POST'){

    $email = $_POST['email'] ?? ''; 
    $password = $_POST['password'] ?? '';


if(empty($email) || empty($password)){
     echo "Veuillez remplir tous les champs";
}
else{

$stmt = $pdo->prepare("SELECT * FROM users WHERE email = :email");
$stmt->execute(['email' => $email]);
$account  = $stmt->fetch();



if($account  === false){
    echo "Email ou mot de passe incorrect";

}
else if(password_verify($password, $account ['password_hash'])){

    session_regenerate_id(true);

    $_SESSION['user_id'] = $account ['id'];

    header('Location:dashboard.php');

    exit;


    
}else{
    echo "Email ou mot de passe incorrect";
}
}
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title></title>
</head>
<body>
    <form method="POST">
    <label> Email:</label>
    <input type="email" name="email" required>
    <label>Mot de passe</label>
    <input type="password" name="password" required>
    <button type="submit">Se connecter</button>
    <p>Vous n'avez pas de compte ?
    <a href="register.php">S'inscrire</a>
</p>
</form>
</body>
</html>