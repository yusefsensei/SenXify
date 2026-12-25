<?php

namespace SenXify\Api\Runtime;

use SenXify\Api\Handlers\ConfigFileHandler;

final class MiniApp
{
    public static function dispatch(array $payload, callable $authenticate): void
    {
        $actions = self::rx_miniapp_routes();

        $action = \SenXify\Api\Runtime\Input::string($payload, 'actions');

        if ($action === '' || !isset($actions[$action])) {
            \SenXify\Api\Runtime\Response::badRequest('Action invalid');
        }

        $user = $authenticate($action);

        [$handlerClass, $handlerMode] = self::rx_miniapp_handler_route($actions[$action]);

        if (!class_exists($handlerClass)) {
            \SenXify\Api\Runtime\Logger::critical('Handler class missing', ['handler' => $handlerClass]);
            \SenXify\Api\Runtime\Response::serverError('Handler class not loadable');
        }


        $handler = new $handlerClass($user, $payload);
        if ($handlerMode !== null && property_exists($handler, 'mode')) {
            $handler->mode = $handlerMode;
        }
        $handler->handle();

        self::__miniapp_emit(500, [
            'status' => false,
            'msg'    => 'Handler returned without responding',
            'obj'    => [],
        ]);
    }

    public static function __miniapp_emit(int $http, array $payload): void
    {
        if (class_exists(\SenXify\Api\Runtime\Response::class)) {
            \SenXify\Api\Runtime\Response::emitJson($http, $payload);
        } else {
            while (ob_get_level() > 0) {
                @ob_end_clean();
            }
            if (!headers_sent()) {
                http_response_code($http);
                header('Content-Type: application/json; charset=utf-8');
                header('Cache-Control: no-store, max-age=0');
            }
            echo json_encode($payload, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
        }
        $GLOBALS['__miniapp_response_sent'] = true;
    }

    public static function rx_miniapp_routes(): array
    {
        return [
            'user_info'              => \SenXify\Api\Handlers\UserInfoHandler::class,
            'invoices'               => \SenXify\Api\Handlers\InvoicesHandler::class,
            'service'                => \SenXify\Api\Handlers\ServiceHandler::class,
            'countries'              => \SenXify\Api\Handlers\CountriesHandler::class,
            'categories'             => \SenXify\Api\Handlers\CategoriesHandler::class,
            'time_ranges'            => \SenXify\Api\Handlers\TimeRangesHandler::class,
            'services'               => \SenXify\Api\Handlers\ServicesHandler::class,
            'custom_price'           => \SenXify\Api\Handlers\CustomPriceHandler::class,
            'purchase'               => \SenXify\Api\Handlers\PurchaseHandler::class,
            'payment_methods'        => \SenXify\Api\Handlers\PaymentMethodsHandler::class,
            'payment_init'           => \SenXify\Api\Handlers\PaymentInitHandler::class,
            'payment_receipt'        => \SenXify\Api\Handlers\PaymentReceiptHandler::class,
            'payment_status'         => \SenXify\Api\Handlers\PaymentStatusHandler::class,
            'tonpay_custom_view'     => ['class' => \SenXify\Api\Handlers\TonpayCustomHandler::class, 'mode' => 'view'],
            'tonpay_custom_change_card' => ['class' => \SenXify\Api\Handlers\TonpayCustomHandler::class, 'mode' => 'change_card'],
            'tonpay_custom_cancel'   => ['class' => \SenXify\Api\Handlers\TonpayCustomHandler::class, 'mode' => 'cancel'],
            'tonpay_custom_receipt'  => ['class' => \SenXify\Api\Handlers\TonpayCustomHandler::class, 'mode' => 'receipt'],
            'tonpay_custom_refund'   => ['class' => \SenXify\Api\Handlers\TonpayCustomHandler::class, 'mode' => 'refund'],
            'atlaspay_custom_view'   => ['class' => \SenXify\Api\Handlers\AtlaspayCustomHandler::class, 'mode' => 'view'],
            'atlaspay_custom_cancel' => ['class' => \SenXify\Api\Handlers\AtlaspayCustomHandler::class, 'mode' => 'cancel'],
            'payment_reset'          => \SenXify\Api\Handlers\PaymentResetHandler::class,
            'crypto_currencies'      => \SenXify\Api\Handlers\CryptoCurrenciesHandler::class,
            'crypto_invoice_init'    => \SenXify\Api\Handlers\CryptoInvoiceInitHandler::class,
            'crypto_submit_hash'     => \SenXify\Api\Handlers\CryptoSubmitHashHandler::class,
            'crypto_upload_receipt'  => \SenXify\Api\Handlers\CryptoReceiptUploadHandler::class,
            'crypto_cancel_invoice'  => \SenXify\Api\Handlers\CryptoCancelInvoiceHandler::class,
            'service_action'         => \SenXify\Api\Handlers\ServiceActionHandler::class,
            'service_renew_options'  => \SenXify\Api\Handlers\ServiceRenewOptionsHandler::class,
            'service_renew_confirm'  => \SenXify\Api\Handlers\ServiceRenewConfirmHandler::class,
            'service_renew_preview'  => \SenXify\Api\Handlers\ServiceRenewPreviewHandler::class,
            'service_extra_quote'    => ['class' => \SenXify\Api\Handlers\ServiceExtraHandler::class, 'mode' => 'quote'],
            'service_extra_confirm'  => ['class' => \SenXify\Api\Handlers\ServiceExtraHandler::class, 'mode' => 'confirm'],
            'service_simple_action'  => \SenXify\Api\Handlers\ServiceSimpleActionHandler::class,
            'brand_info'             => ['class' => \SenXify\Api\Handlers\BrandHandler::class, 'mode' => 'info'],
            'brand_save'             => ['class' => \SenXify\Api\Handlers\BrandHandler::class, 'mode' => 'save'],
            'brand_upload_logo'      => ['class' => \SenXify\Api\Handlers\BrandHandler::class, 'mode' => 'upload'],
            'notification_info'      => ['class' => \SenXify\Api\Handlers\NotificationHandler::class, 'mode' => 'info'],
            'notification_recent'    => ['class' => \SenXify\Api\Handlers\NotificationHandler::class, 'mode' => 'recent'],
            'notification_save'      => ['class' => \SenXify\Api\Handlers\NotificationHandler::class, 'mode' => 'save'],
            'notification_delete'    => ['class' => \SenXify\Api\Handlers\NotificationHandler::class, 'mode' => 'delete'],
            'notification_dismiss'   => ['class' => \SenXify\Api\Handlers\NotificationHandler::class, 'mode' => 'dismiss'],
            'service_configs'        => \SenXify\Api\Handlers\ServiceConfigsHandler::class,
            'pending_payments'       => \SenXify\Api\Handlers\PendingPaymentsHandler::class,
            'transactions'           => \SenXify\Api\Handlers\TransactionHistoryHandler::class,
            'wallet_transfer_quote'   => ['class' => \SenXify\Api\Handlers\WalletTransferHandler::class, 'mode' => 'quote'],
            'wallet_transfer_confirm' => ['class' => \SenXify\Api\Handlers\WalletTransferHandler::class, 'mode' => 'confirm'],
            'redeem_giftcode'        => \SenXify\Api\Handlers\GiftCodeHandler::class,
            'discount_validate'      => \SenXify\Api\Handlers\DiscountValidateHandler::class,
            'discount_eligible'      => \SenXify\Api\Handlers\DiscountEligibleHandler::class,
            'tickets'                => ['class' => \SenXify\Api\Handlers\TicketsHandler::class, 'mode' => 'list'],
            'ticket_thread'          => ['class' => \SenXify\Api\Handlers\TicketsHandler::class, 'mode' => 'thread'],
            'ticket_departments'     => ['class' => \SenXify\Api\Handlers\TicketsHandler::class, 'mode' => 'departments'],
            'ticket_create'          => ['class' => \SenXify\Api\Handlers\TicketsHandler::class, 'mode' => 'create'],
            'ticket_reply'           => ['class' => \SenXify\Api\Handlers\TicketsHandler::class, 'mode' => 'reply'],
            'ticket_close'           => ['class' => \SenXify\Api\Handlers\TicketsHandler::class, 'mode' => 'close'],
            'ticket_media'           => ['class' => \SenXify\Api\Handlers\TicketsHandler::class, 'mode' => 'media'],
            'config_file'            => \SenXify\Api\Handlers\ConfigFileHandler::class,
            'config_dl_token'        => ['class' => \SenXify\Api\Handlers\ConfigFileHandler::class, 'mode' => 'token'],
            'ticket_react'           => ['class' => \SenXify\Api\Handlers\TicketsHandler::class, 'mode' => 'react'],
            'card_photo'             => \SenXify\Api\Handlers\CardPhotoUploadHandler::class,
            'card_select'            => \SenXify\Api\Handlers\CardSelectHandler::class,
            'test_account_info'      => ['class' => \SenXify\Api\Handlers\TestAccountHandler::class, 'mode' => 'info'],
            'test_account_create'    => ['class' => \SenXify\Api\Handlers\TestAccountHandler::class, 'mode' => 'create'],
            'service_locations'      => \SenXify\Api\Handlers\ServiceLocationsHandler::class,
            'checkout_confirm'       => ['class' => \SenXify\Api\Handlers\CheckoutHandler::class, 'mode' => 'confirm'],
            'checkout_cancel'        => ['class' => \SenXify\Api\Handlers\CheckoutHandler::class, 'mode' => 'cancel'],
            'checkout_preview'       => ['class' => \SenXify\Api\Handlers\CheckoutHandler::class, 'mode' => 'preview'],
        ];
    }

    public static function rx_miniapp_user(string $action): array
    {
        $token = \SenXify\Api\Runtime\Auth::extractBearerToken();
        $signedDownloadUser = null;
        if ($token === null && $action === 'config_file') {
            $queryToken = $_GET['dl_token'] ?? '';
            if (is_string($queryToken) && $queryToken !== '') {
                $signedDownloadUser = \SenXify\Api\Handlers\ConfigFileHandler::verifyDownloadToken($queryToken);
                if ($signedDownloadUser === null && preg_match('/^[a-f0-9]{40}$/i', $queryToken)) {
                    $token = $queryToken;
                }
            }
        }
        if ($token === null && $signedDownloadUser === null) {
            \SenXify\Api\Runtime\Logger::debug('Missing/invalid Authorization header', ['action' => $action]);
            \SenXify\Api\Runtime\Response::unauthorized('Authorization header missing or malformed');
        }

        $user = $signedDownloadUser !== null
            ? \SenXify\Core\Database\Db::select('user', '*', 'id', (string)$signedDownloadUser, 'select')
            : \SenXify\Api\Runtime\Auth::userFromToken($token);
        if ($signedDownloadUser !== null && !is_array($user)) {
            $user = null;
        }
        if ($user === null) {
            \SenXify\Api\Runtime\Logger::debug('Bearer token did not match any user', ['action' => $action]);
            \SenXify\Api\Runtime\Response::forbidden('Token invalid');
        }

        if (($user['User_Status'] ?? '') === 'block') {
            \SenXify\Api\Runtime\Logger::warn('Blocked user attempted miniapp action', [
                'user_id' => $user['id'],
                'action'  => $action,
            ]);
            \SenXify\Api\Runtime\Response::fail(403, 'user blocked');
        }

        $isAdmin = \SenXify\Api\Runtime\Auth::isMiniAppAdministrator((int)$user['id']);
        if (!$isAdmin && ($user['joinchannel'] ?? '') !== 'active') {
            $channelsId = \SenXify\Core\Database\Db::select('channels', 'link', null, null, 'FETCH_COLUMN', ['cache' => false]);
            if (!empty($channelsId) && is_array($channelsId)) {
                \SenXify\Api\Runtime\Response::fail(403, 'join channel required');
            }
        }
        return $user;
    }

    public static function rx_miniapp_handler_route($entry): array
    {
        if (is_string($entry)) {
            $handlerClass = $entry;
            $handlerMode = null;
        } else {
            $handlerClass = (string)($entry['class'] ?? '');
            $handlerMode = $entry['mode'] ?? null;
        }

        if (!class_exists($handlerClass)) {
            \SenXify\Api\Runtime\Logger::critical('Handler file missing', ['handler' => $handlerClass]);
            \SenXify\Api\Runtime\Response::serverError('Handler not available');
        }
        return [$handlerClass, $handlerMode];
    }
}
