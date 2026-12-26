
<?php
session_start();
require "config";
$message = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $email = trim($_POST['email'] ?? '');
    $password = $_POST['password'] ?? '';

    $stmt = $pdo->prepare(
        "SELECT * FROM users WHERE email = :email"
    );

    $stmt->execute(['email' => $email]);
    $user = $stmt->fetch();

    if ($user && password_verify($password, $user['password'])) {
        session_regenerate_id(true);

        $_SESSION['userID'] = $user['userID'];
        $_SESSION['nom'] = $user['nom'];
        $_SESSION['role'] = $user['role'];

        header('Location: index.php');
        exit;
    } else {
        $message = "Email ou mot de passe incorrect.";
    }
}
?>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Connexion - SkillNest</title>
</head>
<body>

<h1>Connexion</h1>

<p><?= htmlspecialchars($message) ?></p>

<form method="POST">
    <input type="email" name="email" placeholder="Email" required>

    <input type="password" name="password"
           placeholder="Mot de passe" required>

    <button type="submit">Se connecter</button>
</form>

<a href="register.php">Créer un compte</a>

</body>
</html>
