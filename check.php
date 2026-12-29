<?php

require_once 'connection.php';

if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

$_SESSION["logged_in"] = false;
$_SESSION["username"] = "";
$_SESSION["admin"] = 0;

$basePath = defined('BASE_URL') ? BASE_URL : '/dev/';

if (isset($_POST['email'], $_POST['psw'])) {
    $email = trim($_POST['email']);
    $password = $_POST['psw'];

    if ($email === 'admin' && $password === 'admin') {
        $_SESSION["admin"] = 1;
        header("Location: " . $basePath . "admin.php");
        exit();
    }

    $stmt = mysqli_prepare($connection, "SELECT Email, Parola FROM studenti WHERE Email = ? AND Parola = ? LIMIT 1");
    if ($stmt) {
        mysqli_stmt_bind_param($stmt, "ss", $email, $password);
        mysqli_stmt_execute($stmt);
        $result = mysqli_stmt_get_result($stmt);

        if ($result && mysqli_num_rows($result) > 0) {
            $_SESSION["logged_in"] = true;
            $_SESSION["username"] = $email;
        }
        mysqli_stmt_close($stmt);
    }

    header("Location: " . $basePath . "profile.php");
    exit();
}

header("Location: " . $basePath . "login.php");
exit();