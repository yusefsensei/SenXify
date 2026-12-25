<?php

namespace SenXify\Cron\Jobs;

use PDO;

final class TetraminatorcheckJob
{
    public static function run()
    {
        global $pdo, $setting;

require_once (dirname(__DIR__, 3) . '/cronbot') . '/_init.php';
        if ((int) ($_GET['worker'] ?? $_SERVER['BROADCAST_WORKER_ID'] ?? 0) > 0) {
            return;
        }
        \SenXify\Cron\Runtime\CronRuntime::rx_cron_boot('tetraminatorcheck', 180);

        ini_set('error_log', 'error_log');

        $ctx = \SenXify\Cron\Runtime\CronBatches::rx_cron_require_payment_context();
        if ($ctx === null) {
            return;
        }
        require_once (dirname(__DIR__, 3) . '/cronbot') . '/../src/bootstrap.php';

        global $pdo, $setting;
        $setting = $ctx['setting'];

        if (!($pdo instanceof PDO)) {
            error_log('[tetraminatorcheck] no PDO connection');
            return;
        }

        \SenXify\Payments\Gateways\Tetraminator\Recovery::processPendingOrders($pdo, $setting, 20);
        \SenXify\Payments\Gateways\Tetraminator\Recovery::recoverVerifiedOrders($pdo, $setting, 10);
        \SenXify\Payments\Gateways\Tetraminator\Recovery::closeStale($pdo);
        if (method_exists(\SenXify\Cron\Runtime\TaskState::class, 'rx_cron_task_complete')) {
            \SenXify\Cron\Runtime\TaskState::rx_cron_task_complete('tetraminator_poll_finished');
        }
    }
}
