
<?php

// Connexion à la base de données
require_once __DIR__ . '/config';

// Récupérer l'ID du cours depuis URL
$id = filter_input(INPUT_GET, 'id', FILTER_VALIDATE_INT);

// Vérifier si l'ID est valide
if (!$id) {
    die("Cours introuvable !");
}

// Récupérer les informations du cours
$sql = "SELECT courses.*, category.nom AS category_name
        FROM courses
        INNER JOIN category
        ON courses.category_id = category.id
        WHERE courses.id = :id";

$stmt = $pdo->prepare($sql);

$stmt->execute([
    'id' => $id
]);

$course = $stmt->fetch();

// Vérifier si le cours existe
if (!$course) {
    die("Ce cours n'existe pas !");
}

// Récupérer les lessons du cours
$sql = "SELECT *
        FROM lessons
        WHERE coursID = :id
        ORDER BY position ASC";

$stmt = $pdo->prepare($sql);

$stmt->execute([
    'id' => $id
]);

$lessons = $stmt->fetchAll();

?>

<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Détails du cours - SkillNest</title>
    <!-- <link rel="stylesheet" href="style.css"> -->
    <link rel="stylesheet" href="/style.css?v=2">
</head>
<body>

    <main class="container">

        <!-- Informations du cours -->

        <div class="course-details">

            <span class="category">
                <?= htmlspecialchars($course['category_name']) ?>
            </span>

            <h1>
                <?= htmlspecialchars($course['titre']) ?>
            </h1>

            <p>
                <?= htmlspecialchars($course['description'] ?? '') ?>
            </p>

            <p>
                <strong>Formateur :</strong>
                <?= htmlspecialchars($course['formateur']) ?>
            </p>

            <p>
                <strong>Niveau :</strong>
                <?= htmlspecialchars($course['niveau']) ?>
            </p>

            <p>
                <strong>Langue :</strong>
                <?= htmlspecialchars($course['langue']) ?>
            </p>

            <p>
                <strong>Durée :</strong>
                <?= (int)$course['heures'] ?> heures
            </p>

            <p>
                <strong>Prix :</strong>
                <?= htmlspecialchars((string)$course['prix']) ?> DH
            </p>

        </div>


        <!-- Programme du cours -->

        <h2>Programme du cours</h2>

        <?php if (count($lessons) > 0): ?>

            <?php foreach ($lessons as $lesson): ?>

                <div class="lesson-card">

                    <h3>
                        Lesson <?= (int)$lesson['position'] ?> :
                        <?= htmlspecialchars($lesson['titre']) ?>
                    </h3>

                    <p>
                        Durée :
                        <?= (int)$lesson['duration'] ?> minutes
                    </p>

                </div>

            <?php endforeach; ?>

        <?php else: ?>

            <p class="no-lessons">
                Aucune leçon disponible pour ce cours.
            </p>

        <?php endif; ?>


        <!-- Retour au catalogue -->

        <a href="index.php" class="btn">
            ← Retour aux cours
        </a>

    </main>

</body>

</html>
