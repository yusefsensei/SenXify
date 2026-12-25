<?php

namespace SenXify\Cron\Jobs;

use ManagePanel;

final class ActiveconfigJob
{
    public static function run()
    {
        global $ManagePanel, $pdo;

require_once (dirname(__DIR__, 3) . '/cronbot') . '/_init.php';
        \SenXify\Cron\Runtime\CronRuntime::rx_cron_boot('activeconfig', 120);
        
        ini_set('error_log', 'error_log');
        if (!\SenXify\Cron\Runtime\CronRuntime::rx_cron_require_or_skip('activeconfig', [
            (dirname(__DIR__, 3) . '/cronbot') . '/../config.php',
            (dirname(__DIR__, 3) . '/cronbot') . '/../botapi.php',
            (dirname(__DIR__, 3) . '/cronbot') . '/../panels.php',
            (dirname(__DIR__, 3) . '/cronbot') . '/../function.php',
        ])) {
            return;
        }
        if (!\SenXify\Cron\Runtime\CronRuntime::rx_cron_db_ready('activeconfig')) {
            return;
        }
        $ManagePanel = new ManagePanel();
        
        
        $rxEligible = "Status = 'disablebyadmin' AND Service_location NOT IN (SELECT name_panel FROM marzban_panel WHERE type = 'remnawave')";
        if (!\SenXify\Cron\Runtime\CronBatches::rx_cron_bulk_service_status($pdo, $ManagePanel, 'activeconfig', $rxEligible, '1', 'disabled', 'active', 'active')) {
            return;
        }
        if (method_exists(\SenXify\Cron\Runtime\TaskState::class, 'rx_cron_task_complete')) {
            \SenXify\Cron\Runtime\TaskState::rx_cron_task_complete('activeconfig_finished');
        }
    }
}
