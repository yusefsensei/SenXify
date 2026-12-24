<?php
ini_set('error_log', 'error_log');
require_once __DIR__ . '/../config.php';

$botUsername = isset($usernamebot) ? ltrim(trim((string) $usernamebot), '@') : '';
$botUrl = $botUsername !== '' ? ('https://t.me/' . $botUsername) : '#';
?>
<!DOCTYPE html>
<html lang="fa" dir="rtl">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
<title>بازگشت از بلوپال</title>
<style>
@font-face {
    font-family: 'Vazirmatn';
    src: url('/panel/fonts/Vazirmatn-Regular.woff2') format('woff2');
    font-weight: 400;
    font-display: swap;
}
@font-face {
    font-family: 'Vazirmatn';
    src: url('/panel/fonts/Vazirmatn-Medium.woff2') format('woff2');
    font-weight: 500;
    font-display: swap;
}
@font-face {
    font-family: 'Vazirmatn';
    src: url('/panel/fonts/Vazirmatn-Bold.woff2') format('woff2');
    font-weight: 700;
    font-display: swap;
}

:root {
    --bg: #09080f;
    --card-bg: rgba(20, 17, 32, 0.76);
    --border: rgba(255, 255, 255, 0.12);
    --text: #f4f2fa;
    --text-muted: #a69ec0;
    --purple: #7c3aed;
    --purple-hover: #8b5cf6;
    --success: #34d399;
    --success-bg: rgba(52, 211, 153, 0.14);
}

* { box-sizing: border-box; }

html, body {
    height: 100%;
    margin: 0;
}

body {
    background:
        radial-gradient(90% 48% at 88% -6%, rgba(124, 58, 237, 0.24) 0%, transparent 64%),
        radial-gradient(70% 44% at 12% 96%, rgba(52, 211, 153, 0.10) 0%, transparent 66%),
        var(--bg);
    color: var(--text);
    font-family: 'Vazirmatn', 'Tahoma', sans-serif;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 20px;
}

.card {
    width: 100%;
    max-width: 430px;
    background:
        linear-gradient(162deg, rgba(255, 255, 255, 0.08) 0%, rgba(255, 255, 255, 0.02) 40%, rgba(6, 5, 14, 0.22) 100%),
        var(--card-bg);
    border: 1px solid var(--border);
    border-radius: 22px;
    padding: 34px 26px 26px;
    text-align: center;
    backdrop-filter: blur(22px) saturate(160%);
    -webkit-backdrop-filter: blur(22px) saturate(160%);
    box-shadow:
        inset 0 1px 0 rgba(255, 255, 255, 0.18),
        inset 0 -1px 0 rgba(0, 0, 0, 0.34),
        0 28px 64px -20px rgba(0, 0, 0, 0.92);
}

.icon-badge {
    width: 72px;
    height: 72px;
    margin: 0 auto 20px;
    border-radius: 50%;
    background: var(--success-bg);
    border: 1px solid rgba(52, 211, 153, 0.36);
    box-shadow: inset 0 1px 0 rgba(255, 255, 255, 0.18), 0 12px 28px -12px rgba(52, 211, 153, 0.45);
    display: flex;
    align-items: center;
    justify-content: center;
}

.icon-badge svg {
    width: 34px;
    height: 34px;
    stroke: var(--success);
}

h1 {
    font-size: 19px;
    font-weight: 700;
    margin: 0 0 10px;
    color: var(--text);
}

p {
    font-size: 14px;
    line-height: 1.9;
    color: var(--text-muted);
    margin: 0 0 26px;
}

.btn {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 8px;
    width: 100%;
    min-height: 46px;
    padding: 12px 18px;
    background: linear-gradient(180deg, #8b5cf6 0%, var(--purple) 52%, #6d28d9 100%);
    color: #fff;
    text-decoration: none;
    font-family: inherit;
    font-size: 15px;
    font-weight: 600;
    border-radius: 13px;
    border: 1px solid rgba(255, 255, 255, 0.22);
    box-shadow: inset 0 1px 0 rgba(255, 255, 255, 0.3), 0 14px 28px -12px rgba(124, 58, 237, 0.72);
    cursor: pointer;
    transition: transform 0.15s ease, filter 0.15s ease;
}

.btn:hover, .btn:focus-visible {
    filter: brightness(1.08);
    transform: translateY(-1px);
    outline: 2px solid var(--purple-hover);
    outline-offset: 2px;
}

.hint {
    margin-top: 18px;
    font-size: 12px;
    color: var(--text-muted);
}
</style>
</head>
<body>
    <div class="card">
        <div class="icon-badge">
            <svg viewBox="0 0 24 24" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                <polyline points="20 6 9 17 4 12"></polyline>
            </svg>
        </div>
        <h1>پرداخت شما با موفقیت انجام شد</h1>
        <p>
            پرداخت شما توسط بلوپال تأیید شد. موجودی کیف‌پول یا سفارش شما
            به‌صورت خودکار به‌روزرسانی شده و از طریق ربات به شما اطلاع داده
            خواهد شد.
        </p>
        <a class="btn" href="<?php echo htmlspecialchars($botUrl, ENT_QUOTES, 'UTF-8'); ?>">بازگشت به ربات</a>
        <div class="hint">می‌توانید وضعیت دقیق سفارش را از داخل ربات یا مینی‌اپ پیگیری کنید.</div>
    </div>
</body>
</html>
