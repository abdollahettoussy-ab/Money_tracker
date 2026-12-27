<?php
session_start();
require __DIR__ . '/../../config/db.php';

if (!isset($_SESSION['user_id'])) {
    header('Location: login.php');
    exit;
}

$user_id = $_SESSION['user_id'];

if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['add'])) {

    $name = trim($_POST['name'] ?? '');
    $description = trim($_POST['description'] ?? '');

    if (!empty($name)) {
        $stmt = $pdo->prepare(
            "INSERT INTO categories (name, description, users_id)
             VALUES (:name, :description, :user_id)"
        );

        $stmt->execute([
            'name' => $name,
            'description' => $description,
            'user_id' => $user_id
        ]);

        header('Location: categories.php');
        exit;
    }
}

$stmt = $pdo->prepare(
    "SELECT * FROM categories WHERE users_id = :user_id"
);

$stmt->execute(['user_id' => $user_id]);
$categories = $stmt->fetchAll();
?>


<h1>Gestion des catégories</h1>

<form method="POST">
    <input type="text" name="name"
           placeholder="Nom de catégorie" required>

    <textarea name="description"
              placeholder="Description"></textarea>

    <button type="submit" name="add">
        Ajouter
    </button>
</form>

<table border="1">
    <thead>
        <tr>
            <th>Nom</th>
            <th>Description</th>
            <th>Actions</th>
        </tr>
    </thead>

    <tbody>
        <?php foreach ($categories as $category): ?>
            <tr>
                <td><?= htmlspecialchars($category['name']) ?></td>
                <td><?= htmlspecialchars($category['description'] ?? '') ?></td>
                <td>
                    <a href="edit_category.php?id=<?= (int) $category['id'] ?>">
                        Modifier
                    </a>
                </td>
            </tr>
        <?php endforeach; ?>
    </tbody>
</table>