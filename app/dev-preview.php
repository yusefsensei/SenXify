<?php

declare(strict_types=1);

/**
 * Local design preview. Serves the real app with browser-side fixtures for
 * non-Store screens; Store data comes from the real API when config has DB.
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

if (!defined('FAOXIMA_LAZY_MYSQLI')) {
    define('FAOXIMA_LAZY_MYSQLI', true);
}

ob_start();
require __DIR__ . '/index.php';
$html = (string)ob_get_clean();

$previewBootstrap = null;
$previewKey = (string)($GLOBALS['APIKEY'] ?? '');
$previewPdo = $GLOBALS['pdo'] ?? null;
if ($previewKey !== '' && $previewPdo instanceof PDO) {
    try {
        $adminId = (int)$previewPdo->query("SELECT id_admin FROM admin ORDER BY id_admin ASC LIMIT 1")->fetchColumn();
        $previewUser = [
            'id' => $adminId > 0 ? $adminId : 999000001,
            'first_name' => 'یوسف',
            'last_name' => '',
            'username' => 'devuser',
            'language_code' => 'fa',
        ];
        $fields = [
            'auth_date' => (string)time(),
            'user' => json_encode($previewUser, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES),
        ];
        ksort($fields);
        $check = [];
        foreach ($fields as $key => $value) {
            $check[] = $key . '=' . $value;
        }
        $secret = hash_hmac('sha256', $previewKey, 'WebAppData', true);
        $fields['hash'] = hash_hmac('sha256', implode("\n", $check), $secret);
        $previewBootstrap = [
            'initData' => http_build_query($fields, '', '&', PHP_QUERY_RFC3986),
            'user' => $previewUser,
        ];
    } catch (Throwable $e) {
        $previewBootstrap = null;
    }
}

$src = 'assets/dev/preview.js?v=' . rawurlencode((string)filemtime($previewFile));
$bootstrapScript = $previewBootstrap !== null
    ? '<script>window.__SENXIFY_DEV_PREVIEW__=' . json_encode($previewBootstrap, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES | JSON_HEX_TAG | JSON_HEX_AMP | JSON_HEX_APOS | JSON_HEX_QUOT) . ';</script>' . "\n    "
    : '';
$inject = $bootstrapScript . '<script src="' . $src . '"></script>' . "\n    ";
$pos = strpos($html, '<script type="module"');
if ($pos === false) {
    http_response_code(500);
    exit('app script tag not found');
}

echo substr($html, 0, $pos) . $inject . substr($html, $pos);
