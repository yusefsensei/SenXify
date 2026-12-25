<?php

declare(strict_types=1);

namespace SenXify\Api\Handlers;

use Throwable;

final class CryptoSubmitHashHandler extends \SenXify\Api\Handlers\BaseHandler
{

    private const REASON_FA = [
        'invalid-hash'      => 'هش معتبری در متن ارسالی پیدا نشد. لطفاً هش تراکنش (Hash / TxID) یا لینک آن را ارسال کنید — نه آدرس کیف‌پول.',
        'hash-already-used' => 'این هش قبلاً برای فاکتور دیگری ثبت شده است',
        'order-not-pending' => 'فاکتور دیگر در حالت انتظار نیست، یا قبلاً پردازش شده است',
        'db-update-failed'  => 'خطا در ذخیره — لطفاً دوباره تلاش کنید',
        'no-db'             => 'دسترسی به دیتابیس برقرار نشد',
    ];

    public function handle(): void
    {
        $this->requireMethod('POST');

        if (!method_exists(\SenXify\Payments\Crypto\ManualCrypto::class, 'crypto_attach_hash')) {
            \SenXify\Api\Runtime\Response::fail(503, 'فلوی ارز آفلاین روی سرور تنظیم نشده است');
        }

        $orderId = \SenXify\Api\Runtime\Input::string($this->data, 'order_id');
        $hashIn  = \SenXify\Api\Runtime\Input::string($this->data, 'hash');

        if ($orderId === '') {
            \SenXify\Api\Runtime\Response::badRequest('order_id is required');
        }
        if ($hashIn === '') {
            \SenXify\Api\Runtime\Response::badRequest('hash is required');
        }


        $report = \SenXify\Api\Runtime\Db::fetchOne(
            'SELECT * FROM Payment_report WHERE id_order = :o AND id_user = :u AND source = \'miniapp\' LIMIT 1',
            [':o' => $orderId, ':u' => (string)$this->user['id']]
        );
        if ($report === null) {
            \SenXify\Api\Runtime\Response::notFound('Payment not found');
        }
        if (trim((string)($report['Payment_Method'] ?? '')) !== 'arze digital offline') {
            \SenXify\Api\Runtime\Response::fail(422, 'این فاکتور از نوع ارز آفلاین نیست');
        }
        $currentStatus = (string)($report['payment_Status'] ?? '');
        if (!in_array($currentStatus, ['Unpaid', 'AwaitingHash'], true)) {
            \SenXify\Api\Runtime\Response::fail(409, 'این فاکتور قابل ثبت هش جدید نیست (وضعیت فعلی: ' . $currentStatus . ')');
        }

        try {
            $result = \SenXify\Payments\Crypto\ManualCrypto::crypto_attach_hash($orderId, $hashIn);
        } catch (Throwable $e) {
            \SenXify\Api\Runtime\Logger::exception($e, 'crypto_attach_hash threw', [
                'user' => $this->user['id'], 'order' => $orderId,
            ]);
            \SenXify\Api\Runtime\Response::serverError('خطا در ثبت هش');
        }

        if (!is_array($result) || empty($result['ok'])) {
            $err = is_array($result) ? (string)($result['error'] ?? '') : 'unknown';
            $msg = self::REASON_FA[$err] ?? ('خطا در ثبت هش: ' . $err);
            \SenXify\Api\Runtime\Logger::debug('Crypto hash submit failed', [
                'user' => $this->user['id'], 'order' => $orderId, 'err' => $err,
            ]);
            \SenXify\Api\Runtime\Response::fail(422, $msg);
        }

        \SenXify\Api\Runtime\Logger::debug('Crypto hash submitted', [
            'user'  => $this->user['id'],
            'order' => $orderId,
            'hash'  => substr((string)$result['hash'], 0, 10) . '...',
        ]);

        $currency = (string)($report['crypto_currency'] ?? '');
        $manualCurrencies = method_exists(\SenXify\Payments\Crypto\ManualCrypto::class, 'crypto_manual_currencies') ? \SenXify\Payments\Crypto\ManualCrypto::crypto_manual_currencies() : [];
        $isManual = isset($manualCurrencies[$currency]);

        if ($isManual) {
            \SenXify\Api\Runtime\Response::ok([
                'kind'            => 'hash_submitted_receipt_required',
                'message'         => '⚠️ این شبکه به‌صورت خودکار بررسی نمی‌شود. برای ثبت درخواست بررسی توسط ادمین، حالا عکس رسید تراکنش را نیز آپلود کنید (اجباری).',
                'hash'            => (string)$result['hash'],
                'receipt_required' => true,
            ]);
        }

        \SenXify\Api\Runtime\Response::ok([
            'kind'    => 'hash_submitted',
            'message' => '✅ هش تراکنش ثبت شد. ربات شبکه را بررسی می‌کند…',
            'hash'    => (string)$result['hash'],
            'receipt_required' => false,
        ]);
    }
}
