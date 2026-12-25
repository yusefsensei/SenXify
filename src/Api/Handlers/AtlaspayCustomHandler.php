<?php

declare(strict_types=1);

namespace SenXify\Api\Handlers;

final class AtlaspayCustomHandler extends \SenXify\Api\Handlers\BaseHandler
{
    public string $mode = 'view';

    public function handle(): void
    {
        if (!method_exists(\SenXify\Payments\Gateways\Atlaspay\BotRuntime::class, 'atlaspayCustomFetchReport')) {
            \SenXify\Api\Runtime\Response::fail(503, 'درگاه اطلس‌پی روی این سرور در دسترس نیست.');
        }

        if ($this->mode === 'view') {
            $this->requireMethod('GET');
        } else {
            $this->requireMethod('POST');
        }

        $orderId = \SenXify\Api\Runtime\Input::string($this->data, 'order_id');
        if ($orderId === '' || !preg_match('/^[A-Za-z0-9_\-]{1,64}$/', $orderId)) {
            \SenXify\Api\Runtime\Response::badRequest('order_id is required');
        }
        $userId = (string)$this->user['id'];

        switch ($this->mode) {
            case 'view':
                $report = \SenXify\Payments\Gateways\Atlaspay\BotRuntime::atlaspayCustomPollThrottled($orderId, $userId);
                if ($report === null) {
                    \SenXify\Api\Runtime\Response::notFound('Payment not found');
                }
                \SenXify\Api\Runtime\Response::ok(['view' => \SenXify\Payments\Gateways\Atlaspay\PaymentOrders::publicView($report)]);
                return;

            case 'cancel':
                $result = \SenXify\Payments\Gateways\Atlaspay\BotRuntime::atlaspayCustomCancel($orderId, $userId);
                if (empty($result['ok'])) {
                    \SenXify\Api\Runtime\Response::fail(409, (string)($result['message'] ?? 'لغو فاکتور انجام نشد.'));
                }
                \SenXify\Api\Runtime\Response::ok(['kind' => 'cancelled', 'order_id' => $orderId]);
                return;
        }

        \SenXify\Api\Runtime\Response::badRequest('Unknown mode');
    }
}
