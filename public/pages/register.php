<?php
require __DIR__ . '/../../config/db.php';
session_start();

if($_SERVER['REQUEST_METHOD'] === 'POST'){
    $name = $_POST['full_name'] ?? '';
    $email = $_POST['email'] ?? '';
    $password = $_POST['password'] ?? '';
    $confirm_password = $_POST['confirm_password'] ?? '';

if(empty($name) || empty($email) || empty($password) || empty($confirm_password)){
      echo "Veuillez remplir tous les champs";
}
elseif($password !== $confirm_password){
    echo "Les mots de passe ne correspondent pas!";
}
else{

$stmt = $pdo->prepare("SELECT * FROM users WHERE email = :email");
$stmt->execute(['email' => $email]);
$account  = $stmt->fetch();

if($account !== false){
    echo "Cette adresse email est déjà utilisée";
}
else{
   $password_hash = password_hash($password, PASSWORD_DEFAULT);

    $sql = "INSERT INTO users (full_name, email, password_hash) VALUES (:name, :email, :password_hash)";
    $stmt = $pdo->prepare($sql);
    $stmt->execute([
        'name'=> $name,
        'email'=> $email,
        'password_hash'=> $password_hash
    ]);
      

    header('Location:login.php');

    exit;



}

}


}
?>

<form method="POST">
    <label>Nom complet</label>
    <input type="text" name="full_name" required>

    <label>Email</label>
    <input type="email" name="email" required>

    <label>Mot de passe</label>
    <input type="password" name="password" required>

    <label>Confirmer le mot de passe</label>
    <input type="password" name="confirm_password" required>

    <button type="submit">S'inscrire</button>

    <p>Vous avez déjà un compte ?
        <a href="login.php">Se connecter</a>
    </p>
</form>
