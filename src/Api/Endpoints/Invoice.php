<?php

namespace SenXify\Api\Endpoints;

use ManagePanel;

/**
 * Handler stage. Inherited by value: $APIKEY, $pdo.
 * Inherited or exported by reference: $ManagePanel, $errorreport, $otherservice, $paymentreports, $porsantreport, $reportbackup, $reportcron, $reportnight, $reporttest, $setting.
 * Returns true to continue the request pipeline, anything else stops it.
 */
final class Invoice
{
    public static function handle(
        $APIKEY,
        &$ManagePanel,
        &$errorreport,
        &$otherservice,
        &$paymentreports,
        $pdo,
        &$porsantreport,
        &$reportbackup,
        &$reportcron,
        &$reportnight,
        &$reporttest,
        &$setting
    ) {
        header('Content-Type: application/json');
        date_default_timezone_set('Asia/Tehran');
        ini_set('default_charset', 'UTF-8');
        ini_set('error_log', 'error_log');
        $ManagePanel = new ManagePanel();

        $otherservice = \SenXify\Core\Database\Db::select("topicid", "idreport", "report", "otherservice", "select")['idreport'];
        $paymentreports = \SenXify\Core\Database\Db::select("topicid", "idreport", "report", "paymentreport", "select")['idreport'];
        $reportnight = \SenXify\Core\Database\Db::select("topicid", "idreport", "report", "reportnight", "select")['idreport'];
        $reporttest = \SenXify\Core\Database\Db::select("topicid", "idreport", "report", "reporttest", "select")['idreport'];
        $errorreport = \SenXify\Core\Database\Db::select("topicid", "idreport", "report", "errorreport", "select")['idreport'];
        $porsantreport = \SenXify\Core\Database\Db::select("topicid", "idreport", "report", "porsantreport", "select")['idreport'];
        $reportcron = \SenXify\Core\Database\Db::select("topicid", "idreport", "report", "reportcron", "select")['idreport'];
        $reportbackup = \SenXify\Core\Database\Db::select("topicid", "idreport", "report", "backupfile", "select")['idreport'];
        $setting = \SenXify\Core\Database\Db::select("setting", "*");

        $request = \SenXify\Api\Management\ManagementRequest::accept(
            $pdo, getallheaders(), $_SERVER['REQUEST_METHOD'], (string) ($APIKEY ?? ''), $_SERVER['REMOTE_ADDR'] ?? null,
            static fn () => file_get_contents('php://input'),
            [\SenXify\Core\Support\Formatting::class, "sanitize_recursive"], strictAudit: true,
        );
        \SenXify\Api\Management\InvoiceManagement::dispatch($pdo, $request->method, $request->data, $ManagePanel, $setting, $errorreport);

        return 1;
    }
}
