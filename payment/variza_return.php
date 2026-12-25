<?php

/**
 * Where a buyer lands after paying through Variza (return_url).
 *
 * Variza verifies card-to-card via SMS, often minutes after the buyer has
 * closed the tab, so this page never trusts what it sees — it only reports
 * what this bot knows. The real settlement is the push to
 * variza_webhook.php; this page is a waiting room that turns into a receipt
 * if the push has already arrived.
 */

ini_set('error_log', 'error_log');
require_once __DIR__ . '/../config.php';

$order = isset($_GET['order']) ? (string) $_GET['order'] : '';
$order = preg_replace('/[^A-Za-z0-9_\-]/', '', $order);

$state = 'missing';
if ($order !== '' && \SenXify\Core\Database\Db::runtimeReady()) {
    $payment = \SenXify\Core\Database\Db::select('Payment_report', '*', 'id_order', $order, 'select');
    if (is_array($payment) && ($payment['Payment_Method'] ?? '') === 'variza') {
        $state = (($payment['payment_Status'] ?? '') === 'paid') ? 'paid' : 'waiting';
    }
}

$botUsername = '';
if (isset($usernamebot) && is_string($usernamebot) && trim($usernamebot) !== '') {
    $botUsername = ltrim(trim((string) $usernamebot), '@');
}
if ($botUsername === '' && \SenXify\Core\Database\Db::runtimeReady()) {
    $row = \SenXify\Core\Database\Db::select('setting', 'usernamebot', null, null, 'select');
    if (is_array($row) && !empty($row['usernamebot'])) {
        $botUsername = ltrim(trim((string) $row['usernamebot']), '@');
    }
}

$miniappName = 'miniapp';
if (\SenXify\Core\Database\Db::runtimeReady()) {
    $miniRow = \SenXify\Core\Database\Db::select('shopSetting', '*', 'Namevalue', 'miniapp_short_name', 'select');
    if (is_array($miniRow) && !empty($miniRow['value'])) {
        $miniappName = preg_replace('/[^A-Za-z0-9_]/', '', (string) $miniRow['value']);
        if ($miniappName === '') $miniappName = 'miniapp';
    }
}

$tgUrl = '';
if ($botUsername !== '') {
    $startParam = substr('varizapaid_' . $order, 0, 64);
    $tgUrl = 'https://t.me/' . $botUsername . '/' . $miniappName . '?startapp=' . rawurlencode($startParam);
}

if ($state === 'paid') {
    $emoji = '✅';
    $titleFa = 'پرداخت موفقیت‌آمیز بود';
    $hintFa = 'پرداخت شما توسط واریزا تأیید شد. موجودی کیف‌پول یا سفارش شما به‌صورت خودکار به‌روزرسانی شده و از طریق ربات به شما اطلاع داده خواهد شد.';
    $isFail = false;
} elseif ($state === 'waiting') {
    $emoji = '⏳';
    $titleFa = 'در انتظار تأیید پرداخت';
    $hintFa = 'واریز شما دریافت شد و در انتظار تأیید خودکار واریزا است. پس از تأیید، سرویس به‌صورت خودکار فعال خواهد شد. نیازی به اقدام دیگری نیست.';
    $isFail = false;
} else {
    $emoji = '❌';
    $titleFa = 'سفارش پیدا نشد';
    $hintFa = 'این سفارش مربوط به واریزا نیست یا شناسه آن معتبر نمی‌باشد. می‌توانید به ربات بازگردید و دوباره تلاش کنید.';
    $isFail = true;
}
?><!doctype html>
<html dir="rtl" lang="fa">
<head>
<meta charset="utf-8" />
<meta name="viewport" content="width=device-width,initial-scale=1" />
<title><?php echo htmlspecialchars($titleFa, ENT_QUOTES); ?></title>
<style>
@font-face {
    font-family: 'Vazirmatn';
    src: url('../panel/fonts/Vazirmatn-Regular.woff2') format('woff2');
    font-weight: 400;
    font-display: swap;
}
@font-face {
    font-family: 'Vazirmatn';
    src: url('../panel/fonts/Vazirmatn-Medium.woff2') format('woff2');
    font-weight: 500;
    font-display: swap;
}
@font-face {
    font-family: 'Vazirmatn';
    src: url('../panel/fonts/Vazirmatn-Bold.woff2') format('woff2');
    font-weight: 700;
    font-display: swap;
}
:root {
    --bg: #09080f;
    --surface: rgba(20, 17, 32, 0.76);
    --border: rgba(255, 255, 255, 0.12);
    --text: #f4f2fa;
    --muted: #a69ec0;
    --accent: #7c3aed;
    --accent-bright: #a78bfa;
    --green: #34d399;
    --amber: #fbbf24;
    --red: #f87171;
}
* { box-sizing: border-box; }
html, body { margin: 0; padding: 0; color: var(--text); font-family: 'Vazirmatn', Tahoma, system-ui, sans-serif; }
body {
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 24px;
    background:
        radial-gradient(90% 48% at 88% -6%, rgba(124, 58, 237, 0.24) 0%, transparent 64%),
        radial-gradient(70% 44% at 12% 96%, rgba(167, 139, 250, 0.12) 0%, transparent 66%),
        var(--bg);
}
.card {
    width: 100%;
    max-width: 450px;
    background:
        linear-gradient(162deg, rgba(255, 255, 255, 0.08) 0%, rgba(255, 255, 255, 0.02) 40%, rgba(6, 5, 14, 0.22) 100%),
        var(--surface);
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
.icon-wrap {
    width: 76px;
    height: 76px;
    margin: 0 auto 18px;
    border-radius: 50%;
    display: grid;
    place-items: center;
    background: <?php echo $isFail ? 'rgba(248,113,113,0.14)' : ($state === 'waiting' ? 'rgba(251,191,36,0.14)' : 'rgba(52,211,153,0.14)'); ?>;
    border: 1px solid <?php echo $isFail ? 'rgba(248,113,113,0.38)' : ($state === 'waiting' ? 'rgba(251,191,36,0.38)' : 'rgba(52,211,153,0.38)'); ?>;
    color: <?php echo $isFail ? 'var(--red)' : ($state === 'waiting' ? 'var(--amber)' : 'var(--green)'); ?>;
    box-shadow: inset 0 1px 0 rgba(255, 255, 255, 0.18);
}
.icon-wrap svg { width: 34px; height: 34px; }
h1 {
    margin: 0 0 10px;
    font-size: 20px;
    font-weight: 700;
    color: var(--text);
}
.muted { color: var(--muted); font-size: 14px; line-height: 1.9; margin: 0 0 20px; }
.kv {
    display: flex;
    justify-content: space-between;
    align-items: center;
    background: rgba(10, 9, 18, 0.52);
    border: 1px solid var(--border);
    border-radius: 12px;
    padding: 11px 14px;
    margin: 0 0 14px;
    font-size: 13px;
}
.kv .lbl { color: var(--muted); }
.kv .val { font-family: ui-monospace, "JetBrains Mono", monospace; color: var(--accent-bright); word-break: break-all; direction: ltr; }
.btn {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 8px;
    width: 100%;
    min-height: 46px;
    padding: 12px 18px;
    border-radius: 13px;
    border: none;
    font-family: inherit;
    font-size: 15px;
    font-weight: 600;
    cursor: pointer;
    text-decoration: none;
    transition: transform 0.15s ease, filter 0.15s ease, border-color 0.15s ease;
    margin-top: 10px;
}
.btn-primary {
    background: linear-gradient(180deg, #8b5cf6 0%, var(--accent) 52%, #6d28d9 100%);
    color: #ffffff;
    border: 1px solid rgba(255, 255, 255, 0.22);
    box-shadow: inset 0 1px 0 rgba(255, 255, 255, 0.3), 0 14px 28px -12px rgba(124, 58, 237, 0.72);
}
.btn-primary:hover { filter: brightness(1.08); transform: translateY(-1px); }
.btn-primary:active { transform: scale(0.98); }
.btn-ghost {
    background: rgba(255, 255, 255, 0.04);
    color: var(--muted);
    border: 1px solid var(--border);
    font-weight: 500;
    font-size: 13px;
    min-height: 42px;
}
.btn-ghost:hover { color: var(--text); border-color: rgba(255, 255, 255, 0.24); }
.brand-bar {
    margin-top: 20px;
    color: var(--muted);
    font-size: 11px;
    font-family: ui-monospace, monospace;
    opacity: 0.8;
}
</style>
</head>
<body>
<div class="card">
    <div class="icon-wrap" aria-hidden="true">
        <?php if ($isFail): ?>
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><line x1="15" y1="9" x2="9" y2="15"/><line x1="9" y1="9" x2="15" y2="15"/></svg>
        <?php elseif ($state === 'waiting'): ?>
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><polyline points="12 6 12 12 16 14"/></svg>
        <?php else: ?>
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"/></svg>
        <?php endif; ?>
    </div>
    <h1><?php echo htmlspecialchars($titleFa, ENT_QUOTES); ?></h1>
    <p class="muted"><?php echo htmlspecialchars($hintFa, ENT_QUOTES); ?></p>

    <div class="kv">
        <span class="lbl">کد فاکتور</span>
        <span class="val"><?php echo htmlspecialchars($order !== '' ? $order : 'unknown', ENT_QUOTES); ?></span>
    </div>

    <?php if ($tgUrl !== ''): ?>
    <a class="btn btn-primary" href="<?php echo htmlspecialchars($tgUrl, ENT_QUOTES); ?>">
        بازکردن تلگرام و بازگشت به ربات
    </a>
    <?php else: ?>
    <p class="muted">آدرس ربات روی سرور تنظیم نشده است. لطفاً از پنل ادمین وارد ربات شوید.</p>
    <?php endif; ?>

    <button class="btn btn-ghost" type="button" onclick="try{window.close();}catch(e){}">
        بستن این پنجره
    </button>

    <div class="brand-bar">
        SenXify v1.1.0 · Variza
    </div>
</div>
</body>
</html>
