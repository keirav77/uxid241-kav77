<?php
declare(strict_types=1);

require_once 'database.php';

$error = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $email = trim($_POST['email'] ?? '');
    $plain = $_POST['password'] ?? '';
    $confirm_password = $_POST['confirm_password'] ?? '';

    if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $error = 'Please enter a valid email.';
    } elseif (strlen($plain) < 8) {
        $error = 'Password must be at least 8 characters.';
    } elseif ($plain !== $confirm_password) {
        $error = 'Passwords do not match.';
    } else {
        $hash = password_hash($plain, PASSWORD_DEFAULT);

        try {
            mysqli_execute_query(
                $conn,
                'INSERT INTO users (email, password_hash) VALUES (?, ?)',
                [$email, $hash]
            );

            header('Location: login.php');
            exit;

        } catch (mysqli_sql_exception $e) {
            if ($e->getCode() === 1062) {
                $error = 'This email is already registered.';
            } else {
                error_log($e->getMessage());
                $error = 'Registration failed. Please try again.';
            }
        }
    }
}
    ?>
   <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>UXID 241 Cookbook - Register</title>

    <link rel="icon" type="image/x-icon" href="assets/images/placeholder.png">
    <link rel="stylesheet" href="styles/normalize.css">
    <link rel="stylesheet" href="styles/style.css">
</head>
<body>
    <header class="site-header">
        <a href="index.php" class="site-logo"> Cookbook  </a>
        <nav>
        <a href="index.php">Home</a>
    </nav>
</header>
<!--Register form section login is on other page!-->
    <h1>Create an Account</h1>

    <form method="post">

        <input  type="email" name="email" placeholder="Email" required>
        <input type="password" name="password" placeholder="Password" required >
        <input type="password" name="confirm_password" placeholder="Confirm Password" required>

        <button type="submit">Register</button>

    </form>
 <a href="login.php">Already have an account? Login here.</a>
    <?php if (!empty($error)): ?>
        <p><?= htmlspecialchars($error) ?></p>
    <?php endif; ?>
   

</body>
</html>
