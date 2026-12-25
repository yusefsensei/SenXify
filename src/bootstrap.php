<?php

declare(strict_types=1);

$senxifyAutoloaderPath = __DIR__ . '/Core/Bootstrap/Autoloader.php';
if (function_exists('opcache_invalidate') && !ini_get('opcache.validate_timestamps')) {
    @opcache_invalidate($senxifyAutoloaderPath, false);
}
require_once $senxifyAutoloaderPath;
unset($senxifyAutoloaderPath);

\SenXify\Core\Bootstrap\Autoloader::register();

require_once __DIR__ . '/Core/Bootstrap/constants.php';
