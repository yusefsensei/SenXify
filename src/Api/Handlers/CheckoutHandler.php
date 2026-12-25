<?php

declare(strict_types=1);

namespace SenXify\Api\Handlers;

final class CheckoutHandler extends \SenXify\Api\Handlers\BaseHandler
{
    public string $mode = 'confirm';

    public function handle(): void
    {
        $this->requireMethod('POST');

        $checkoutId = \SenXify\Api\Runtime\Input::string($this->data, 'checkout_id');
        if ($checkoutId === '' || !method_exists(\SenXify\Orders\Checkout\CheckoutRuntime::class, 'rx_ck_fetch')) {
            \SenXify\Api\Runtime\Response::badRequest('checkout_id is required');
        }
        $uid = (string) $this->user['id'];
        $ck = \SenXify\Orders\Checkout\Checkout::fetch(\SenXify\Api\Runtime\Db::pdo(), $checkoutId, $uid);
        if ($ck === null) {
            \SenXify\Api\Runtime\Response::notFound(\SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_ck_not_found', '❌ این سفارش دیگر معتبر نیست. لطفاً مراحل را از ابتدا انجام دهید.'));
        }

        if ($this->mode === 'cancel') {
            $res = \SenXify\Orders\Checkout\Checkout::cancel(\SenXify\Api\Runtime\Db::pdo(), $checkoutId, $uid);
            if (empty($res['ok'])) {
                \SenXify\Api\Runtime\Response::fail(409, \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_ck_cancel_blocked', '⏳ این سفارش در حال پردازش است و لغو آن ممکن نیست.'), ['code' => (string) ($res['code'] ?? 'error')]);
            }
            \SenXify\Api\Runtime\Response::ok([
                'kind'        => 'cancelled',
                'checkout_id' => $checkoutId,
                'message'     => \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_ck_cancelled', '❌ خرید لغو شد و مبلغی از کیف پول شما کسر نشد.'),
            ]);
        }

        if ($this->mode === 'preview') {
            \SenXify\Api\Runtime\Response::ok(['checkout' => $this->checkoutPayload($ck, null, (string) $ck['status'] === 'awaiting_choice')]);
        }

        $choice = \SenXify\Api\Runtime\Input::string($this->data, 'choice');
        if (!in_array($choice, ['use', 'none'], true)) {
            \SenXify\Api\Runtime\Response::badRequest('choice must be use or none');
        }
        $expectedWallet = array_key_exists('expected_wallet_amount', $this->data) ? \SenXify\Api\Runtime\Input::int($this->data, 'expected_wallet_amount', 0) : null;
        $expectedExternal = array_key_exists('expected_external_amount', $this->data) ? \SenXify\Api\Runtime\Input::int($this->data, 'expected_external_amount', 0) : null;
        if ($expectedWallet === null || $expectedExternal === null) {
            \SenXify\Api\Runtime\Response::badRequest('expected_wallet_amount and expected_external_amount are required');
        }

        $checkoutTarget = (string) ($ck['target'] ?? '');
        if ($checkoutTarget !== '' && (string) ($ck['operation'] ?? '') === 'getconfigafterpay') {
            $targetInvoice = \SenXify\Api\Runtime\Db::fetchOne(
                "SELECT Service_location FROM invoice WHERE username = :t AND id_user = :u ORDER BY time_sell DESC LIMIT 1",
                [':t' => $checkoutTarget, ':u' => $uid]
            );
            if (is_array($targetInvoice) && (string) ($targetInvoice['Service_location'] ?? '') !== '') {
                $targetPanel = \SenXify\Core\Database\Db::select('marzban_panel', '*', 'name_panel', (string) $targetInvoice['Service_location'], 'select');
                if (\SenXify\Services\Panels\Drivers\JovadPanel::jovadMiniAppPanelBlocked($targetPanel)) {
                    \SenXify\Api\Runtime\Response::fail(403, \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_jovad_miniapp_blocked', '❌ خرید این پنل از طریق مینی‌اپ امکان‌پذیر نیست. لطفاً از ربات تلگرام استفاده کنید.'));
                }
            }
        }

        $res = \SenXify\Orders\Checkout\Checkout::confirm(\SenXify\Api\Runtime\Db::pdo(), $checkoutId, $uid, $choice, $expectedWallet, $expectedExternal);
        if (!empty($res['ok'])) {
            $fresh = \SenXify\Orders\Checkout\Checkout::fetch(\SenXify\Api\Runtime\Db::pdo(), $checkoutId, $uid);
            \SenXify\Api\Runtime\Response::ok([
                'kind'     => 'checkout_confirmed',
                'checkout' => $this->checkoutPayload($fresh ?? $res['checkout']),
                'message'  => \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_ck_confirmed', '✅ پرداخت تایید شد.'),
            ]);
        }
        $code = (string) ($res['code'] ?? 'error');
        if ($code === 'refresh_required' && is_array($res['checkout'] ?? null)) {
            \SenXify\Api\Runtime\Response::fail(409, \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_ck_refresh', '⚠️ موجودی کیف پول شما تغییر کرده است. لطفاً مبالغ را دوباره تایید کنید.'), [
                'code'     => 'refresh_required',
                'checkout' => $this->checkoutPayload($res['checkout'], $res['preview'] ?? null, true),
            ]);
        }
        \SenXify\Api\Runtime\Response::fail(409, \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_ck_expired', '❌ این سفارش دیگر معتبر نیست. لطفاً مراحل را از ابتدا انجام دهید.'), ['code' => $code]);
    }
}
