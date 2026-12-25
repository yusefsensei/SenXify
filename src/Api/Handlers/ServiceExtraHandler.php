<?php

declare(strict_types=1);

namespace SenXify\Api\Handlers;

use ManagePanel;
use RuntimeException;
use Throwable;

final class ServiceExtraHandler extends \SenXify\Api\Handlers\BaseHandler
{


    public ?string $mode = null;

    public function handle(): void
    {
        $mode = $this->mode ?? \SenXify\Api\Runtime\Input::string($this->data, '_mode');
        if ($mode === 'quote') {
            $this->requireMethod('GET');
            $this->handleQuote();
            return;
        }
        if ($mode === 'confirm') {
            $this->requireMethod('POST');
            $this->handleConfirm();
            return;
        }
        \SenXify\Api\Runtime\Response::badRequest('Unknown mode for service_extra');
    }

    private function handleQuote(): void
    {
        [$invoice, $panel, $kind, $pricePerUnit, $bounds, $fxKind] = $this->resolveContext('GET');

        $amount = \SenXify\Api\Runtime\Input::int($this->data, 'amount', 0);
        $total = null;
        if ($amount > 0) {
            $total = $amount * $pricePerUnit;
            $total = \SenXify\Orders\Pricing\ExchangePricing::fxFinalizeAmount($total, $panel, $fxKind);
        }

        \SenXify\Api\Runtime\Response::ok([
            'username'        => (string)$invoice['username'],
            'kind'            => $kind,
            'price_per_unit'  => (int)$pricePerUnit,
            'unit_label'      => $kind === 'time' ? \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_serviceextra_unit_day', 'روز') : \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_serviceextra_unit_gigabyte', 'گیگابایت'),
            'min'             => $bounds[0],
            'max'             => $bounds[1],
            'amount'          => $amount,
            'total_price'     => $total === null ? null : (int)$total,
            'balance'         => (float)($this->user['Balance'] ?? 0),
            'fx_enabled'      => \SenXify\Orders\Pricing\ExchangePricing::fxContext($panel, $fxKind) !== null,
            'fx_quote'        => \SenXify\Orders\Pricing\ExchangePricing::fxQuoteToken($panel, $fxKind),
            'fx_round_step'   => \SenXify\Orders\Pricing\ExchangePricing::fxContext($panel, $fxKind)['round_step'] ?? null,
        ]);
    }

    private function handleConfirm(): void
    {
        [$invoice, $panel, $kind, $pricePerUnit, $bounds, $fxKind] = $this->resolveContext('POST');

        $amount = \SenXify\Api\Runtime\Input::int($this->data, 'amount', 0);
        if ($amount <= 0) {
            \SenXify\Api\Runtime\Response::badRequest('amount must be > 0');
        }
        if (!ctype_digit((string)$amount)) {
            \SenXify\Api\Runtime\Response::badRequest('amount must be a positive integer');
        }
        if (count($bounds) === 2 && $bounds[0] > 0 && $amount < $bounds[0]) {
            \SenXify\Api\Runtime\Response::fail(422, \SenXify\Telegram\Support\Texts::senxify_render_text(\SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_serviceextra_amount_min_tpl', '❌ مقدار باید حداقل {min} باشد'), ['min' => $bounds[0]]));
        }
        if (count($bounds) === 2 && $bounds[1] > 0 && $amount > $bounds[1]) {
            \SenXify\Api\Runtime\Response::fail(422, \SenXify\Telegram\Support\Texts::senxify_render_text(\SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_serviceextra_amount_max_tpl', '❌ مقدار باید حداکثر {max} باشد'), ['max' => $bounds[1]]));
        }

        $price = (float) ($amount * $pricePerUnit);
        $price = \SenXify\Orders\Pricing\ExchangePricing::fxFinalizeAmount($price, $panel, $fxKind);
        if (\SenXify\Orders\Pricing\ExchangePricing::fxContext($panel, $fxKind) !== null && !\SenXify\Orders\Pricing\ExchangePricing::fxQuoteTokenValid(\SenXify\Api\Runtime\Input::string($this->data, 'fx_quote'), $panel, $fxKind)) {
            \SenXify\Api\Runtime\Response::fail(409, \SenXify\Orders\Pricing\ExchangePricing::fxPriceChangedApiMessage(), \SenXify\Orders\Pricing\ExchangePricing::fxPriceChangedApiObj((int) $price, \SenXify\Orders\Pricing\ExchangePricing::fxQuoteToken($panel, $fxKind)));
        }
        $fxListPrice = (float) $price;


        $discountCode = \SenXify\Api\Runtime\Input::string($this->data, 'discount_code');
        $discPriceBefore = null;
        if ($discountCode !== '') {
            $sourceProduct = \SenXify\Api\Runtime\Db::fetchOne(
                "SELECT category FROM product WHERE name_product = :n AND (FIND_IN_SET(:loc, Location) > 0 OR Location = '/all') AND (FIND_IN_SET(:agent, REPLACE(agent, ' ', '')) > 0 OR agent IN ('all', 'allusers')) LIMIT 1",
                [':n' => (string)($invoice['name_product'] ?? ''), ':loc' => (string)($invoice['Service_location'] ?? ''), ':agent' => (string)($this->user['agent'] ?? 'f')]
            );
            $categoryList = is_array($sourceProduct) ? \SenXify\Orders\Catalog\NameCascades::nmProductCategoryList($sourceProduct) : [];

            $dv = \SenXify\Orders\Discounts\DiscountRules::validateSellForCategories(\SenXify\Api\Runtime\Db::pdo(),
                $discountCode,
                $kind === 'time' ? 'time' : 'volume',
                '',
                (string)($panel['code_panel'] ?? ''),
                $categoryList,
                $this->user
            );
            if (empty($dv['ok'])) {
                \SenXify\Api\Runtime\Response::fail(422, (string)($dv['reason'] ?? \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_purchase_invalid_discount_code', '❌ کد تخفیف نامعتبر است.')));
            }
            $discPriceBefore = $price;
            $price = \SenXify\Orders\Pricing\ExchangePricing::fxFinalizeAmount(\SenXify\Orders\Discounts\DiscountRules::applyToPrice($dv['row'], $price), $panel, $fxKind);
            \SenXify\Orders\Discounts\DiscountRules::logOrderDiscount(\SenXify\Api\Runtime\Db::pdo(), [
                'id_user' => $this->user['id'],
                'id_invoice' => $invoice['id_invoice'] ?? null,
                'code' => $discountCode,
                'kind' => 'sell',
                'value_type' => $dv['value_type'],
                'value_raw' => $dv['value'],
                'price_before' => $discPriceBefore,
                'discount_amount' => $discPriceBefore - $price,
                'price_after' => $price,
                'section' => $kind === 'time' ? 'time' : 'volume',
            ]);
        }


        $discount = (int)($this->user['pricediscount'] ?? 0);
        $finalPrice = $price;
        if ($discount !== 0) {
            $finalPrice = $finalPrice - (($finalPrice * $discount) / 100);
        }
        $finalPrice = (int) round($finalPrice);
        $finalPrice = (int) \SenXify\Orders\Pricing\ExchangePricing::fxFinalizeAmount($finalPrice, $panel, $fxKind);
        $fxBaseUnit = \SenXify\Orders\Pricing\ExchangePricing::fxPanelRawUnitPrice($panel, $this->fxPriceField($invoice, $kind), (string)($this->user['agent'] ?? 'f'));
        $fxSnapshot = \SenXify\Orders\Pricing\ExchangePricing::fxPricingSnapshot($panel, $fxKind, $amount * ($fxBaseUnit ?? 0), $finalPrice, $fxListPrice - $finalPrice, ['quantity' => $amount, 'unit_price' => (int) $pricePerUnit, 'source_channel' => 'miniapp']);

        $requestId = \SenXify\Api\Runtime\Input::string($this->data, 'operation_id');
        if ($requestId !== '' && !preg_match('/^[A-Za-z0-9_-]{16,64}$/D', $requestId)) {
            \SenXify\Api\Runtime\Response::badRequest('شناسه عملیات نامعتبر است');
        }
        $operationId = $requestId === '' ? 'extra_' . bin2hex(random_bytes(16))
            : 'extra_' . substr(hash('sha256', json_encode([(string) $this->user['id'], $invoice['username'], $kind, strtolower($requestId)], JSON_THROW_ON_ERROR)), 0, 48);
        $operationType = $kind === 'time' ? 'extra_time_user' : 'extra_user';
        $existing = \SenXify\Services\Fulfillment\WalletExtensions::blockingOperation(
            \SenXify\Api\Runtime\Db::pdo(), (string) $this->user['id'], (string) $invoice['username'],
            $operationType, (string) $invoice['id_invoice'], $operationId
        );
        if ($existing !== null) {
            \SenXify\Api\Runtime\Response::fail(503, 'وضعیت ثبت خرید مشخص نیست؛ با شناسه پیگیری با پشتیبانی در ارتباط باشید.', ['operation_id' => $existing]);
            return;
        }

        $balance = (float)($this->user['Balance'] ?? 0);
        $agent = (string)($this->user['agent'] ?? 'f');


        $maxBuyAgent = (int)($this->user['maxbuyagent'] ?? 0);
        if ($maxBuyAgent !== 0 && $agent === 'n2') {
            if (($balance - $finalPrice) < (-1 * $maxBuyAgent)) {
                \SenXify\Api\Runtime\Response::fail(403, \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_serviceaction_purchase_limit_exhausted', '❌ مبلغ مجاز خرید شما به اتمام رسیده است.'));
            }
        }


        $walletState = is_callable([\SenXify\Orders\Checkout\Checkout::class, 'available']) ? \SenXify\Orders\Checkout\Checkout::available(\SenXify\Api\Runtime\Db::pdo(), $this->user['id']) : ['balance' => (int) $balance, 'available' => (int) $balance];
        $shortfall = $finalPrice - (float) $walletState['available'];
        if ($shortfall > 0 && $agent !== 'n2') {
            \SenXify\Api\Runtime\Response::fail(
                402,
                \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_renewconfirm_insufficient_balance', '❌ موجودی کیف پول شما کافی نیست. لطفاً ابتدا از بخش کیف پول موجودی خود را افزایش دهید.'),
                [
                    'code'      => 'insufficient_balance',
                    'redirect'  => 'wallet',
                    'shortfall' => (int) ceil($shortfall),
                    'balance'   => (float) $walletState['available'],
                    'price'     => (float) $finalPrice,
                ]
            );
            return;
        }


        $pendingRowId = 0;
        $managePanel = new ManagePanel();
        $beforeSnapshot = is_callable([\SenXify\Services\Fulfillment\ProviderState::class, 'panelSnapshot'])
            ? \SenXify\Services\Fulfillment\ProviderState::panelSnapshot($managePanel, (string)$panel['name_panel'], (string)$invoice['username'], (string)($panel['type'] ?? ''))
            : null;
        $targetState = null;
        if (is_array($beforeSnapshot) && !empty($beforeSnapshot['ok']) && !empty($beforeSnapshot['exists'])) {
            $targetState = $kind === 'time'
                ? ['expire' => max(time(), (int)($beforeSnapshot['expire'] ?? 0)) + ((int)$amount * 86400)]
                : ['data_limit' => (int)($beforeSnapshot['data_limit'] ?? 0) + ((int)$amount * 1073741824)];
        }
        $operationValue = [
            'operation_id' => $operationId,
            'invoice_id' => (string)($invoice['id_invoice'] ?? ''),
            'panel' => (string)$panel['name_panel'],
            'kind' => $kind,
            'amount' => (int)$amount,
            'discount_code' => $discountCode,
            'before' => empty($beforeSnapshot['exists']) ? null : \SenXify\Services\Fulfillment\ProviderState::limits($beforeSnapshot),
            'target' => $targetState,
            'wallet_state' => 'charged',
        ];
        $pdo = \SenXify\Api\Runtime\Db::pdo();
        $ledgerNote = $kind === 'time'
            ? \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_serviceextra_ledger_debit_time', 'خرید زمان اضافه')
            : \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_serviceextra_ledger_debit_volume', 'خرید حجم اضافه');
        $reservation = \SenXify\Services\Fulfillment\WalletExtensions::reserve(
            $pdo, $this->user, (string) $invoice['username'], $operationValue, $operationType, $finalPrice, $agent, $ledgerNote
        );
        if (!$reservation['ok']) {
            $reason = $reservation['reason'];
            if (!empty($reservation['blocking_operation'])) {
                try {
                    \SenXify\Services\Fulfillment\WalletExtensions::reconcileUncertain(
                        $pdo, (string) $this->user['id'], $reservation['blocking_operation'], $managePanel, $panel
                    );
                } catch (Throwable $error) {
                    \SenXify\Api\Runtime\Logger::warn('Extension read-back could not be recorded', ['operation_id' => $reservation['blocking_operation']]);
                }
            }
            \SenXify\Api\Runtime\Logger::error('Service extra operation could not be recorded', ['operation_id' => $operationId, 'error' => $reason]);
            if ($reservation['unknown'] || in_array($reason, ['operation_pending', 'operation_already_recorded'], true)) {
                \SenXify\Api\Runtime\Response::fail(503, 'وضعیت ثبت خرید مشخص نیست؛ با شناسه پیگیری با پشتیبانی در ارتباط باشید.', ['operation_id' => $reservation['blocking_operation'] ?? $operationId]);
            }
            if (str_starts_with($reason, 'discount_')) {
                \SenXify\Api\Runtime\Response::fail(409, 'کد تخفیف دیگر قابل استفاده نیست. لطفاً خرید را دوباره انجام دهید.');
            }
            if ($reason === 'insufficient_balance') {
                \SenXify\Api\Runtime\Response::fail(402, 'موجودی کیف پول شما کافی نیست.');
            }
            \SenXify\Api\Runtime\Response::fail(500, 'ثبت درخواست خرید انجام نشد؛ مبلغی کسر نشد. لطفاً دوباره تلاش کنید.');
            return;
        }
        $pendingRowId = $reservation['id'];
        $newBalance = $reservation['new_balance'];

        $execution = \SenXify\Services\Fulfillment\WalletExtensions::applyReserved(
            $pdo, $pendingRowId, (string) $this->user['id'], $operationValue,
            $managePanel, $panel, (string) $invoice['username'], (int) $amount
        );
        $result = $execution['result'];
        $operationValue = $execution['order'];
        $beforeSnapshot = $operationValue['before'];
        if ($execution['outcome'] !== 'applied') {
            $reason = is_array($result) ? \SenXify\Services\Panels\PanelMessages::rx_panel_error_text($result['msg'] ?? $result, $result['detail'] ?? null) : htmlspecialchars((string)$result, ENT_QUOTES, 'UTF-8');
            \SenXify\Api\Runtime\Logger::error('ManagePanel extra_* failed', [
                'kind'     => $kind,
                'user_id'  => $this->user['id'],
                'panel'    => $panel['name_panel'],
                'username' => $invoice['username'],
                'reason'   => $reason,
            ]);

            $uncertain = $execution['outcome'] === 'uncertain';
                if ($uncertain) {
                    $errorTitle = $kind === 'time'
                        ? \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_serviceextra_error_title_time', 'خطای خرید زمان اضافه')
                        : \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_serviceextra_error_title_volume', 'خطای خرید حجم اضافه');
                    $this->reportError(
                        \SenXify\Telegram\Support\Texts::senxify_render_text(\SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_serviceextra_uncertain_report_tpl', "{error_title}\n<blockquote>نام پنل : {panel_name}</blockquote>\n<blockquote>نام کاربری سرویس : {username}</blockquote>\n<blockquote>نتیجه عملیات در پنل قابل تشخیص نیست : {reason}</blockquote>"), [
                            'error_title' => $errorTitle,
                            'panel_name' => $panel['name_panel'],
                            'username' => \SenXify\Services\Panels\Drivers\Guard::guardDisplayUsername($invoice['username'], $panel),
                            'reason' => $reason,
                        ]) . "\n<blockquote>شناسه کاربر: <code>" . htmlspecialchars((string)$this->user['id'], ENT_QUOTES, 'UTF-8') . "</code></blockquote>"
                        . "\n<blockquote>شناسه عملیات: <code>" . $operationId . "</code></blockquote>"
                        . "\n<blockquote>مبلغ: " . number_format($finalPrice) . " تومان</blockquote>"
                        . "\n<blockquote>مقدار درخواست: " . (int)$amount . ($kind === 'time' ? ' روز' : ' گیگابایت') . "</blockquote>"
                    );
                    \SenXify\Api\Runtime\Logger::critical('extra outcome uncertain; no refund issued', [
                        'user_id' => $this->user['id'],
                        'invoice' => $operationId,
                        'kind' => $kind,
                    ]);
                    \SenXify\Api\Runtime\Response::fail(503, 'نتیجه عملیات در پنل مشخص نیست؛ لطفاً با شناسه پیگیری با پشتیبانی در ارتباط باشید.', ['operation_id' => $operationId]);
                }

                try {
                    \SenXify\Services\Fulfillment\WalletExtensions::refund(
                        $pdo, $pendingRowId, $this->user, $operationValue, $finalPrice, $result,
                        \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_serviceextra_refund_note', 'بازگشت وجه به دلیل خطا در سرویس اضافه')
                    );
                } catch (Throwable $e) {
                    \SenXify\Api\Runtime\Logger::critical('Service extra refund requires review', ['operation_id' => $operationId, 'error' => $e->getMessage()]);
                    \SenXify\Api\Runtime\Response::fail(503, 'بازگشت وجه تکمیل نشد؛ لطفاً با شناسه پیگیری با پشتیبانی در ارتباط باشید.', ['operation_id' => $operationId]);
                }
                $errorTitle = $kind === 'time'
                    ? \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_serviceextra_error_title_time', 'خطای خرید زمان اضافه')
                    : \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_serviceextra_error_title_volume', 'خطای خرید حجم اضافه');
                $this->reportError(
                    \SenXify\Telegram\Support\Texts::senxify_render_text(\SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_serviceextra_error_report_tpl', "{error_title}\n<blockquote>نام پنل : {panel_name}</blockquote>\n<blockquote>نام کاربری سرویس : {username}</blockquote>\n<blockquote>دلیل خطا : {reason}</blockquote>"), [
                        'error_title' => $errorTitle,
                        'panel_name' => $panel['name_panel'],
                        'username' => \SenXify\Services\Panels\Drivers\Guard::guardDisplayUsername($invoice['username'], $panel),
                        'reason' => $reason,
                    ])
                );
                $human = $kind === 'time'
                    ? \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_serviceextra_generic_error_time', '❌ خطایی در خرید زمان اضافه رخ داده با پشتیبانی در ارتباط باشید')
                    : \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_serviceextra_generic_error_volume', '❌ خطایی در خرید حجم اضافه رخ داده با پشتیبانی در ارتباط باشید');
                \SenXify\Api\Runtime\Response::fail(502, $human);
        }

        \SenXify\Orders\Discounts\DiscountRules::logSale(\SenXify\Api\Runtime\Db::pdo(), [
            'id_user' => $this->user['id'],
            'id_invoice' => $invoice['id_invoice'] ?? null,
            'Service_location' => $invoice['Service_location'],
            'kind' => $kind === 'time' ? 'time' : 'volume',
            'name_product' => $invoice['name_product'] ?? null,
            'amount' => $finalPrice,
            'source' => 'miniapp',
        ]);


        try {
            $oldDataLimit = '';
            $oldExpire = '';
            if (is_array($beforeSnapshot) && !empty($beforeSnapshot['ok']) && !empty($beforeSnapshot['exists'])) {
                $oldDataLimit = (string)($beforeSnapshot['data_limit'] ?? '');
                $oldExpire    = (string)($beforeSnapshot['expire'] ?? '');
            } else {
                try {
                    $remote = $managePanel->DataUser($invoice['Service_location'], $invoice['username']);
                    if (is_array($remote)) {
                        $oldDataLimit = (string)($remote['data_limit'] ?? '');
                        $oldExpire    = (string)($remote['expire'] ?? '');
                    }
                } catch (Throwable $e) {  }
            }

            if ($kind === 'time') {
                $value = json_encode([
                    'day'             => $amount,
                    'priceـper_day'   => (int)$pricePerUnit,
                    'old_volume'      => $oldDataLimit,
                    'expire_old'      => $oldExpire,
                ], JSON_UNESCAPED_UNICODE);
                $value = \SenXify\Orders\Pricing\ExchangePricing::fxValueWithSnapshot($value, $fxSnapshot);
                $type = 'extra_time_user';
            } else {
                $value = json_encode([
                    'volume_value'    => $amount,
                    'priceـper_gig'   => (int)$pricePerUnit,
                    'old_volume'      => $oldDataLimit,
                    'expire_old'      => $oldExpire,
                ], JSON_UNESCAPED_UNICODE);
                $value = \SenXify\Orders\Pricing\ExchangePricing::fxValueWithSnapshot($value, $fxSnapshot);
                $type = 'extra_user';
            }

            if (!\SenXify\Services\Fulfillment\WalletExtensions::complete(
                $pdo, $pendingRowId, (string) $this->user['id'], $operationValue, (array) json_decode($value, true), $result
            )) {
                throw new RuntimeException('extension_completion_unavailable');
            }
        } catch (Throwable $e) {
            \SenXify\Api\Runtime\Logger::warn('service_other completion failed (extra)', ['err' => $e->getMessage()]);
            \SenXify\Api\Runtime\Response::fail(503, 'نتیجه عملیات در پنل مشخص نیست؛ لطفاً با شناسه پیگیری با پشتیبانی در ارتباط باشید.', ['operation_id' => $operationId]);
            return;
        }

        if (method_exists(\SenXify\Telegram\Support\Texts::class, 'senxify_public_purchase_log_event')) {
            \SenXify\Telegram\Support\Texts::senxify_public_purchase_log_event($kind === 'time' ? 'time_extra' : 'volume_topup', [
                'user_id' => $this->user['id'],
                'amount'  => $amount,
                'price'   => number_format((float)$finalPrice),
            ], $this->setting);
        }

        \SenXify\Api\Runtime\Logger::debug('Inline extra purchase completed', [
            'kind'     => $kind,
            'user_id'  => $this->user['id'],
            'username' => $invoice['username'],
            'amount'   => $amount,
            'price'    => $finalPrice,
        ]);

        $msg = $kind === 'time'
            ? \SenXify\Telegram\Support\Texts::senxify_render_text(\SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_serviceextra_success_time_tpl', '✅ {amount} روز به سرویس شما اضافه شد.'), ['amount' => $amount])
            : \SenXify\Telegram\Support\Texts::senxify_render_text(\SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_serviceextra_success_volume_tpl', '✅ {amount} گیگابایت به سرویس شما اضافه شد.'), ['amount' => $amount]);

        \SenXify\Api\Runtime\Response::ok([
            'kind'          => 'done',
            'message'       => $msg,
            'extra_kind'    => $kind,
            'extra_amount'  => $amount,
            'price'         => $finalPrice,
            'balance_after' => $newBalance,
            'operation_id'  => $operationId,
        ]);
    }


    private function resolveContext(string $method): array
    {
        $username = \SenXify\Api\Runtime\Input::string($this->data, 'username');
        if ($username === '') {
            \SenXify\Api\Runtime\Response::badRequest('username is required');
        }
        $kind = strtolower(\SenXify\Api\Runtime\Input::string($this->data, 'kind'));
        if (!in_array($kind, ['time', 'volume'], true)) {
            \SenXify\Api\Runtime\Response::badRequest("kind must be 'time' or 'volume'");
        }

        $invoice = \SenXify\Api\Runtime\Db::fetchOne(
            'SELECT * FROM invoice WHERE id_user = :u AND username = :n LIMIT 1',
            [':u' => $this->user['id'], ':n' => $username]
        );
        if ($invoice === null) {
            \SenXify\Api\Runtime\Response::notFound('Service not found');
        }

        if ($method === 'POST'
            && !in_array((string)$invoice['Status'], ['active','end_of_time','end_of_volume','sendedwarn','send_on_hold'], true)) {
            \SenXify\Api\Runtime\Response::fail(409, \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_serviceextra_status_invalid_restart', '❌ خرید با خطا مواجه گردید مراحل را مجدد انجام دهید.'));
        }

        $panel = \SenXify\Core\Database\Db::select('marzban_panel', '*', 'name_panel', $invoice['Service_location'], 'select');
        if (empty($panel)) {
            \SenXify\Api\Runtime\Response::notFound('Panel not found');
        }
        if (($panel['status_extend'] ?? '') === 'off_extend') {
            \SenXify\Api\Runtime\Response::fail(409, $kind === 'time'
                ? \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_serviceextra_time_unavailable_panel', '❌ امکان خرید زمان اضافه در این پنل وجود ندارد')
                : \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_serviceextra_volume_unavailable_panel', '❌ امکان خرید حجم اضافه در این پنل وجود ندارد'));
        }


        $featKey = $kind === 'time' ? 'timeextra' : 'extravolume';
        if (!\SenXify\Services\Panels\PanelFeatures::panel_feature_enabled($panel, $featKey)) {
            \SenXify\Api\Runtime\Response::fail(409, \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_serviceextra_feature_unavailable', '❌ این قابلیت درحال حاضر در دسترس نیست'));
        }


        if ($kind === 'time' && ($invoice['name_product'] ?? '') === 'سرویس تست') {
            \SenXify\Api\Runtime\Response::fail(409, \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_serviceextra_test_service_unavailable', '❌ این قابلیت برای سرویس تست در دسترس نیست'));
        }

        $agent = (string)($this->user['agent'] ?? 'f');
        $isCustomService = in_array($invoice['name_product'] ?? '', ['🛍 حجم دلخواه', '⚙️ سرویس دلخواه'], true);
        $priceField = $this->fxPriceField($invoice, $kind);
        if ($isCustomService) {
            $fxKind = $kind === 'time' ? 'custom_time' : 'custom_volume';
        } else {
            $fxKind = $kind === 'time' ? 'extra_time' : 'extra_volume';
        }
        $pricePerUnit = (int) \SenXify\Orders\Pricing\ExchangePricing::fxAdjustBaseToman($this->jsonAgentValue($panel[$priceField] ?? '', $agent, 0), $panel, $fxKind);
        if ($pricePerUnit <= 0) {
            \SenXify\Api\Runtime\Response::fail(503, \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_serviceextra_tariff_not_configured', '❌ تعرفه خرید اضافه روی این پنل تنظیم نشده است.'));
        }


        if ($kind === 'time') {
            $min = max(1, (int) $this->jsonAgentValue($panel['maintime'] ?? '', $agent, 1));
            $max = (int) $this->jsonAgentValue($panel['maxtime'] ?? '', $agent, 0);
        } else {
            $min = max(1, (int) $this->jsonAgentValue($panel['mainvolume'] ?? '', $agent, 1));
            $max = (int) $this->jsonAgentValue($panel['maxvolume'] ?? '', $agent, 0);
        }
        if ($max <= 0) $max = 9999;

        return [$invoice, $panel, $kind, $pricePerUnit, [$min, $max], $fxKind];
    }

    private function fxPriceField(array $invoice, string $kind): string
    {
        if (in_array($invoice['name_product'] ?? '', ['🛍 حجم دلخواه', '⚙️ سرویس دلخواه'], true)) {
            return $kind === 'time' ? 'pricecustomtime' : 'pricecustomvolume';
        }
        return $kind === 'time' ? 'priceextratime' : 'priceextravolume';
    }

    private function jsonAgentValue($raw, string $agent, $default = '')
    {
        if (is_array($raw)) return $raw[$agent] ?? $default;
        if (!is_string($raw) || $raw === '') return $default;
        $decoded = json_decode($raw, true);
        if (!is_array($decoded)) return $default;
        return $decoded[$agent] ?? $default;
    }

    private function reportError(string $text): void
    {
        $channel = (string)($this->setting['Channel_Report'] ?? '');
        if ($channel === '') return;
        $errorRow = \SenXify\Core\Database\Db::select('topicid', 'idreport', 'report', 'errorreport', 'select');
        $topic = is_array($errorRow) ? (string)($errorRow['idreport'] ?? '') : '';
        try {
            telegram('sendmessage', [
                'chat_id'           => $channel,
                'message_thread_id' => $topic,
                'text'              => $text,
                'parse_mode'        => 'HTML',
            ]);
        } catch (Throwable $e) {  }
    }
}

