<?php

namespace SenXify\Cron\Jobs;

final class NoticationsServiceJob
{
    public static function run()
    {
require_once (dirname(__DIR__, 3) . '/cronbot') . '/_init.php';
        \SenXify\Cron\Runtime\CronRuntime::rx_cron_boot('notifications', 600);

        ini_set('error_log', 'error_log');

        if (!\SenXify\Cron\Runtime\CronRuntime::rx_cron_require_or_skip('notifications', [
            (dirname(__DIR__, 3) . '/cronbot') . '/../config.php',
            (dirname(__DIR__, 3) . '/cronbot') . '/../botapi.php',
            (dirname(__DIR__, 3) . '/cronbot') . '/../panels.php',
            (dirname(__DIR__, 3) . '/cronbot') . '/../function.php',
        ])) {
            return;
        }
        if (!\SenXify\Cron\Runtime\CronRuntime::rx_cron_db_ready('notifications')) {
            return;
        }




        $volumeMonitor = new \SenXify\Cron\Services\ServiceMonitor();
        $volumeMonitor->RunNotifactions();
        if (method_exists(\SenXify\Cron\Runtime\TaskState::class, 'rx_cron_task_complete')) {
            \SenXify\Cron\Runtime\TaskState::rx_cron_task_complete('notifications_finished');
        }
    }
}
