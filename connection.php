<?php
    $connection=mysqli_connect("localhost", "root","");
    $db=mysqli_select_db($connection,'students_league_db');

    if (!defined('BASE_URL')) {
        $docRoot = rtrim(str_replace('\\', '/', realpath($_SERVER['DOCUMENT_ROOT'] ?? '')), '/');
        $appDir  = rtrim(str_replace('\\', '/', realpath(__DIR__)), '/');

        if ($docRoot !== '' && strpos($appDir, $docRoot) === 0) {
            $relativePath = substr($appDir, strlen($docRoot));
            $baseUrl = ($relativePath === '' ? '' : $relativePath) . '/';
        } else {
            // Fallback daca fisierul e inclus dintr-un subdirector (ex. /api sau /auth)
            $scriptDir = str_replace('\\', '/', dirname($_SERVER['SCRIPT_NAME'] ?? '/'));
            $baseUrl = rtrim($scriptDir, '/') . '/';
        }

        define('BASE_URL', $baseUrl);
    }
?>