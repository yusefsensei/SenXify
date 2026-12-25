<?php

declare(strict_types=1);

namespace SenXify\Api\Handlers;

use CURLFile;
use InvalidArgumentException;
use ManagePanel;
use PDOException;
use Throwable;

final class PurchaseHandler extends \SenXify\Api\Handlers\BaseHandler
{
    public function handle(): void
    {
        $this->requireMethod('POST');

        global $textbotlang, $connect;

        $requestId = \SenXify\Api\Runtime\Input::string($this->data, 'operation_id');
        if ($requestId !== '' && !preg_match('/^[A-Za-z0-9_-]{16,64}$/D', $requestId)) {
            \SenXify\Api\Runtime\Response::badRequest('شناسه عملیات نامعتبر است');
        }
        $confirmation = $requestId === '' ? null : 'miniapp:' . strtolower($requestId);
        if ($confirmation !== null) {
            $original = \SenXify\Services\Fulfillment\Purchase::walletInvoiceForConfirmation(
                \SenXify\Api\Runtime\Db::pdo(), (string) $this->user['id'], $confirmation
            );
            if ($original !== null) {
                $invoice = \SenXify\Api\Runtime\Db::fetchOne('SELECT Service_location, Status FROM invoice WHERE id_invoice = ? AND id_user = ?',
                    [$original, (string) $this->user['id']]);
                if (in_array($invoice['Status'] ?? '', ['processing', 'manual_review'], true)) {
                    $originalPanel = \SenXify\Core\Database\Db::select('marzban_panel', '*', 'name_panel', $invoice['Service_location'], 'select');
                    if (is_array($originalPanel)) {
                        try {
                            \SenXify\Services\Fulfillment\Purchase::recoverWalletInvoice(
                                \SenXify\Api\Runtime\Db::pdo(), (string) $this->user['id'], $original, new ManagePanel(), $originalPanel
                            );
                        } catch (Throwable $error) {
                            \SenXify\Api\Runtime\Logger::warn('Wallet purchase read-back needs review', ['order_id' => $original]);
                        }
                    }
                }
                \SenXify\Api\Runtime\Response::fail(409, 'این درخواست خرید قبلاً ثبت شده است. سفارش را با شناسه زیر پیگیری کنید.', ['operation_id' => $original]);
                return;
            }
        }

        $managePanel = new ManagePanel();
        $errorReport   = (string)(\SenXify\Core\Database\Db::select('topicid', 'idreport', 'report', 'errorreport',  'select')['idreport'] ?? '');
        $porsantReport = (string)(\SenXify\Core\Database\Db::select('topicid', 'idreport', 'report', 'porsantreport', 'select')['idreport'] ?? '');
        $buyReport     = (string)(\SenXify\Core\Database\Db::select('topicid', 'idreport', 'report', 'buyreport',     'select')['idreport'] ?? '');


        $codePanel = $this->resolveCountryId();
        if ($codePanel === '') {
            \SenXify\Api\Runtime\Response::badRequest('country_id is required');
        }
        $panel = \SenXify\Core\Database\Db::select('marzban_panel', '*', 'code_panel', $codePanel, 'select');
        if (empty($panel)) {
            \SenXify\Api\Runtime\Response::fail(404, \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_purchase_panel_not_found', 'پنل انتخابی موجود نیست.'));
        }
        if (\SenXify\Services\Panels\Drivers\JovadPanel::jovadMiniAppReject($panel)) {
            return;
        }
        if (($panel['status'] ?? '') === 'disable') {
            \SenXify\Api\Runtime\Response::fail(409, \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_purchase_panel_disabled', 'پنل انتخابی درحال حاضر فعال نیست'));
        }
        if (\SenXify\Services\Panels\PanelLimits::panel_creation_limit_reached($panel)) {
            \SenXify\Api\Runtime\Response::fail(409, \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_purchase_panel_limit_reached', 'ظرفیت ساخت کانفیگ در این پنل تکمیل شده است.'));
        }


        $panel['_custom_quote_user'] = [(string)$this->user['id'], (string)($this->user['agent'] ?? 'f'), (int)($this->user['pricediscount'] ?? 0)];
        $customService = \SenXify\Api\Runtime\Input::array($this->data, 'custom_service');
        if (empty($customService)) {
            $serviceId = \SenXify\Api\Runtime\Input::string($this->data, 'service_id');
            if ($serviceId === '') {
                \SenXify\Api\Runtime\Response::badRequest('service_id is required');
            }
            $product = \SenXify\Api\Runtime\Db::fetchOne(
                "SELECT * FROM product
                  WHERE code_product = :code
                    AND (FIND_IN_SET(:location, Location) > 0 OR Location = '/all')
                    AND (FIND_IN_SET(:agent, REPLACE(agent, ' ', '')) > 0 OR agent IN ('all', 'allusers'))
                  LIMIT 1",
                [
                    ':code' => $serviceId,
                    ':location' => (string)($panel['name_panel'] ?? ''),
                    ':agent' => (string)($this->user['agent'] ?? 'f'),
                ]
            );
        } else {
            $product = $this->buildCustomProduct($panel, $customService);
        }

        if (empty($product)) {
            \SenXify\Api\Runtime\Response::fail(404, \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_purchase_product_not_found', 'محصول انتخابی پیدا نشد'));
        }

        if (!$this->productIsAllowedForAgent((array)$product, $this->user['agent'])) {
            \SenXify\Api\Runtime\Response::fail(403, \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_purchase_product_not_allowed_for_agent', 'این محصول برای نوع کاربری شما فعال نیست'));
        }

        $fxKinds = empty($customService) ? 'product' : ['custom_volume', 'custom_time'];
        if (empty($customService)) {
            $product = \SenXify\Orders\Pricing\ExchangePricing::fxApplyToProduct($product, $panel);
        }
        if (!empty($customService)) {
            try {
                $panel = \SenXify\Orders\Pricing\CustomDuration::fx_custom_api_quote_panel($panel, $this->user, $product, 'buy', \SenXify\Api\Runtime\Input::string($this->data, 'discount_code'));
            } catch (InvalidArgumentException $e) {
                \SenXify\Api\Runtime\Response::badRequest($e->getMessage());
            }
        }
        if (\SenXify\Orders\Pricing\CustomDuration::fx_custom_quote_context($panel, $fxKinds) !== null && !\SenXify\Orders\Pricing\ExchangePricing::fxQuoteTokenValid(\SenXify\Api\Runtime\Input::string($this->data, 'fx_quote'), $panel, $fxKinds)) {
            $fxDisplayPrice = empty($customService)
                ? \SenXify\Orders\Pricing\ExchangePricing::fxFinalizeAmount(\SenXify\Orders\Pricing\ExchangePricing::fxApplyUserDiscount($product['price_product'], (int)($this->user['pricediscount'] ?? 0)), $panel, $fxKinds)
                : $panel['_custom_quote_total'];
            $changed = \SenXify\Orders\Pricing\ExchangePricing::fxPriceChangedApiObj($fxDisplayPrice, \SenXify\Orders\Pricing\ExchangePricing::fxQuoteToken($panel, $fxKinds));
            if (!empty($customService)) {
                $changed['price_per_gb'] = \SenXify\Orders\Pricing\CustomDuration::fx_custom_resolve($panel, $this->user['agent'] ?? 'f', $product['Volume_constraint'], $product['Service_time'])['price_per_gb'];
                $changed['duration_pricing'] = \SenXify\Orders\Pricing\CustomDuration::fx_duration_config($panel, $this->user['agent'] ?? 'f')['enabled'];
            }
            \SenXify\Api\Runtime\Response::fail(409, \SenXify\Orders\Pricing\ExchangePricing::fxPriceChangedApiMessage(), $changed);
        }
        $fxListPrice = (float) \SenXify\Orders\Pricing\ExchangePricing::fxFinalizeAmount($product['price_product'], $panel, $fxKinds);
        $fxBasePrice = empty($customService)
            ? ($product['fx_base_price'] ?? $product['price_product'])
            : \SenXify\Orders\Pricing\ExchangePricing::fxCustomBasePrice($panel, $this->user['agent'] ?? 'f', $product['Volume_constraint'] ?? 0, $product['Service_time'] ?? 0);


        $discount = (int)($this->user['pricediscount'] ?? 0);
        if ($discount !== 0) {
            $discount = min(100, max(0, $discount));
            $delta = ($product['price_product'] * $discount) / 100;
            $product['price_product'] = $product['price_product'] - $delta;
        }

        $discountCode = \SenXify\Api\Runtime\Input::string($this->data, 'discount_code');
        $discPriceBefore = null;
        $discPriceAfter = null;
        if ($discountCode !== '') {
            $dv = \SenXify\Orders\Discounts\DiscountRules::validateSellForCategories(\SenXify\Api\Runtime\Db::pdo(),
                $discountCode,
                'buy',
                (string)($product['code_product'] ?? ''),
                (string)($panel['code_panel'] ?? ''),
                \SenXify\Orders\Catalog\NameCascades::nmProductCategoryList($product),
                $this->user
            );
            if (empty($dv['ok'])) {
                \SenXify\Api\Runtime\Response::fail(422, (string)($dv['reason'] ?? \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_purchase_invalid_discount_code', '❌ کد تخفیف نامعتبر است.')));
            }
            $discPriceBefore = (float)$product['price_product'];
            $product['price_product'] = \SenXify\Orders\Pricing\ExchangePricing::fxFinalizeAmount(\SenXify\Orders\Discounts\DiscountRules::applyToPrice($dv['row'], $discPriceBefore), $panel, $fxKinds);
            $discPriceAfter = (float)$product['price_product'];
            $discAmount = $discPriceBefore - $discPriceAfter;
            \SenXify\Orders\Discounts\DiscountRules::logOrderDiscount(\SenXify\Api\Runtime\Db::pdo(), [
                'id_user' => $this->user['id'],
                'code' => $discountCode,
                'kind' => 'sell',
                'value_type' => $dv['value_type'],
                'value_raw' => $dv['value'],
                'price_before' => $discPriceBefore,
                'discount_amount' => $discAmount,
                'price_after' => $discPriceAfter,
                'section' => 'buy',
            ]);
        }


        $product['price_product'] = \SenXify\Orders\Pricing\ExchangePricing::fxFinalizeAmount($product['price_product'], $panel, $fxKinds);
        $fxSnapshot = \SenXify\Orders\Pricing\ExchangePricing::fxPricingSnapshot($panel, $fxKinds, $fxBasePrice, $product['price_product'], $fxListPrice - (float) $product['price_product'], ['product' => (string)($product['code_product'] ?? ''), 'source_channel' => 'miniapp']);

        if (!empty($customService)) {
            $fxSnapshot = \SenXify\Orders\Pricing\CustomDuration::fx_custom_snapshot($panel, $this->user['agent'] ?? 'f', $product['Volume_constraint'], $product['Service_time'], $product['price_product'], $fxSnapshot);
        }

        $existingOrder = \SenXify\Services\Fulfillment\Purchase::outstandingWalletInvoice(
            \SenXify\Api\Runtime\Db::pdo(), (string) $this->user['id'], (string) $panel['name_panel'], $product, $discountCode
        );
        if ($existingOrder !== null) {
            \SenXify\Api\Runtime\Response::fail(503, 'وضعیت برداشت مشخص نیست؛ با شناسه سفارش با پشتیبانی در ارتباط باشید.', ['operation_id' => $existingOrder]);
            return;
        }
        $orderId = bin2hex(random_bytes(4));
        $customUsername = \SenXify\Api\Runtime\Input::nullableString($this->data, 'custom_username');
        $methodUsername = (string)($panel['MethodUsername'] ?? '');
        if ($methodUsername === 'نام کاربری دلخواه' || $methodUsername === 'متن دلخواه کاربر + رندوم') {
            $trimmedCustom = trim((string)$customUsername);
            if ($trimmedCustom === '') {
                \SenXify\Api\Runtime\Response::fail(422, \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_purchase_custom_username_required', 'برای این پنل، انتخاب نام کاربری دلخواه ضروری است.'));
            }
            if (!preg_match('/^[A-Za-z0-9_.-]{3,40}$/', $trimmedCustom)) {
                \SenXify\Api\Runtime\Response::fail(422, \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_purchase_custom_username_invalid', 'نام کاربری معتبر نیست. فقط حروف انگلیسی، عدد، _ . - (۳ تا ۴۰ کاراکتر).'));
            }
            $customUsername = $trimmedCustom;
        }
        $usernameAc = \SenXify\Services\Delivery\ServiceDelivery::generateUsername(
            $this->user['id'],
            $methodUsername,
            $this->user['username'] ?? '',
            $orderId,
            $customUsername,
            $panel['namecustom'] ?? '',
            $this->user['namecustom'] ?? ''
        );
        $usernameAc = strtolower((string)$usernameAc);
        $requestedUsernameAc = $usernameAc;


        $existsLocal = \SenXify\Api\Runtime\Db::fetchScalar(
            'SELECT 1 FROM invoice WHERE username = :u LIMIT 1',
            [':u' => $usernameAc]
        );
        $remoteCheck = null;
        if (($panel['type'] ?? '') !== 'Manualsale') {
            $remoteCheck = $managePanel->DataUser($panel['name_panel'], $usernameAc);
        }
        $usernameWasRenamed = $existsLocal || (is_array($remoteCheck) && isset($remoteCheck['username']));
        if ($usernameWasRenamed) {
            $usernameAc = rand(1000000, 9999999) . '-' . $usernameAc;
        }


        $customNote = \SenXify\Api\Runtime\Input::nullableString($this->data, 'custom_note');
        if ($customNote !== null && strlen($customNote) <= 1) {
            $customNote = null;
        }

        $notifications = json_encode(['volume' => false, 'time' => false]);
        $serviceTime = (int)$product['Service_time'];


        $walletState = is_callable([\SenXify\Orders\Checkout\Checkout::class, 'available']) ? \SenXify\Orders\Checkout\Checkout::available(\SenXify\Api\Runtime\Db::pdo(), $this->user['id']) : ['balance' => (int) $this->user['Balance'], 'available' => (int) $this->user['Balance']];
        $shortfall = (float)$product['price_product'] - (float)$walletState['available'];
        if ($shortfall > 0.0) {
            \SenXify\Api\Runtime\Response::fail(
                402,
                \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_purchase_balance_below_price', 'موجودی کیف پول شما کافی نیست. لطفاً ابتدا از بخش کیف پول موجودی خود را افزایش دهید.'),
                [
                    'code'              => 'insufficient_balance',
                    'redirect'          => 'wallet',
                    'shortfall'         => (int) ceil($shortfall),
                    'balance'           => (float) $this->user['Balance'],
                    'available_balance' => (float) $walletState['available'],
                    'price'             => (float) $product['price_product'],
                ]
            );
            return;
        }


        $rxPanelLimitLockKey = \SenXify\Services\Panels\PanelLimits::panel_limit_lock_acquire((string)($panel['name_panel'] ?? ''));
        if ($rxPanelLimitLockKey === null) {
            \SenXify\Api\Runtime\Response::fail(503, 'در حال حاضر امکان ثبت خرید وجود ندارد. لطفاً دوباره تلاش کنید.');
            return;
        }
        if (\SenXify\Services\Panels\PanelLimits::panel_creation_limit_reached_unlocked($panel)) {
            \SenXify\Services\Panels\PanelLimits::panel_limit_lock_release($rxPanelLimitLockKey);
            \SenXify\Api\Runtime\Response::fail(409, \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_purchase_panel_limit_reached', 'ظرفیت ساخت کانفیگ در این پنل تکمیل شده است.'));
        }
        try {
            \SenXify\Api\Runtime\Db::execute(
                "INSERT INTO invoice
                    (id_user, id_invoice, username, time_sell, Service_location, name_product,
                     price_product, Volume, Service_time, Status, note, refral, notifctions, ip_limit, hwid_limit,
                     symbolic_limit_enabled, symbolic_limit_users, discount_code, discount_amount, price_before_discount)
                 VALUES (:id_user, :id_invoice, :username, :time_sell, :location, :name_product,
                         :price, :volume, :service_time, :status, :note, :refral, :notifs, :ip_limit, :hwid_limit,
                         :symbolic_limit_enabled, :symbolic_limit_users, :discount_code, :discount_amount, :price_before_discount)",
                [
                    ':id_user'      => $this->user['id'],
                    ':id_invoice'   => $orderId,
                    ':username'     => $usernameAc,
                    ':time_sell'    => time(),
                    ':location'     => $panel['name_panel'],
                    ':name_product' => $product['name_product'],
                    ':price'        => $product['price_product'],
                    ':volume'       => $product['Volume_constraint'],
                    ':service_time' => $serviceTime,
                    ':status'       => 'wallet_pending',
                    ':note'         => $customNote,
                    ':refral'       => $this->user['affiliates'],
                    ':notifs'       => $notifications,
                    ':ip_limit'     => (string)(int)($product['ip_limit'] ?? 0),
                    ':hwid_limit'   => (string)(int)($product['hwid_limit'] ?? 0),
                    ':symbolic_limit_enabled' => (string)($product['symbolic_limit_enabled'] ?? '0'),
                    ':symbolic_limit_users'   => (string)(int)($product['symbolic_limit_users'] ?? 0),
                    ':discount_code' => $discountCode !== '' ? $discountCode : null,
                    ':discount_amount' => $discPriceBefore !== null ? (string)$discAmount : '0',
                    ':price_before_discount' => $discPriceBefore !== null ? (string)$discPriceBefore : null,
                ]
            );
        } catch (Throwable $e) {
            \SenXify\Services\Panels\PanelLimits::panel_limit_lock_release($rxPanelLimitLockKey);
            if ($e instanceof PDOException && (string)$e->getCode() === '23000') {
                \SenXify\Api\Runtime\Response::fail(409, 'این نام کاربری قبلاً ثبت شده است، لطفاً دوباره تلاش کنید.');
            }
            \SenXify\Api\Runtime\Logger::exception($e, 'Invoice insert failed', ['user_id' => $this->user['id']]);
            \SenXify\Api\Runtime\Response::serverError('خطا در ذخیره فاکتور');
        }
        $expireTs = $serviceTime > 0 ? strtotime('+' . $serviceTime . ' days') : 0;


        $priceToCharge = (float) $product['price_product'];
        $balanceBeforePurchase = (float) $this->user['Balance'];
        $balanceChargedAtomically = false;
        try {
            global $admin_ids;
            \SenXify\Orders\Pricing\ExchangePricing::fxStoreInvoiceSnapshot($orderId, $fxSnapshot);
            $charge = \SenXify\Services\Fulfillment\Purchase::fundWalletInvoice(
                \SenXify\Api\Runtime\Db::pdo(), $this->user, (string) $orderId, (string) $panel['name_panel'],
                (string) $usernameAc, $priceToCharge, $discountCode, 'خرید سرویس', $confirmation,
                \SenXify\Services\Fulfillment\WalletPurchaseEffects::plan(
                    $this->setting, (array) \SenXify\Core\Database\Db::select('affiliates', '*', null, null, 'select'), $this->user,
                    $admin_ids ?? [], $priceToCharge, (int) \SenXify\Api\Runtime\Db::fetchScalar(
                        "SELECT COUNT(*) FROM invoice WHERE name_product != 'سرویس تست' AND id_user = ?", [$this->user['id']]
                    ), false, $buyReport, false
                )
            );
        } finally {
            \SenXify\Services\Panels\PanelLimits::panel_limit_lock_release($rxPanelLimitLockKey);
        }
        if (empty($charge['ok'])) {
            if (!empty($charge['existing_invoice'])) {
                try {
                    \SenXify\Services\Fulfillment\Purchase::recoverWalletInvoice(
                        \SenXify\Api\Runtime\Db::pdo(), (string) $this->user['id'], $charge['existing_invoice'], $managePanel, $panel
                    );
                } catch (Throwable $error) {
                    \SenXify\Api\Runtime\Logger::warn('Wallet purchase read-back needs review', ['order_id' => $charge['existing_invoice']]);
                }
            }
            \SenXify\Api\Runtime\Logger::warn('Atomic balance charge failed at purchase', [
                'user_id'  => $this->user['id'],
                'order_id' => $orderId,
                'price'    => $priceToCharge,
                'reason'   => $charge['reason'] ?? 'unknown',
            ]);
            if (in_array($charge['reason'] ?? '', ['outcome_unknown', 'invoice_already_claimed', 'invoice_mismatch'], true)) {
                \SenXify\Api\Runtime\Response::fail(503, 'وضعیت برداشت مشخص نیست؛ با شناسه سفارش با پشتیبانی در ارتباط باشید.', ['operation_id' => $charge['existing_invoice'] ?? (string) $orderId]);
            }
            try { \SenXify\Api\Runtime\Db::execute('DELETE FROM invoice WHERE id_invoice = :o AND id_user = :u', [':o' => $orderId, ':u' => $this->user['id']]); } catch (Throwable $_) {}
            if (str_starts_with((string)($charge['reason'] ?? ''), 'discount_')) {
                \SenXify\Api\Runtime\Response::fail(409, 'کد تخفیف دیگر قابل استفاده نیست. لطفاً خرید را دوباره انجام دهید.');
            }
            if (($charge['reason'] ?? '') !== 'insufficient_balance') {
                \SenXify\Api\Runtime\Response::fail(500, 'ثبت خرید انجام نشد. لطفاً دوباره تلاش کنید.');
            }
            \SenXify\Api\Runtime\Response::fail(402, \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_purchase_concurrent_balance_conflict', 'موجودی کافی نیست (تلاش هم‌زمان شناسایی شد). یک بار دیگر تلاش کنید.'));
        }
        $balanceChargedAtomically = $priceToCharge > 0;

        $this->user['Balance'] = $charge['new_balance'];



        if (method_exists(\SenXify\Services\Fulfillment\StockPresentation::class, 'nmPanelNationalEnabled') && \SenXify\Services\Fulfillment\Inventory::nmPanelNationalEnabled($panel)) {
            try {
                $stock = \SenXify\Services\Fulfillment\Purchase::settleWalletStock(
                    \SenXify\Api\Runtime\Db::pdo(), (string) $this->user['id'], (string) $orderId, $panel, $product, 'miniapp_national_buy'
                );
            } catch (Throwable $error) {
                \SenXify\Api\Runtime\Logger::exception($error, 'Wallet purchase inventory needs review', ['order_id' => $orderId]);
                \SenXify\Api\Runtime\Response::serverError(\SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_purchase_create_user_failed_customer', 'خطایی در ساخت اشتراک رخ داده است با پشتیبانی در ارتباط باشید'));
                return;
            }
            if ($stock === null) {
                $refund = \SenXify\Services\Fulfillment\Purchase::refundWalletInvoice(
                    \SenXify\Api\Runtime\Db::pdo(), (string) $this->user['id'], (string) $orderId,
                    $balanceChargedAtomically ? $priceToCharge : 0, $discountCode, 'بازگشت وجه به دلیل خطای انبار'
                );
                if ($refund === 'failed') {
                    \SenXify\Api\Runtime\Logger::critical('Purchase stock refund needs review', ['order_id' => $orderId]);
                    \SenXify\Api\Runtime\Response::fail(503, 'بازگشت وجه تکمیل نشد؛ لطفاً با شناسه پیگیری با پشتیبانی در ارتباط باشید.', ['operation_id' => (string) $orderId]);
                    return;
                }
                \SenXify\Api\Runtime\Response::fail(409, \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_purchase_stock_depleted', '❌ موجودی انبار برای این محصول تمام شده است؛ مبلغی کسر نشد.'));
            }

            $stockContent = (string)($stock['content'] ?? '');
            $stockContentTrimmed = trim($stockContent);
            $stockSubLink = trim((string)($stock['sub_link'] ?? ''));
            if ($stockSubLink === '' && preg_match('/^https?:\/\//i', $stockContentTrimmed)) $stockSubLink = $stockContentTrimmed;

            if (!empty($stock['id']) && method_exists(\SenXify\Services\Fulfillment\StockPresentation::class, 'nmStockMarkDelivered')) {
                \SenXify\Services\Fulfillment\Inventory::nmStockMarkDelivered(\SenXify\Api\Runtime\Db::pdo(), $stock['id'], $this->user['id'], $orderId, ['mode' => 'miniapp_national_buy']);
            }

            $invoiceCount = (int) \SenXify\Api\Runtime\Db::fetchScalar(
                "SELECT COUNT(*) FROM invoice WHERE name_product != 'سرویس تست' AND id_user = :id",
                [':id' => $this->user['id']]
            );
            $this->payAffiliate($porsantReport, $orderId);
            if ((int)($this->setting['scorestatus'] ?? 0) === 1) {
                sendmessage($this->user['id'], \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_purchase_score_earned_1', '📌شما 1 امتیاز جدید کسب کردید.'), null, 'html');
                \SenXify\Core\Database\Db::update('user', 'score', (int)$this->user['score'] + 1, 'id', $this->user['id']);
            }
            $this->reportPurchase($buyReport, $product, $panel, $usernameAc, $orderId, $invoiceCount, $balanceBeforePurchase);

            $stockConfigs = ($stockContentTrimmed !== '' && $stockContentTrimmed !== $stockSubLink) ? [$stockContent] : [];
            $stockOutput = [];
            if ($stockSubLink !== '') {
                $stockOutput[] = ['type' => 'link', 'value' => $stockSubLink];
            }
            if ($stockContentTrimmed !== '' && $stockContentTrimmed !== $stockSubLink) {
                $stockFormat = strtolower((string)($stock['format'] ?? ''));
                if ($stockFormat === '' && is_callable([\SenXify\Services\Fulfillment\Inventory::class, 'nmStockDetectFormat'])) {
                    $stockFormat = strtolower((string)\SenXify\Services\Fulfillment\Inventory::nmStockDetectFormat($stockContent));
                }
                if ($stockFormat === 'wireguard') {
                    $stockOutput[] = ['type' => 'file', 'value' => $stockContent, 'filename' => 'wg-' . $orderId . '.conf'];
                } else {
                    $stockOutput[] = ['type' => 'config', 'value' => $stockContent];
                }
            }
            $payload = [
                'success'  => true,
                'status'   => true,
                'message'  => 'ok',
                'order_id' => $orderId,
                'service'  => [
                    'id'                => $orderId,
                    'username'          => $usernameAc,
                    'username_requested' => $requestedUsernameAc,
                    'username_was_changed' => $usernameWasRenamed,
                    'status'            => 'active',
                    'active'            => true,
                    'expire'            => $expireTs,
                    'product_name'      => (string)($product['name_product'] ?? ''),
                    'panel_name'        => (string)($panel['name_panel'] ?? ''),
                    'panel_type'        => 'stock',
                    'service_time_days' => (int)$serviceTime,
                    'days_left'         => (int)$serviceTime,
                    'unlimited_time'    => (int)$serviceTime === 0,
                    'expiration_time'   => $expireTs > 0 ? jdate('Y/m/d', $expireTs) : 'نامحدود',
                    'subscription_url'  => $stockSubLink,
                    'configs'           => $stockConfigs,
                    'service_output'    => $stockOutput,
                    'is_stock'          => true,
                ],
            ];
            \SenXify\Services\Fulfillment\WalletPurchaseEffects::send(
                \SenXify\Api\Runtime\Db::pdo(), (string) $this->user['id'], $orderId, 'delivery', static fn () => true
            );
            if (method_exists(\SenXify\Api\Runtime\MiniApp::class, '__miniapp_emit')) {
                \SenXify\Api\Runtime\MiniApp::__miniapp_emit(200, $payload);
            } else {
                while (ob_get_level() > 0) { @ob_end_clean(); }
                if (!headers_sent()) {
                    http_response_code(200);
                    header('Content-Type: application/json; charset=utf-8');
                }
                echo json_encode($payload, JSON_UNESCAPED_UNICODE);
                $GLOBALS['__miniapp_response_sent'] = true;
            }
            exit;
        }


        $createPayload = [
            'expire'     => $expireTs,
            'data_limit' => (int)$product['Volume_constraint'] * pow(1024, 3),
            'from_id'    => $this->user['id'],
            'username'   => $this->user['username'] ?? '',
            'type'       => 'buy',
        ];

        $provisioning = \SenXify\Services\Fulfillment\Purchase::provisionFunded(
            \SenXify\Api\Runtime\Db::pdo(), (string) $this->user['id'], (string) $orderId,
            $managePanel, $panel, $product, $usernameAc, $createPayload
        );
        $remote = $provisioning['remote'];
        if ($provisioning['uncertain']) {
            if (empty($provisioning['claim_unavailable'])) {
                \SenXify\Services\Fulfillment\Purchase::finishWalletInvoice(
                    \SenXify\Api\Runtime\Db::pdo(), (string) $this->user['id'], (string) $orderId, 'manual_review'
                );
            }
            $this->reportToChannel(\SenXify\Telegram\Support\Texts::senxify_render_text(\SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_purchase_create_user_uncertain_report_tpl', "⚠️ وضعیت ساخت سرویس در پنل نامشخص است\n<blockquote>آیدی کاربر : {user_id}</blockquote>\n<blockquote>نام کاربری : {username}</blockquote>\n<blockquote>پنل : {panel_name}</blockquote>"), [
                'user_id' => $this->user['id'],
                'username' => $usernameAc,
                'panel_name' => $panel['name_panel'],
            ]), $errorReport);
            \SenXify\Api\Runtime\Logger::critical('createUser outcome uncertain after wallet charge; no refund issued', [
                'user_id' => $this->user['id'],
                'order_id' => $orderId,
                'panel' => $panel['name_panel'],
                'username' => $usernameAc,
            ]);
            \SenXify\Api\Runtime\Response::fail(503, 'وضعیت ساخت سرویس مشخص نیست. مبلغ از کیف پول کسر شده و مورد در حال بررسی است؛ لطفاً با پشتیبانی در ارتباط باشید.');
        }

        if (empty($remote['username'])) {
            $reason = is_array($remote) ? \SenXify\Services\Panels\PanelMessages::rx_panel_error_text($remote['msg'] ?? null, $remote['detail'] ?? null) : htmlspecialchars((string)$remote, ENT_QUOTES, 'UTF-8');
            \SenXify\Api\Runtime\Logger::error('createUser failed', [
                'user_id' => $this->user['id'],
                'panel' => $panel['name_panel'],
                'product' => $product['code_product'] ?? null,
                'reason' => $reason,
            ]);


            $refund = \SenXify\Services\Fulfillment\Purchase::refundWalletInvoice(
                \SenXify\Api\Runtime\Db::pdo(), (string) $this->user['id'], (string) $orderId,
                $balanceChargedAtomically ? $priceToCharge : 0, $discountCode, 'بازگشت وجه به دلیل خطای ساخت سرویس'
            );
            if ($refund === 'failed') {
                \SenXify\Api\Runtime\Logger::critical('Purchase provider refund needs review', ['order_id' => $orderId]);
                \SenXify\Api\Runtime\Response::fail(503, 'بازگشت وجه تکمیل نشد؛ لطفاً با شناسه پیگیری با پشتیبانی در ارتباط باشید.', ['operation_id' => (string) $orderId]);
                return;
            }

            $errorText = \SenXify\Telegram\Support\Texts::senxify_render_text(\SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_purchase_create_user_failed_report_tpl', "⭕️ خطای ساخت اشتراک \n<blockquote>✍️ دلیل خطا : </blockquote>\n<blockquote>{reason}</blockquote>\n<blockquote>آیدی کابر : {user_id}</blockquote>\n<blockquote>نام کاربری کاربر : @{username}</blockquote>\n<blockquote>نام پنل : {panel_name}</blockquote>"), [
                'reason' => $reason,
                'user_id' => $this->user['id'],
                'username' => $this->user['username'],
                'panel_name' => $panel['name_panel'],
            ]);
            $this->reportToChannel($errorText, $errorReport);

            \SenXify\Api\Runtime\Response::serverError(\SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_purchase_create_user_failed_customer', 'خطایی در ساخت اشتراک رخ داده است با پشتیبانی در ارتباط باشید'));
        }

        if (!empty($remote['renamed_from'])) {
            $usernameAc = \SenXify\Services\Panels\PanelMessages::rx_adopt_created_username($remote, $usernameAc, $orderId);
            $usernameWasRenamed = true;
            \SenXify\Services\Panels\PanelMessages::rx_notify_username_renamed($this->user['id'], $remote, $panel);
        }
        try {
            if (!\SenXify\Services\Fulfillment\Purchase::finishWalletInvoice(\SenXify\Api\Runtime\Db::pdo(), (string) $this->user['id'], (string) $orderId, 'active')) {
                    \SenXify\Api\Runtime\Response::serverError(\SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_purchase_create_user_failed_customer', 'خطایی در ساخت اشتراک رخ داده است با پشتیبانی در ارتباط باشید'));
                    return;
                }
        } catch (Throwable $e) {
            \SenXify\Api\Runtime\Logger::warn('invoice activation failed after service creation', ['order_id' => $orderId, 'err' => $e->getMessage()]);
            \SenXify\Api\Runtime\Response::serverError(\SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_purchase_create_user_failed_customer', 'خطایی در ساخت اشتراک رخ داده است با پشتیبانی در ارتباط باشید'));
            return;
        }
        $fileQueued = null;
        if (($panel['type'] ?? '') !== 'Manualsale') {
            $purchasePdo = \SenXify\Api\Runtime\Db::pdo();
            \SenXify\Services\Fulfillment\Purchase::persistProvisionedUserInfo($purchasePdo, (string) $orderId, is_array($remote) ? $remote : []);
            $fileQueued = \SenXify\Services\Delivery\AutoFileQueue::enqueue($purchasePdo, $panel, (string) $orderId, (string) $this->user['id']);
        }

        $configList = is_array($remote['configs'] ?? null) ? $remote['configs'] : [];
        $configsText = '';
        if (($panel['config'] ?? '') === 'onconfig') {
            foreach ($configList as $link) {
                $configsText .= "\n" . $link;
            }
        }
        $showLink = false;
        $subLink = '';
        if (($panel['type'] ?? '') === 'Manualsale') {
            $mExt = strtolower(ltrim(trim((string)($remote['file_ext'] ?? '')), '.'));
            $isManualFile = ($mExt !== '' && $mExt !== 'sub' && $mExt !== 'text');
            $manualSubLink = trim((string)($remote['sub_link'] ?? ''));
            $manualContent = (string)($remote['subscription_url'] ?? '');
            if ($isManualFile) {
                $subLink = $manualSubLink;
            } elseif ($mExt === 'text') {
                $subLink = $manualSubLink;
                if (trim($manualContent) !== '') {
                    $configList[] = $manualContent;
                }
            } else {
                $subLink = $manualContent;
            }
        } else {
            $panel = \SenXify\Services\Delivery\ServiceDelivery::rxPurchaseDeliveryPanel($panel, $remote['subscription_url'] ?? '');
            $showLink = ($panel['sublink'] ?? '') === 'onsublink';
            $subLink = $showLink ? (string)($remote['subscription_url'] ?? '') : '';
        }

        $template = $this->resolveTemplate($panel['type'] ?? '');
        $template = str_replace('{username}', "<code>" . \SenXify\Services\Panels\Drivers\Guard::guardDisplayUsername($remote['username'], $panel) . "</code>", $template);
        $template = str_replace('{name_service}', $product['name_product'] ?? '', $template);
        $template = str_replace('{location}', $panel['name_panel'] ?? '', $template);

        $displayDays   = $serviceTime === 0 ? ($textbotlang['users']['stateus']['Unlimited'] ?? '∞') : $serviceTime;
        $displayVolume = (int)$product['Volume_constraint'] === 0 ? ($textbotlang['users']['stateus']['Unlimited'] ?? '∞') : $product['Volume_constraint'];
        $template = str_replace('{day}', (string)$displayDays, $template);
        $template = str_replace('{volume}', (string)$displayVolume, $template);

        if (!empty($customService)) {
            $template .= \SenXify\Orders\Pricing\CustomDuration::fx_custom_price_text($panel, $this->user['agent'] ?? 'f', $product['Volume_constraint'], $product['Service_time'], $product['price_product']);
        }

        $usesButtonDelivery = ($panel['type'] ?? '') !== 'Manualsale'
            && !(method_exists(\SenXify\Services\Fulfillment\StockPresentation::class, 'nmPanelNationalEnabled') && \SenXify\Services\Fulfillment\Inventory::nmPanelNationalEnabled($panel));
        $template = $usesButtonDelivery
            ? \SenXify\Core\Database\Db::applyConnectionPlaceholders($template, '', '')
            : \SenXify\Core\Database\Db::applyConnectionPlaceholders($template, $subLink, $configsText);


        $rootDir = defined('REFACTORED_LEGACY_ROOT') ? REFACTORED_LEGACY_ROOT : dirname(__DIR__, 3);
        $backgroundCandidates = [
            $rootDir . DIRECTORY_SEPARATOR . 'images.jpeg',
            $rootDir . DIRECTORY_SEPARATOR . 'images.jpg',
        ];
        $backgroundImage = 'images.jpg';
        foreach ($backgroundCandidates as $candidate) {
            if (is_file($candidate)) { $backgroundImage = $candidate; break; }
        }


        \SenXify\Services\Fulfillment\WalletPurchaseEffects::send(\SenXify\Api\Runtime\Db::pdo(), (string) $this->user['id'], $orderId, 'delivery',
            function () use ($panel, $remote, $usernameAc, $orderId, $product, $serviceTime, $template, $configList, $subLink, $backgroundImage) {
                $deliveryResult = null;
                $cardSent = $this->sendInfoCardNotification(
                    $panel,
                    $remote,
                    $usernameAc,
                    $orderId,
                    $product,
                    $serviceTime,
                    $template,
                    $configList,
                    $subLink,
                    $cardDelivery
                );


                if (!$cardSent && ($cardDelivery === null || (
                    $cardDelivery['media_state'] === 'failed'
                    && in_array($cardDelivery['text_state'], ['failed', 'skipped', 'not_attempted'], true)
                    && $cardDelivery['text_chunks_confirmed'] === 0
                ))) {
                    $serviceKeyboard = json_encode([
                        'inline_keyboard' => [
                            [
                                ['text' => \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_purchase_view_tutorial_btn', '📚 مشاهده آموزش استفاده '), 'callback_data' => 'helpbtn'],
                            ],
                        ],
                    ], JSON_UNESCAPED_UNICODE);

                    global $setting;
                    if (empty($setting) && !empty($this->setting)) {
                        $setting = $this->setting;
                    }

                    \SenXify\Services\Delivery\ServiceDelivery::sendMessageService(
                        $panel,
                        $configList,
                        $subLink,
                        trim((string) ($remote['username'] ?? '')) !== '' ? $remote['username'] : $usernameAc,
                        $serviceKeyboard,
                        $template,
                        $orderId,
                        $this->user['id'],
                        $backgroundImage,
                        false,
                        $deliveryResult
                    );
                }
                return !empty($deliveryResult['ok']) || $cardSent;
            }
        );

        $methodUsername = $panel['MethodUsername'] ?? '';
        $sequentialMethods = [
            'متن دلخواه + عدد ترتیبی',
            'نام کاربری + عدد به ترتیب',
            'آیدی عددی+عدد ترتیبی',
            'متن دلخواه نماینده + عدد ترتیبی',
        ];
        if (in_array($methodUsername, $sequentialMethods, true)) {
            \SenXify\Core\Database\Db::update('user', 'number_username', (int)$this->user['number_username'] + 1, 'id', $this->user['id']);
            if ($methodUsername === 'متن دلخواه + عدد ترتیبی' || $methodUsername === 'متن دلخواه نماینده + عدد ترتیبی') {
                \SenXify\Core\Database\Db::update('setting', 'numbercount', (int)$this->setting['numbercount'] + 1);
            }
        }


        $invoiceCount = (int) \SenXify\Api\Runtime\Db::fetchScalar(
            "SELECT COUNT(*) FROM invoice
              WHERE name_product != 'سرویس تست'
                AND id_user = :id",
            [':id' => $this->user['id']]
        );
        $this->payAffiliate($porsantReport, $orderId);


        if ((int)($this->setting['scorestatus'] ?? 0) === 1) {
            sendmessage($this->user['id'], \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_purchase_score_earned_1', '📌شما 1 امتیاز جدید کسب کردید.'), null, 'html');
            \SenXify\Core\Database\Db::update('user', 'score', (int)$this->user['score'] + 1, 'id', $this->user['id']);
        }


        $this->reportPurchase($buyReport, $product, $panel, $usernameAc, $orderId, $invoiceCount, $balanceBeforePurchase);

        \SenXify\Api\Runtime\Logger::debug('Purchase completed', [
            'user_id'  => $this->user['id'],
            'order_id' => $orderId,
            'panel'    => $panel['name_panel'],
            'product'  => $product['code_product'] ?? null,
            'amount'   => $product['price_product'],
        ]);

        $totalBytes = (int)$product['Volume_constraint'] * (int) pow(1024, 3);
        $serviceTimeInt = (int)$serviceTime;
        $configsArr = array_values(array_filter(array_map(static function ($c) {
            return is_string($c) ? $c : '';
        }, $configList), static function ($c) { return trim($c) !== ''; }));

        if (($panel['type'] ?? '') === 'Manualsale') {
            $manualItemsOut = is_array($remote['manual_items'] ?? null) ? $remote['manual_items'] : [];
            $serviceOutput = \SenXify\Services\Delivery\ServiceOutput::senxify_build_service_output([
                'panel_type' => 'Manualsale',
                'content'    => (string)($remote['subscription_url'] ?? ''),
                'sub_link'   => (string)($remote['manual_sub_link'] ?? $remote['sub_link'] ?? ''),
                'file_ext'   => (string)($remote['file_ext'] ?? ''),
                'username'   => (string)($remote['username'] ?? $usernameAc),
                'items'      => $manualItemsOut,
            ]);
        } else {
            $serviceOutput = \SenXify\Services\Delivery\ServiceOutput::senxify_build_service_output([
                'panel_type' => (string)($panel['type'] ?? ''),
                'sub_link'   => (string)$subLink,
                'configs'    => $configsArr,
            ]);
        }

        $serviceOutput = \SenXify\Services\Delivery\ServiceOutput::senxify_apply_file_names($serviceOutput, $panel, $configsArr);

        $payload = [
            'success'  => true,
            'status'   => true,
            'message'  => 'ok',
            'order_id' => $orderId,
            'service'  => [
                'id'                => $orderId,
                'username'          => (string)($remote['username'] ?? $usernameAc),
                'display_username'  => \SenXify\Services\Panels\Drivers\Guard::guardDisplayUsername((string)($remote['username'] ?? $usernameAc), $panel),
                'username_requested' => $requestedUsernameAc,
                'username_was_changed' => $usernameWasRenamed,
                'status'            => 'active',
                'active'            => true,
                'expire'            => $expireTs,
                'product_name'      => (string)($product['name_product'] ?? ''),
                'panel_name'        => (string)($panel['name_panel'] ?? ''),
                'panel_type'        => (string)($panel['type'] ?? ''),
                'service_time_days' => $serviceTimeInt,
                'days_left'         => $serviceTimeInt,
                'volume_gb'         => (int)$product['Volume_constraint'],
                'used_bytes'        => 0,
                'total_bytes'       => $totalBytes,
                'unlimited_volume'  => $totalBytes === 0,
                'unlimited_time'    => $serviceTimeInt === 0,
                'total_traffic_gb'  => $totalBytes > 0 ? round($totalBytes / (1024 ** 3), 2) : 0,
                'used_traffic_gb'   => 0,
                'expiration_time'   => $expireTs > 0 ? jdate('Y/m/d', $expireTs) : 'نامحدود',
                'subscription_url'  => (string)$subLink,
                'configs'           => $configsArr,
                'service_output'    => $serviceOutput,
            ],
        ];
        if ($fileQueued !== null) {
            $payload['service']['file_delivery_status'] = $fileQueued ? 'pending' : 'unavailable';
        }
        if (method_exists(\SenXify\Api\Runtime\MiniApp::class, '__miniapp_emit')) {
            \SenXify\Api\Runtime\MiniApp::__miniapp_emit(200, $payload);
        } else {
            while (ob_get_level() > 0) { @ob_end_clean(); }
            if (!headers_sent()) {
                http_response_code(200);
                header('Content-Type: application/json; charset=utf-8');
            }
            echo json_encode($payload, JSON_UNESCAPED_UNICODE);
            $GLOBALS['__miniapp_response_sent'] = true;
        }
        exit;
    }

    private function sendInfoCardNotification(
        array $panel,
        $remote,
        string $usernameAc,
        string $orderId,
        array $product,
        int $serviceTime,
        string $caption,
        array $configList = [],
        string $subLink = '',
        ?array &$delivery = null
    ): bool {
        $delivery = null;

        if (($panel['type'] ?? '') === 'Manualsale') {
            return false;
        }
        if (method_exists(\SenXify\Services\Fulfillment\StockPresentation::class, 'nmPanelNationalEnabled') && \SenXify\Services\Fulfillment\Inventory::nmPanelNationalEnabled($panel)) {
            return false;
        }

        $rootDir = defined('REFACTORED_LEGACY_ROOT') ? REFACTORED_LEGACY_ROOT : dirname(__DIR__, 3);
        if (!method_exists(\SenXify\Telegram\Support\InfoCardRenderer::class, 'createServiceInfoCard') || !function_exists('telegram')) {
            return false;
        }
        if (!method_exists(\SenXify\Telegram\Support\InfoCardRenderer::class, 'getInfoCardStatus') || !\SenXify\Telegram\Support\InfoCardRenderer::getInfoCardStatus()) {
            return false;
        }


        global $usernamebot;
        $botUsername = '';
        if (isset($usernamebot) && is_string($usernamebot)) {
            $botUsername = ltrim(trim($usernamebot), '@');
        }
        if ($botUsername === '' && function_exists('telegram')) {
            try {
                $me = @telegram('getMe', []);
                if (is_array($me) && isset($me['result']['username'])) {
                    $botUsername = (string)$me['result']['username'];
                }
            } catch (Throwable $_) {  }
        }


        $totalBytes = (int)$product['Volume_constraint'] * (int) pow(1024, 3);
        $params = [
            'config_name'    => $usernameAc,
            'bot_username'   => $botUsername,
            'user_id'        => (string)$this->user['id'],
            'active'         => true,
            'used_bytes'     => 0,
            'total_bytes'    => $totalBytes,
            'days_left'      => $serviceTime,
            'unlimited_time' => $serviceTime === 0,
        ];

        $color = method_exists(\SenXify\Telegram\Support\InfoCardRenderer::class, 'getInfoCardColor') ? \SenXify\Telegram\Support\InfoCardRenderer::getInfoCardColor() : 'yellow';
        $outPath = $rootDir . DIRECTORY_SEPARATOR . 'infocard_' . $this->user['id'] . '_' . bin2hex(random_bytes(3)) . '.png';

        try {
            $written = \SenXify\Telegram\Support\InfoCardRenderer::createServiceInfoCard($params, $color, $outPath);
        } catch (Throwable $e) {
            \SenXify\Api\Runtime\Logger::warn('createServiceInfoCard threw', ['err' => $e->getMessage()]);
            return false;
        }
        if ($written === false || !is_file($outPath)) {
            return false;
        }


        $__kbPurchaseRows = [];
        if (!method_exists(\SenXify\Telegram\Support\InfoCardRenderer::class, 'isQrDisabled') || !\SenXify\Telegram\Support\InfoCardRenderer::isQrDisabled()) {
            $__kbPurchaseRows[] = [['text' => \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_purchase_qr_code_btn', '📷 دریافت QR Code'), 'callback_data' => 'infocard_qr_' . $orderId]];
        }
        if (method_exists(\SenXify\Services\Delivery\ServiceDelivery::class, 'rxDeliveryAvailability')) {
            $availability = \SenXify\Services\Delivery\ServiceDelivery::rxDeliveryAvailability($panel, $configList, $subLink);
            if (!empty($availability['config'])) {
                $__kbPurchaseRows[] = [['text' => \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_purchase_get_config_btn', '🔐 دریافت کانفیگ'), 'callback_data' => 'config_' . $orderId]];
            }
            if (!empty($availability['sub']) && (!method_exists(\SenXify\Services\Delivery\ServiceDelivery::class, 'rxSubscriptionLinkButtonEnabled') || \SenXify\Services\Delivery\ServiceDelivery::rxSubscriptionLinkButtonEnabled($panel))) {
                $__kbPurchaseRows[] = [['text' => \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_purchase_get_sublink_btn', '🔗 دریافت لینک اشتراک'), 'callback_data' => 'subscriptionurl_' . $orderId]];
            }
            if (!empty($availability['sub']) && method_exists(\SenXify\Services\Delivery\ServiceDelivery::class, 'rxAppendSubscriptionLinkLine')) {
                $caption = \SenXify\Services\Delivery\ServiceDelivery::rxAppendSubscriptionLinkLine($caption, $subLink, $panel);
            }
        }
        $__kbPurchaseRows[] = [['text' => '📚 مشاهده آموزش استفاده ', 'callback_data' => 'helpbtn']];

        $keyboard = json_encode(['inline_keyboard' => $__kbPurchaseRows], JSON_UNESCAPED_UNICODE);

        try {
            rxSendMediaWithCaption('sendphoto', [
                'chat_id'      => $this->user['id'],
                'photo'        => new CURLFile($outPath),
                'caption'      => $caption,
                'parse_mode'   => 'HTML',
                'reply_markup' => $keyboard,
            ], null, $delivery);
            return $delivery['delivery_status'] === 'completed';
        } catch (Throwable $e) {
            $delivery = ['media_state' => 'unknown', 'text_state' => 'unknown'];
            \SenXify\Api\Runtime\Logger::warn('sendphoto (info card) failed', ['exception' => get_class($e)]);
            return false;
        } finally {
            @unlink($outPath);
        }
    }

    private function buildCustomProduct(array $panel, array $customService): array
    {
        global $textbotlang;
        $agent = $this->user['agent'] ?? 'f';

        $main  = $this->decodeJsonField($panel['mainvolume'] ?? null);
        $max   = $this->decodeJsonField($panel['maxvolume'] ?? null);
        $minT  = $this->decodeJsonField($panel['maintime'] ?? null);
        $maxT  = $this->decodeJsonField($panel['maxtime'] ?? null);

        $minVolume = (int)($main[$agent] ?? 0);
        $maxVolume = (int)($max[$agent] ?? 0);
        $minTime   = (int)($minT[$agent] ?? 0);
        $maxTime   = (int)($maxT[$agent] ?? 0);

        $volume = (int)($customService['traffic_gb'] ?? 0);
        $time   = (int)($customService['time_days'] ?? 0);

        if ($volume > $maxVolume || $volume < $minVolume) {
            \SenXify\Api\Runtime\Response::badRequest(\SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_purchase_invalid_volume_restart', 'حجم نامعتبر است خرید را از اول انجام دهید'));
        }
        if ($time > $maxTime || $time < $minTime) {
            \SenXify\Api\Runtime\Response::badRequest(\SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_purchase_invalid_time_restart', 'زمان نامعتبر است خرید را از اول انجام دهید'));
        }

        if ((int)($this->decodeJsonField($panel['customvolume'] ?? null)[$agent] ?? 0) !== 1 || ($panel['type'] ?? '') === 'Manualsale') {
            \SenXify\Api\Runtime\Response::badRequest('سرویس دلخواه فعال نیست.');
        }
        try {
            $durationPricing = \SenXify\Orders\Pricing\CustomDuration::fx_duration_config($panel, $agent)['enabled'];
            $price = \SenXify\Orders\Pricing\CustomDuration::fx_custom_price($panel, $agent, $durationPricing ? ($customService['traffic_gb'] ?? 0) : $volume, $durationPricing ? ($customService['time_days'] ?? 0) : $time);
        } catch (InvalidArgumentException $e) {
            \SenXify\Api\Runtime\Response::badRequest($e->getMessage());
        }

        return [
            'code_product'      => 'customvolume',
            'name_product'      => $textbotlang['users']['customsellvolume']['title'] ?? 'سرویس سفارشی',
            'Volume_constraint' => $volume,
            'Service_time'      => $time,
            'Location'          => $panel['name_panel'],
            'agent'             => $agent,
            'price_product'     => $price,
        ];
    }

    private function resolveTemplate(string $panelType): string
    {
        $rows = \SenXify\Core\Database\Db::select('textbot', '*', null, null, 'fetchAll') ?: [];
        $bag = [
            'textafterpay' => '',
            'textmanual' => '',
            'text_wgdashboard' => '',
        ];
        foreach ($rows as $row) {
            if (isset($bag[$row['id_text']])) {
                $bag[$row['id_text']] = $row['text'];
            }
        }

        if ($panelType === 'Manualsale')           return $bag['textmanual'] ?: $bag['textafterpay'];
        if ($panelType === 'WGDashboard')          return $bag['text_wgdashboard'] ?: $bag['textafterpay'];
        return $bag['textafterpay'];
    }

    private function payAffiliate(string $topicId, string $invoice): void
    {
        $referrer = (string) ($this->user['affiliates'] ?? '');
        $commission = \SenXify\Services\Fulfillment\WalletPurchaseEffects::commission(
            \SenXify\Api\Runtime\Db::pdo(), (string) $this->user['id'], $invoice,
            \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_purchase_affiliate_commission_ledger_note', 'پورسانت خرید زیرمجموعه')
        );
        if ($commission === null) return;

        if ($commission['awarded_points']) {
            sendmessage($referrer, \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_purchase_score_earned_2', '📌شما 2 امتیاز جدید کسب کردید.'), null, 'html');
        }
        $formatted = number_format($commission['amount']);
        $when = date('Y/m/d H:i:s');

        $textUser = \SenXify\Telegram\Support\Texts::senxify_render_text(\SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_purchase_affiliate_commission_user_tpl', "🎁  پرداخت پورسانت\n\nمبلغ {amount} تومان به حساب شما از طرف زیر مجموعه تان به کیف پول شما واریز گردید"), ['amount' => $formatted]);
        $textReport = \SenXify\Telegram\Support\Texts::senxify_render_text(\SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_purchase_affiliate_commission_report_tpl', "\n<blockquote>مبلغ {amount} به کاربر {affiliate_id} برای پورسانت از کاربر {user_id} واریز گردید</blockquote>\n<blockquote>تایم : {when}</blockquote>"), [
            'amount' => $formatted,
            'affiliate_id' => $this->user['affiliates'],
            'user_id' => $this->user['id'],
            'when' => $when,
        ]);

        $this->reportToChannel($textReport, $topicId);
        sendmessage($this->user['affiliates'], $textUser, null, 'HTML');
    }

    private function reportPurchase(string $topicId, array $product, array $panel, string $usernameAc, string $orderId, int $invoiceCount, float $balanceBeforePurchase): void
    {
        $balanceAfter = (float) \SenXify\Api\Runtime\Db::fetchScalar(
            'SELECT Balance FROM user WHERE id = :id',
            [':id' => $this->user['id']]
        );
        $balanceBefore = number_format($balanceBeforePurchase);
        $balanceAfter  = number_format($balanceAfter);

        $firstBuy = $invoiceCount === 1 ? \SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_purchase_first_buy_flag', '📌 خرید اول کاربر') : '';
        $when = jdate('Y/m/d H:i:s');

        $text = \SenXify\Telegram\Support\Texts::senxify_render_text(\SenXify\Telegram\Support\Texts::senxify_textbot_get('dyn_purchase_report_channel_tpl', "📣 جزئیات ساخت اکانت در مینی اپ ثبت شد .\n\n{first_buy}\n<blockquote>▫️آیدی عددی کاربر : <code>{user_id}</code></blockquote>\n<blockquote>▫️نام کاربری کاربر :@{username}</blockquote>\n<blockquote>▫️نام کاربری کانفیگ :{config_username}</blockquote>\n<blockquote>▫️موقعیت سرویس : {panel_name}</blockquote>\n<blockquote>▫️نام محصول :{product_name}</blockquote>\n<blockquote>▫️زمان خریداری شده :{service_time} روز</blockquote>\n<blockquote>▫️حجم خریداری شده : {volume} GB</blockquote>\n<blockquote>▫️موجودی قبل خرید : {balance_before} تومان</blockquote>\n<blockquote>▫️موجودی بعد خرید : {balance_after} تومان</blockquote>\n<blockquote>▫️کد پیگیری: {order_id}</blockquote>\n<blockquote>▫️نوع کاربر : {agent}</blockquote>\n<blockquote>▫️شماره تلفن کاربر : {phone}</blockquote>\n<blockquote>▫️قیمت محصول : {price} تومان</blockquote>\n<blockquote>▫️زمان خرید : {when}</blockquote>"), [
            'first_buy' => $firstBuy,
            'user_id' => $this->user['id'],
            'username' => $this->user['username'],
            'config_username' => \SenXify\Services\Panels\Drivers\Guard::guardDisplayUsername($usernameAc, $panel),
            'panel_name' => $panel['name_panel'],
            'product_name' => $product['name_product'],
            'service_time' => $product['Service_time'],
            'volume' => $product['Volume_constraint'],
            'balance_before' => $balanceBefore,
            'balance_after' => $balanceAfter,
            'order_id' => $orderId,
            'agent' => $this->user['agent'],
            'phone' => $this->user['number'],
            'price' => \SenXify\Core\Support\Formatting::rxFormatToman($product['price_product']),
            'when' => $when,
        ]);

        global $textbotlang;
        $manageBtn = $textbotlang['Admin']['ManageUser']['mangebtnuser'] ?? '👤 مدیریت کاربر';

        $reply = json_encode([
            'inline_keyboard' => [[
                ['text' => $manageBtn, 'callback_data' => 'manageuser_' . $this->user['id']],
            ]],
        ]);

        if (method_exists(\SenXify\Telegram\Support\Texts::class, 'senxify_public_purchase_log_event')) {
            \SenXify\Telegram\Support\Texts::senxify_public_purchase_log_event('new_sub', [
                'user_id'    => $this->user['id'],
                'amount'     => $product['name_product'],
                'price'      => number_format((float)$product['price_product']),
                'panel_name' => $panel['name_panel'] ?? '',
                'category'   => $product['category'] ?? '',
            ], $this->setting);
        }

        $channel = $this->setting['Channel_Report'] ?? '';
        if ((string)$channel === '') return;

        \SenXify\Services\Fulfillment\WalletPurchaseEffects::send(\SenXify\Api\Runtime\Db::pdo(), (string) $this->user['id'], $orderId, 'report',
            fn () => \SenXify\Telegram\Support\Transport::rx_sendTopicReport([
            'chat_id'           => $channel,
            'message_thread_id' => $topicId,
            'text'              => $text,
            'parse_mode'        => 'HTML',
            'reply_markup'      => $reply,
        ], ['flow' => 'miniapp_buy', 'order_id' => $orderId, 'user_id' => (string)$this->user['id']])
        );
    }

    private function reportToChannel(string $text, string $topicId): void
    {
        $channel = $this->setting['Channel_Report'] ?? '';
        if ((string)$channel === '') return;

        telegram('sendmessage', [
            'chat_id'           => $channel,
            'message_thread_id' => $topicId,
            'text'              => $text,
            'parse_mode'        => 'HTML',
        ]);
    }
}

