<?php

declare(strict_types=1);

namespace SenXify\Api\Handlers;

use PDO;
use Throwable;

final class CryptoCancelInvoiceHandler extends \SenXify\Api\Handlers\BaseHandler
{
    public function handle(): void
    {
        $this->requireMethod('POST');

        $orderId = \SenXify\Api\Runtime\Input::string($this->data, 'order_id');
        if ($orderId === '') {
            \SenXify\Api\Runtime\Response::badRequest('order_id is required');
        }

        $report = \SenXify\Api\Runtime\Db::fetchOne(
            'SELECT id_order, payment_Status, Payment_Method, atlaspay_order_id FROM Payment_report
              WHERE id_order = :o AND id_user = :u AND (source = \'miniapp\' OR (Payment_Method = \'tonpay\' AND tonpay_gateway_mode = \'custom\') OR (Payment_Method = \'atlaspay\' AND atlaspay_gateway_mode = \'custom\') OR Payment_Method = \'rialit\' OR Payment_Method = \'tetraminator\') LIMIT 1',
            [':o' => $orderId, ':u' => (string)$this->user['id']]
        );
        if ($report === null) {
            \SenXify\Api\Runtime\Response::notFound('Payment not found');
        }
        $method = trim((string)($report['Payment_Method'] ?? ''));
        if ($method === 'rialit') {
            $result = \SenXify\Payments\Gateways\Rialit\PaymentOrders::cancelLocally(\SenXify\Api\Runtime\Db::pdo(), $orderId, (string) $this->user['id']);
            if (empty($result['ok'])) {
                \SenXify\Api\Runtime\Response::fail(409, (string) $result['message']);
            }
            \SenXify\Api\Runtime\Response::ok(['kind' => 'cancelled', 'message' => (string) $result['message']]);
            return;
        }
        if ($method === 'tetraminator') {
            $result = \SenXify\Payments\Gateways\Tetraminator\PaymentOrders::cancelLocally(\SenXify\Api\Runtime\Db::pdo(), $orderId, (string) $this->user['id'], $this->setting);
            if (empty($result['ok'])) {
                \SenXify\Api\Runtime\Response::fail(409, (string) $result['message']);
            }
            \SenXify\Api\Runtime\Response::ok(['kind' => 'cancelled', 'message' => (string) $result['message']]);
            return;
        }
        $cancellable = ['arze digital offline', 'plisio', 'nowpayment', 'digitaltron', 'cart to cart', 'carttocart_pv', 'iranpay2', 'tonpay', 'cubepay', 'blupal', 'variza', 'abangateway', 'atlaspay'];
        if (!in_array($method, $cancellable, true)) {
            \SenXify\Api\Runtime\Response::fail(422, 'این فاکتور قابل لغو از این طریق نیست');
        }
        $status = (string)($report['payment_Status'] ?? '');

        if ($method === 'tonpay' && method_exists(\SenXify\Payments\Gateways\Tonpay\BotRuntime::class, 'tonpayCustomFetchReport')) {
            $customReport = \SenXify\Payments\Gateways\Tonpay\PaymentOrders::fetchReport(\SenXify\Api\Runtime\Db::pdo(), $orderId);
            if ($customReport !== null) {
                $customResult = \SenXify\Payments\Gateways\Tonpay\BotRuntime::tonpayCustomCancel($orderId, (string)$this->user['id']);
                if (empty($customResult['ok'])) {
                    \SenXify\Api\Runtime\Response::fail(409, (string)($customResult['message'] ?? 'لغو فاکتور انجام نشد.'));
                }
                \SenXify\Api\Runtime\Response::ok([
                    'kind'    => 'cancelled',
                    'message' => '✅ فاکتور لغو شد',
                ]);
                return;
            }
        }


        if ($method === 'atlaspay' && method_exists(\SenXify\Payments\Gateways\Atlaspay\BotRuntime::class, 'atlaspayCustomFetchReport')) {
            $customReport = \SenXify\Payments\Gateways\Atlaspay\PaymentOrders::fetchReport(\SenXify\Api\Runtime\Db::pdo(), $orderId);
            if ($customReport !== null) {
                $customResult = \SenXify\Payments\Gateways\Atlaspay\BotRuntime::atlaspayCustomCancel($orderId, (string)$this->user['id']);
                if (empty($customResult['ok'])) {
                    \SenXify\Api\Runtime\Response::fail(409, (string)($customResult['message'] ?? 'لغو فاکتور انجام نشد.'));
                }
                \SenXify\Api\Runtime\Response::ok([
                    'kind'    => 'cancelled',
                    'message' => '✅ فاکتور لغو شد',
                ]);
                return;
            }
        }

        if (in_array($status, ['cancelled', 'paid', 'reject'], true)) {
            \SenXify\Api\Runtime\Response::ok([
                'kind'    => 'already_finalized',
                'message' => 'این فاکتور قبلاً نهایی شده است',
                'status'  => $status,
            ]);
            return;
        }

        if (!in_array($status, ['Unpaid', 'AwaitingHash', 'expire'], true)) {
            \SenXify\Api\Runtime\Response::fail(409, 'این فاکتور در وضعیتی نیست که قابل لغو باشد (' . $status . ')');
        }

        \SenXify\Orders\Discounts\SellDiscounts::releaseUnpaidDiscount(\SenXify\Api\Runtime\Db::pdo(), (string)$this->user['id']);

        if ($method === 'atlaspay' && is_callable([\SenXify\Payments\Gateways\Atlaspay\Client::class, 'cancelOrder'])) {
            $atlaspayOrderId = trim((string)($report['atlaspay_order_id'] ?? ''));
            if ($atlaspayOrderId !== '') {
                try {
                    \SenXify\Payments\Gateways\Atlaspay\Client::cancelOrder($atlaspayOrderId);
                } catch (Throwable $e) {
                    \SenXify\Api\Runtime\Logger::exception($e, 'AtlasPay cancel-order call failed', [
                        'user'  => $this->user['id'],
                        'order' => $orderId,
                    ]);
                }
            }
        }

        try {
            $pdo = \SenXify\Api\Runtime\Db::pdo();
            $stmt = $pdo->prepare(
                "UPDATE Payment_report
                    SET payment_Status = 'cancelled'
                  WHERE id_order = :o
                    AND id_user = :u
                    AND source = 'miniapp'
                    AND payment_Status IN ('Unpaid', 'AwaitingHash', 'expire')"
            );
            $stmt->bindValue(':o', $orderId, PDO::PARAM_STR);
            $stmt->bindValue(':u', (string)$this->user['id'], PDO::PARAM_STR);
            $stmt->execute();
        } catch (Throwable $e) {
            \SenXify\Api\Runtime\Logger::exception($e, 'Crypto cancel-invoice update failed', [
                'user'  => $this->user['id'],
                'order' => $orderId,
            ]);
            \SenXify\Api\Runtime\Response::serverError('خطا در لغو فاکتور');
        }

        if (method_exists(\SenXify\Orders\Checkout\CheckoutRuntime::class, 'rx_ck_release_for_order')) {
            \SenXify\Orders\Checkout\Settlement::releaseForOrder(\SenXify\Api\Runtime\Db::pdo(), $orderId, 'cancelled', 'crypto_cancelled');
        }

        \SenXify\Api\Runtime\Logger::debug('Crypto invoice cancelled by user', [
            'user'  => $this->user['id'],
            'order' => $orderId,
        ]);

        \SenXify\Api\Runtime\Response::ok([
            'kind'    => 'cancelled',
            'message' => '✅ فاکتور لغو شد',
        ]);
    }
}
