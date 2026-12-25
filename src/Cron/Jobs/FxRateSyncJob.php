<?php

namespace SenXify\Cron\Jobs;

use Throwable;

final class FxRateSyncJob
{
    public static function run()
    {
require_once (dirname(__DIR__, 3) . '/cronbot') . '/_init.php';
        \SenXify\Cron\Runtime\CronRuntime::rx_cron_boot('fx_rate_sync', 120);

        if (!\SenXify\Cron\Runtime\CronRuntime::rx_cron_require_or_skip('fx_rate_sync', [
            (dirname(__DIR__, 3) . '/cronbot') . '/../config.php',
            (dirname(__DIR__, 3) . '/cronbot') . '/../botapi.php',
            (dirname(__DIR__, 3) . '/cronbot') . '/../function.php',
        ])) {
            return;
        }
        if (!\SenXify\Cron\Runtime\CronRuntime::rx_cron_db_ready('fx_rate_sync')) {
            return;
        }
        if (!is_callable([\SenXify\Orders\Pricing\ExchangeRates::class, 'fxRateSync'])) {
            return;
        }

        try {
            $fxSyncResult = \SenXify\Orders\Pricing\ExchangeRates::fxRateSync(FX_DEFAULT_PAIR);
            if (empty($fxSyncResult['ok'])) {
                if (method_exists(\SenXify\Cron\Runtime\TaskState::class, 'rx_cron_task_defer')) {
                    \SenXify\Cron\Runtime\TaskState::rx_cron_task_defer('fx_rate_sync_failed', 120);
                }
                error_log('[fx_rate_sync] ' . (string) ($fxSyncResult['action'] ?? 'failed') . ' ' . (string) ($fxSyncResult['error'] ?? ''));
            }
        } catch (Throwable $e) {
            error_log('[fx_rate_sync] ' . $e->getMessage());
            if (method_exists(\SenXify\Cron\Runtime\TaskState::class, 'rx_cron_task_defer')) {
                \SenXify\Cron\Runtime\TaskState::rx_cron_task_defer('fx_rate_sync_failed', 120);
            }
        }
        if (method_exists(\SenXify\Cron\Runtime\TaskState::class, 'rx_cron_task_complete')) {
            \SenXify\Cron\Runtime\TaskState::rx_cron_task_complete('fx_rate_sync_finished');
        }
    }
}
