<?php

declare(strict_types=1);

/**
 * Local design preview. Serves the real app with browser-side fixture data.
 * Never available outside loopback; production (Apache/FPM) denies unless
 * FAOXIMA_DEV_PREVIEW=1 is explicitly set on the server.
 */

$remote = (string)($_SERVER['REMOTE_ADDR'] ?? '');
$loopback = in_array($remote, ['127.0.0.1', '::1'], true);
$builtin = PHP_SAPI === 'cli-server';
$envAllowed = getenv('FAOXIMA_DEV_PREVIEW') === '1';

if (!$loopback || (!$builtin && !$envAllowed)) {
    http_response_code(404);
    exit('Not found');
}

$previewFile = __DIR__ . '/assets/dev/preview.js';
if (!is_file($previewFile)) {
    http_response_code(500);
    exit('preview.js missing');
}

header('X-Robots-Tag: noindex, nofollow');

ob_start();
require __DIR__ . '/index.php';
$html = (string)ob_get_clean();

$src = 'assets/dev/preview.js?v=' . rawurlencode((string)filemtime($previewFile));
$inject = '<script src="' . $src . '"></script>' . "\n    ";
$pos = strpos($html, '<script type="module"');
if ($pos === false) {
    http_response_code(500);
    exit('app script tag not found');
}

echo substr($html, 0, $pos) . $inject . substr($html, $pos);
