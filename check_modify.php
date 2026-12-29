<?php

include 'connection.php';

if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

$basePath = defined('BASE_URL') ? BASE_URL : '/dev/';

$_SESSION['table'] = $_POST['table'];

if(isset($_POST["btn_update"])){
    header("Location: ".$basePath."update.php");
    exit();
}
elseif(isset($_POST["btn_insert"])){
    header("Location: ".$basePath."insert.php");
    exit();
}
elseif(isset($_POST["btn_delete"])){
    header("Location: ".$basePath."delete.php");
    exit();
}
else{
    header("Location: ".$basePath."admin.php");
    exit();
}
?>
