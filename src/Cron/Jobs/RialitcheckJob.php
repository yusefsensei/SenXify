<?php

namespace SenXify\Cron\Jobs;

use PDO;

final class RialitcheckJob
{
    public static function run()
    {
        global $pdo, $setting;

require_once (dirname(__DIR__, 3) . '/cronbot') . '/_init.php';
        if ((int) ($_GET['worker'] ?? $_SERVER['BROADCAST_WORKER_ID'] ?? 0) > 0) {
            return;
        }
        \SenXify\Cron\Runtime\CronRuntime::rx_cron_boot('rialitcheck', 180);

        ini_set('error_log', 'error_log');

        $ctx = \SenXify\Cron\Runtime\CronBatches::rx_cron_require_payment_context();
        if ($ctx === null) {
            return;
        }
        require_once (dirname(__DIR__, 3) . '/cronbot') . '/../src/bootstrap.php';

        global $pdo, $setting;
        $setting = $ctx['setting'];

        if (!($pdo instanceof PDO)) {
            error_log('[rialitcheck] no PDO connection');
            return;
        }

        if (!method_exists(\SenXify\Payments\Gateways\Rialit\BotRuntime::class, 'rialitVerifyPayment') || !method_exists(\SenXify\Payments\Gateways\Rialit\BotRuntime::class, 'rialitProcessPendingOrders')) {
            error_log('[rialitcheck] rialit functions not available');
            if (method_exists(\SenXify\Cron\Runtime\TaskState::class, 'rx_cron_task_defer')) {
                \SenXify\Cron\Runtime\TaskState::rx_cron_task_defer('rialit_functions_unavailable', 300);
            }
            return;
        }

        \SenXify\Payments\Gateways\Rialit\CronJobs::rialit_cron_webhook_events($pdo);
        \SenXify\Payments\Gateways\Rialit\CronJobs::rialit_cron_pending_orders($pdo);
        \SenXify\Payments\Gateways\Rialit\CronJobs::rialit_cron_paid_recovery($pdo);
        if (is_callable([\SenXify\Payments\Gateways\Rialit\WebhookQueue::class, 'pruneWebhookEvents'])) {
            \SenXify\Payments\Gateways\Rialit\WebhookQueue::pruneWebhookEvents($pdo);
        }
        if (method_exists(\SenXify\Cron\Runtime\TaskState::class, 'rx_cron_task_complete')) {
            \SenXify\Cron\Runtime\TaskState::rx_cron_task_complete('rialit_poll_finished');
        }
    }
}
