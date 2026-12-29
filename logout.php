<?php
    if (session_status() === PHP_SESSION_NONE) {
        session_start();
    }
    $_SESSION["logged_in"] = false;
    $_SESSION["admin"] = 0;

    $basePath = defined('BASE_URL') ? BASE_URL : '/dev/';

    header("Location: " . $basePath . "index.php");
    exit();
?>
