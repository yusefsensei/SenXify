<?php

declare(strict_types=1);

namespace SenXify\Api\Handlers;

final class PaymentResetHandler extends \SenXify\Api\Handlers\BaseHandler
{
    public function handle(): void
    {
        $this->requireMethod('POST');

        $orderId = \SenXify\Api\Runtime\Input::string($_POST, 'order_id');
        if ($orderId === '') {
            \SenXify\Api\Runtime\Response::badRequest('order_id is required');
        }

        $isVerify = method_exists(\SenXify\Payments\Receipts\ReceiptRuntime::class, 'rx_sbv_is_verify_order') && \SenXify\Payments\Receipts\ReceiptOrders::isVerifyOrder(\SenXify\Api\Runtime\Db::pdo(), $orderId);
        $payment = \SenXify\Api\Runtime\Db::fetchOne(
            'SELECT * FROM Payment_report
              WHERE id_order = :o AND id_user = :u AND ' . ($isVerify ? '1 = 1' : 'source = \'miniapp\'') . '
              LIMIT 1',
            [':o' => $orderId, ':u' => $this->user['id']]
        );
        if ($payment === null) {
            \SenXify\Api\Runtime\Response::notFound('Payment record not found');
        }

        $currentStatus = strtolower((string)($payment['payment_Status'] ?? ''));
        $method = strtolower(trim((string)($payment['Payment_Method'] ?? '')));
        $receiptMarker = trim((string)($payment['dec_not_confirmed'] ?? ''));

        if (!in_array($method, ['cart to cart', 'carttocart_pv'], true)) {
            \SenXify\Api\Runtime\Response::fail(409, '❌ این روش پرداخت از بازنشانی خودکار پشتیبانی نمی‌کند.');
        }
        if ($currentStatus === 'paid') {
            \SenXify\Api\Runtime\Response::fail(409, '❌ این پرداخت قبلاً تأیید شده و نمی‌توان آن را بازنشانی کرد.');
        }

        if ($currentStatus === 'reject') {
            \SenXify\Api\Runtime\Response::fail(409, '❌ این پرداخت قبلاً رد شده و نمی‌توان آن را بازنشانی کرد.');
        }

        if ($currentStatus === 'expire') {
            \SenXify\Api\Runtime\Response::fail(409, '❌ این پرداخت منقضی شده و نمی‌توان آن را بازنشانی کرد.');
        }
        if ($currentStatus === 'cancelled') {
            \SenXify\Api\Runtime\Response::ok([
                'order_id' => $orderId,
                'message'  => '✅ درخواست پرداخت قبلی لغو شد. اکنون می‌توانید دوباره پرداخت جدید ثبت کنید.',
            ]);
        }
        $allowedStatuses = ['pending', 'unpaid'];
        if (!in_array($currentStatus, $allowedStatuses, true)) {
            \SenXify\Api\Runtime\Response::fail(409, '❌ وضعیت پرداخت فعلی قابل بازنشانی نیست: ' . $currentStatus);
        }
        if ($receiptMarker !== '') {
            \SenXify\Api\Runtime\Response::fail(409, '❌ رسید این پرداخت قبلاً برای ادمین ارسال شده و قابل بازنشانی نیست.');
        }

        $result = \SenXify\Payments\Receipts\Cancellation::cancelAbandonedCardPayment(\SenXify\Api\Runtime\Db::pdo(), $orderId, (string)$this->user['id'], 'user_reset', $isVerify ? [] : ['source' => 'miniapp']);
        if (empty($result['ok'])) {
            $reason = (string)($result['reason'] ?? '');
            \SenXify\Api\Runtime\Logger::warn('Payment_report cancel failed', ['order' => $orderId, 'user_id' => $this->user['id'], 'reason' => $reason]);
            if ($reason === 'db_error' || $reason === 'pdo_unavailable') {
                \SenXify\Api\Runtime\Response::serverError('❌ خطا در بازنشانی وضعیت پرداخت');
            }
            if ($reason === 'verify_locked' || $reason === 'verify_window_active') {
                \SenXify\Api\Runtime\Response::fail(409, '🔎 واریز این پرداخت شناسایی شده یا پرداخت هنوز در مهلت بررسی است و قابل لغو نیست.');
            }
            \SenXify\Api\Runtime\Response::fail(409, '❌ رسید این پرداخت قبلاً برای ادمین ارسال شده و قابل بازنشانی نیست.');
        }

        if (method_exists(\SenXify\Orders\Checkout\CheckoutRuntime::class, 'rx_ck_release_for_order')) {
            \SenXify\Orders\Checkout\Settlement::releaseForOrder(\SenXify\Api\Runtime\Db::pdo(), $orderId, 'cancelled', 'payment_reset');
        }

        \SenXify\Api\Runtime\Logger::debug('Payment status reset', [
            'order'      => $orderId,
            'user_id'    => $this->user['id'],
            'old_status' => $currentStatus,
            'new_status' => 'cancelled',
            'invoice_invalidated' => !empty($result['invoice_invalidated']),
        ]);

        \SenXify\Api\Runtime\Response::ok([
            'order_id' => $orderId,
            'message'  => '✅ درخواست پرداخت قبلی لغو شد. اکنون می‌توانید دوباره پرداخت جدید ثبت کنید.',
        ]);
    }
}
