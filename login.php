<?php 
declare(strict_types=1);
session_set_cookie_params([
    'secure' => !empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off',
    'httponly' => true,
    'samesite' => 'Lax'
]);

session_start();

require_once 'database.php';

ini_set('display_errors', '1');
ini_set('display_startup_errors', '1');
error_reporting(E_ALL);
require_once 'database.php';

// Fallback for servers running PHP older than 8.2 (such as the school's digm
// server), where mysqli_execute_query() doesn't exist yet. It does the same
// job with older mysqli functions: prepare the SQL, bind each value to its ?,
// then run it. On PHP 8.2 and newer the real function exists, so this block
// is skipped.
if (!function_exists('mysqli_execute_query')) {
function mysqli_execute_query(mysqli $mysql, string $query, ?array $params = null): mysqli_result|bool {
// Keep the latest statement alive until the next query, so
// mysqli_affected_rows() and mysqli_insert_id() still report its result
// (closing it would reset them).
static $last_statement = null;
 

$statement = mysqli_prepare($mysql, $query);
$last_statement = $statement;
 

if ($params !== null && $params !== []) {
$types = '';
foreach ($params as $value) {
$types .= is_int($value) ? 'i' : (is_float($value) ? 'd' : 's');
}
$values = array_values($params);
mysqli_stmt_bind_param($statement, $types, ...$values);
}
 

mysqli_stmt_execute($statement);
 

// INSERT, UPDATE and DELETE return no rows: report success with true,
// like the real function, without asking for a result.
if (mysqli_stmt_result_metadata($statement) === false) {
return true;
}
 

return mysqli_stmt_get_result($statement);
}
}



if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $email = trim($_POST['email'] ?? '');
    $plain = $_POST['password'] ?? '';
    /*$hash = password_hash($plain, PASSWORD_DEFAULT);*/

$result = mysqli_execute_query(
    $conn,
    'SELECT id, password_hash FROM users WHERE email = ?',
    [$email]
);

$user = mysqli_fetch_assoc($result);

if ($user !== null && password_verify($plain, $user['password_hash'])) {
    session_regenerate_id(true);
    $_SESSION['user_id'] = (int)$user['id'];

    header('Location: admin/index.php');
    exit;}

else{
    $error = 'invalid email or password';
}}

?>
<!DOCTYPE html>
<html lang="en">
<head> 
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>UXID 241 Cookbook - Login</title>
      <link rel="stylesheet" href="styles/style.css">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Poppins:ital,wght@0,100;0,200;0,300;0,400;0,500;0,600;0,700;0,800;0,900;1,100;1,200;1,300;1,400;1,500;1,600;1,700;1,800;1,900&display=swap" rel="stylesheet"> 
</head>
<body>
    <header class="site-header">
        <a href="index.php" class="site-logo"> Cookbook  </a>
        <nav>
</header>
<nav class="home">
        <a href="index.php">Home</a>
    </nav>
</header>
      <h1>Login or Register</h1>
      <div class="login-container">
       <form class="login-form" method = "post">
            <label for="email">Email</label>
       <input type="email" name="email" placeholder="email" required>
       <label for="password">Password</label>
            <input type="password" name="password" placeholder="password" required>
            <button type="submit">Submit</button>
        </form>
</div>
        <a href="register.php" class="signup">Don't have an Account? Register Here.</a>
       
        <?php if (!empty($error)): ?>
            <p><?= e($error)?> </p>
        <?php endif?>
        </body>
        </html>