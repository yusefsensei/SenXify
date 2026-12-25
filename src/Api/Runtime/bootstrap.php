<?php


declare(strict_types=1);

use SenXify\Core\Bootstrap\Application;



require_once dirname(__DIR__, 3) . '/src/bootstrap.php';
$senxifyApplication = Application::boot();

require_once $senxifyApplication->root . '/config.php';
require_once $senxifyApplication->root . '/function.php';
require_once $senxifyApplication->root . '/botapi.php';
require_once $senxifyApplication->root . '/panels.php';
require_once $senxifyApplication->root . '/jdf.php';
require_once $senxifyApplication->root . '/keyboard.php';

date_default_timezone_set($senxifyApplication->config->timezone);
ini_set('default_charset', $senxifyApplication->config->charset);
unset($senxifyApplication);


if (PHP_SAPI !== 'cli' && !headers_sent()) {
    header('Content-Type: application/json; charset=utf-8');
}

