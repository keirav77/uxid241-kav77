<?php
declare(strict_types=1);
//Hardening the Session Cookie Parameters (6-Sessions and Auth)
session_set_cookie_params([
    'secure' => !empty($_SERVER['HTTPS']),
    'httponly' => true, //stops cross site attacks//
    'samesite' => 'Lax',
]);

session_start();

if (!isset($_SESSION['user_id'])) {
    header('Location: ../login.php');
    exit;
}
?>