
<?php
// session_start();
require_once __DIR__ . '/config';

$message = "";

if ($_SERVER["REQUEST_METHOD"] === "POST") {

    $email = trim($_POST["email"]);
    $password = $_POST["password"];

    if (empty($email) || empty($password)) {
        $message = "Tous les champs sont obligatoires.";
    } else {

        $sql = "SELECT * FROM users WHERE email = :email";
        $stmt = $pdo->prepare($sql);
        $stmt->execute(["email" => $email]);

        $user = $stmt->fetch(PDO::FETCH_ASSOC);

        if ($user && password_verify($password, $user["password"])) {

            $_SESSION["userID"] = $user["userID"];
            $_SESSION["nom"] = $user["nom"];
            $_SESSION["role"] = $user["role"];

            header("Location: index.php");
            exit;

        } else {
            $message = "Email ou mot de passe incorrect.";
        }
    }
}
?>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Connexion - SkillNest</title>
    <link rel="stylesheet" href="/style.css?v=5">
</head>
<body>

<main class="login-container">
    <div class="course-details">

        <h1>Se connecter</h1>

        <p class="message">
            <?= htmlspecialchars($message) ?>
        </p>

        <form method="POST" action="">
            <input type="email" name="email"
                   placeholder="Votre email" required>

            <input type="password" name="password"
                   placeholder="Votre mot de passe" required>

            <button type="submit">Connexion</button>
        </form>

        <p>Vous n'avez pas de compte ?
            <a href="register.php">Créer un compte</a>
        </p>

    </div>
</main>

</body>
</html>
