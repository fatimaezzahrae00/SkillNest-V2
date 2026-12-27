
<?php
require_once __DIR__ . '/config';

$message = "";

if ($_SERVER["REQUEST_METHOD"] === "POST") {

    $nom = trim($_POST["nom"]);
    $email = trim($_POST["email"]);
    $password = $_POST["password"];

    if (empty($nom) || empty($email) || empty($password)) {
        $message = "Tous les champs sont obligatoires.";
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $message = "Email invalide.";
    } else {
        $hashedPassword = password_hash($password, PASSWORD_DEFAULT);

        try {
            $sql = "INSERT INTO users (nom, email, password)
                    VALUES (:nom, :email, :password)";

            $stmt = $pdo->prepare($sql);

            $stmt->execute([
                "nom" => $nom,
                "email" => $email,
                "password" => $hashedPassword
            ]);

            $message = "Compte créé avec succès !";

        } catch (PDOException $e) {
            if ($e->getCode() == 23000) {
                $message = "Cet email existe déjà.";
            } else {
                $message = "Une erreur est survenue.";
            }
        }
    }
}
?>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Inscription - SkillNest</title>
    <link rel="stylesheet" href="/style.css?v=3">
</head>
<body>

    <main class="register-container">
        <div class="course-details">
            <h1>Créer un compte</h1>

            <p class="message"><?= htmlspecialchars($message) ?></p>

            <form method="POST" action="">
                <input type="text" name="nom" placeholder="Votre nom" required>

                <input type="email" name="email" placeholder="Votre email" required>

                <input type="password" name="password" placeholder="Votre mot de passe" required>

                <button type="submit">S'inscrire</button>
            </form>

            <p>Déjà un compte ?
                <a href="login.php">Se connecter</a>
            </p>
        </div>
    </main>

</body>
</html>
