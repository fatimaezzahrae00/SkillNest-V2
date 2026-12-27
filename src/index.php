

<?php

require "config";

// Récupérer les catégories
$categories = $pdo->query(
    "SELECT * FROM category ORDER BY nom"
)->fetchAll();

// Récupérer la catégorie sélectionnée
$categoryId = filter_input(
    INPUT_GET,
    'category',
    FILTER_VALIDATE_INT
);

// Préparer la requête des cours
$sql = "SELECT courses.*, category.nom AS category_name
        FROM courses
        INNER JOIN category
        ON courses.category_id = category.id
        WHERE courses.etat = 'publie'";

if ($categoryId !== false && $categoryId !== null) {
    $sql .= " AND courses.category_id = :category_id";
}

$sql .= " ORDER BY courses.id DESC";

$stmt = $pdo->prepare($sql);

if ($categoryId !== false && $categoryId !== null) {
    $stmt->execute(['category_id' => $categoryId]);
} else {
    $stmt->execute();
}

$courses = $stmt->fetchAll();

?>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>SkillNest - Catalogue</title>
    <link rel="stylesheet" href="/style.css?v=4">
</head>
<body>
   <nav class="auth-nav">
    <a href="register.php">Créer un compte</a>
    <a href="login.php">Se connecter</a>
</nav>
<h1>Bienvenue sur SkillNest</h1>

<h2>Filtrer par catégorie</h2>

<form method="GET">

    <select name="category">

        <option value="">Toutes les catégories</option>

        <?php foreach ($categories as $category): ?>

            <option value="<?= $category['id'] ?>"
                <?= $categoryId == $category['id'] ? 'selected' : '' ?>>

                <?= htmlspecialchars($category['nom']) ?>

            </option>

        <?php endforeach; ?>

    </select>

    <button type="submit">Filtrer</button>

</form>


<h2>Nos cours</h2>

<div class="courses-container">

    <?php foreach ($courses as $course): ?>

        <div class="course-card">

            <h3>
                <?= htmlspecialchars($course['titre']) ?>
            </h3>

            <p>
                <?= htmlspecialchars($course['description'] ?? '') ?>
            </p>

            <p>
                <strong>Formateur :</strong>
                <?= htmlspecialchars($course['formateur']) ?>
            </p>

            <p>
                <strong>Catégorie :</strong>
                <?= htmlspecialchars($course['category_name']) ?>
            </p>

            <p>
                <strong>Niveau :</strong>
                <?= htmlspecialchars($course['niveau']) ?>
            </p>

            <p>
                <strong>Prix :</strong>
                <?= htmlspecialchars((string)$course['prix']) ?> DH
            </p>
<a href="courses.php?id=<?= (int)$course['id'] ?>">Voir les détails →</a>

        </div>

    <?php endforeach; ?>

</div>

</body>
</html>
