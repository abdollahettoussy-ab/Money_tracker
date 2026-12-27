<?php
session_start();
require __DIR__ . '/../../config/db.php';

if (!isset($_SESSION['user_id'])) {
    header('Location: login.php');
    exit;
}

$user_id = $_SESSION['user_id'];
$id = filter_input(INPUT_GET, 'id', FILTER_VALIDATE_INT);

$stmt = $pdo->prepare(
    "SELECT * FROM categories
     WHERE id = :id AND users_id = :user_id"
);

$stmt->execute([
    'id' => $id,
    'user_id' => $user_id
]);

$category = $stmt->fetch();

if (!$category) {
    header('Location: categories.php');
    exit;
}
if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    $name = trim($_POST['name'] ?? '');
    $description = trim($_POST['description'] ?? '');

    if ($name !== '') {

        $stmt = $pdo->prepare(
            "UPDATE categories
             SET name = :name, description = :description
             WHERE id = :id AND users_id = :user_id"
        );

        $stmt->execute([
            'name' => $name,
            'description' => $description,
            'id' => $id,
            'user_id' => $user_id
        ]);

        header('Location: categories.php');
        exit;
    }
}
?>

<h1>Modifier la catégorie</h1>

<form method="POST">

    <input type="text" name="name"
        value="<?= htmlspecialchars($category['name']) ?>"
        required>

    <textarea name="description"><?= htmlspecialchars($category['description'] ?? '') ?></textarea>

    <button type="submit">Enregistrer</button>

    <a href="categories.php">Annuler</a>

</form>