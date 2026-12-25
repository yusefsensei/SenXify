<?php

namespace SenXify\Cron\Jobs;

use Throwable;

final class XuiInboundSyncJob
{
    public static function run()
    {
require_once (dirname(__DIR__, 3) . '/cronbot') . '/_init.php';
        \SenXify\Cron\Runtime\CronRuntime::rx_cron_boot('xui_inbound_sync', 180);

        if (!\SenXify\Cron\Runtime\CronRuntime::rx_cron_require_or_skip('xui_inbound_sync', [
            (dirname(__DIR__, 3) . '/cronbot') . '/../config.php',
            (dirname(__DIR__, 3) . '/cronbot') . '/../botapi.php',
            (dirname(__DIR__, 3) . '/cronbot') . '/../panels.php',
            (dirname(__DIR__, 3) . '/cronbot') . '/../function.php',
        ])) {
            return;
        }
        if (!\SenXify\Cron\Runtime\CronRuntime::rx_cron_db_ready('xui_inbound_sync')) {
            return;
        }
        if (!method_exists(\SenXify\Services\Panels\XuiInboundSync::class, 'xsync_run_all')) {
            if (method_exists(\SenXify\Cron\Runtime\TaskState::class, 'rx_cron_task_defer')) {
                \SenXify\Cron\Runtime\TaskState::rx_cron_task_defer('xsync_functions_unavailable', 300);
            }
            return;
        }

        try {
            \SenXify\Services\Panels\XuiInboundSync::xsync_run_all();
        } catch (Throwable $e) {
            error_log('[xui_inbound_sync] ' . $e->getMessage());
            if (method_exists(\SenXify\Cron\Runtime\TaskState::class, 'rx_cron_task_defer')) {
                \SenXify\Cron\Runtime\TaskState::rx_cron_task_defer('xui_inbound_sync_failed', 120);
            }
        }
        if (method_exists(\SenXify\Cron\Runtime\TaskState::class, 'rx_cron_task_complete')) {
            \SenXify\Cron\Runtime\TaskState::rx_cron_task_complete('xui_inbound_sync_finished');
        }
    }
}
