<?php

namespace SenXify\Cron\Jobs;

use ManagePanel;
use PDO;
use Throwable;

final class CroncardJob
{
    public static function run()
    {
        global $ManagePanel, $datatextbot, $pdo, $setting, $textbotlang;

require_once (dirname(__DIR__, 3) . '/cronbot') . '/_init.php';
\SenXify\Cron\Runtime\CronRuntime::rx_cron_boot('croncard', 180);

ini_set('error_log', 'error_log');
if (!\SenXify\Cron\Runtime\CronRuntime::rx_cron_require_or_skip('croncard', [
    (dirname(__DIR__, 3) . '/cronbot') . '/../config.php',
    (dirname(__DIR__, 3) . '/cronbot') . '/../botapi.php',
    (dirname(__DIR__, 3) . '/cronbot') . '/../panels.php',
    (dirname(__DIR__, 3) . '/cronbot') . '/../function.php',
    (dirname(__DIR__, 3) . '/cronbot') . '/../keyboard.php',
    (dirname(__DIR__, 3) . '/cronbot') . '/../jdf.php',
])) {
    return;
}
if (!\SenXify\Cron\Runtime\CronRuntime::rx_cron_db_ready('croncard')) {
    return;
}
if (is_file((dirname(__DIR__, 3) . '/cronbot') . '/../vendor/autoload.php')) {
    require (dirname(__DIR__, 3) . '/cronbot') . '/../vendor/autoload.php';
}
$ManagePanel = new ManagePanel();
$setting = \SenXify\Core\Database\Db::select("setting", "*");
$paymentreports = \SenXify\Core\Database\Db::select("topicid","idreport","report","paymentreport","select")['idreport'];
$datatextbotget = \SenXify\Core\Database\Db::select("textbot", "*",null ,null ,"fetchAll");
if (!is_callable([\SenXify\Payments\Fulfillment\Schema::class, 'ensureSchema']) || !\SenXify\Payments\Fulfillment\Schema::ensureSchema($pdo)) {
    error_log('[croncard] payment_fulfillment is unavailable; skipping run without touching payments');
    \SenXify\Cron\Runtime\TaskState::rx_cron_task_defer('payment_fulfillment_unavailable', 180);
    return;
}
$sweep = new \SenXify\Cron\Services\CardReceiptSweep($pdo, $setting, $paymentreports);
$sweep->configureTrust();
$datatextbot = \SenXify\Cron\Services\CardReceiptSweep::buttonTexts($datatextbotget);
$sweep->collectQueue();
$sweep->processQueue();
$sweep->finish();
    }
}
