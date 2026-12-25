<?php

declare(strict_types=1);

namespace SenXify\Api\Handlers;

use ManagePanel;
use Throwable;

final class ServiceSimpleActionHandler extends \SenXify\Api\Handlers\BaseHandler
{
    public function handle(): void
    {
        $this->requireMethod('POST');

        $action = \SenXify\Api\Runtime\Input::string($this->data, 'action');
        $username = \SenXify\Api\Runtime\Input::string($this->data, 'username');

        if ($action === '' || $username === '') {
            \SenXify\Api\Runtime\Response::badRequest('action and username are required');
        }

        $invoice = \SenXify\Api\Runtime\Db::fetchOne(
            'SELECT * FROM invoice WHERE id_user = :u AND username = :n LIMIT 1',
            [':u' => $this->user['id'], ':n' => $username]
        );
        if ($invoice === null) {
            \SenXify\Api\Runtime\Response::notFound('Service not found');
        }

        $panel = \SenXify\Core\Database\Db::select('marzban_panel', '*', 'name_panel', $invoice['Service_location'], 'select');
        if (empty($panel)) {
            \SenXify\Api\Runtime\Response::notFound('Panel not found');
        }

        switch ($action) {
            case 'note':
                $this->handleNote($invoice);
                return;
            case 'toggle_status':
                $this->handleToggleStatus($invoice, $panel);
                return;
            case 'report_problem':
                $this->handleReportProblem($invoice, $panel);
                return;
            case 'update_info':
                \SenXify\Api\Runtime\Response::ok([
                    'kind'    => 'done',
                    'message' => '✅ اطلاعات بروزرسانی شد',
                ]);
                return;
        }

        \SenXify\Api\Runtime\Response::badRequest('Unknown simple action: ' . $action);
    }


    private function handleNote(array $invoice): void
    {
        $row = \SenXify\Core\Database\Db::select('setting', '*', null, null, 'select');
        $statusNameCustom = is_array($row) ? (string)($row['statusnamecustom'] ?? '') : '';
        if ($statusNameCustom === 'offnamecustom') {
            \SenXify\Api\Runtime\Response::fail(409, '❌ این قابلیت درحال حاضر در دسترس نیست');
        }

        $text = trim(\SenXify\Api\Runtime\Input::string($this->data, 'text'));

        if (mb_strlen($text) > 200) {
            $text = mb_substr($text, 0, 200);
        }

        \SenXify\Core\Database\Db::update('invoice', 'note', $text, 'id_invoice', $invoice['id_invoice']);

        \SenXify\Api\Runtime\Response::ok([
            'kind'    => 'done',
            'message' => $text === '' ? '✅ یادداشت حذف شد' : '✅ یادداشت ذخیره شد',
            'note'    => $text,
        ]);
    }


    private function handleToggleStatus(array $invoice, array $panel): void
    {
        if (!\SenXify\Services\Panels\PanelFeatures::panel_feature_enabled($panel, 'changeservice')) {
            \SenXify\Api\Runtime\Response::fail(409, '❌ این قابلیت درحال حاضر در دسترس نیست');
        }
        if (($invoice['Status'] ?? '') === 'disablebyadmin') {
            \SenXify\Api\Runtime\Response::fail(409, '❌ این قابلیت درحال حاضر در دسترس نیست');
        }

        $managePanel = new ManagePanel();


        $remote = $managePanel->DataUser($invoice['Service_location'], $invoice['username']);
        if (!is_array($remote)) {
            \SenXify\Api\Runtime\Response::fail(502, '❌ ارتباط با پنل برقرار نشد');
        }
        $remoteStatus = (string)($remote['status'] ?? '');
        if ($remoteStatus === 'active' && !$managePanel->HasLiveConnectionHistory($panel, $remote)) {
            \SenXify\Api\Runtime\Response::fail(409, 'ابتدا به کانفیگ متصل شوید و سپس مجدداً تلاش کنید.');
        }
        if ($remoteStatus === 'on_hold') {
            \SenXify\Api\Runtime\Response::fail(409, 'ابتدا به کانفیگ متصل شوید و سپس مجدداً تلاش کنید.');
        }
        if ($remoteStatus === 'Unsuccessful') {
            \SenXify\Api\Runtime\Response::fail(502, '❌ خطایی در دریافت وضعیت سرویس از پنل رخ داده است');
        }

        $output = $managePanel->Change_status((string)$invoice['username'], (string)$invoice['Service_location']);
        if (!is_array($output) || (string)($output['status'] ?? '') === 'Unsuccessful') {
            if (($output['code'] ?? '') === 'not_connected') {
                \SenXify\Api\Runtime\Response::fail(409, (string)$output['msg']);
            }
            \SenXify\Api\Runtime\Response::fail(502, '❌ تغییر وضعیت سرویس انجام نشد. لطفاً دوباره تلاش کنید.');
        }


        $remoteAfter = $managePanel->DataUser($invoice['Service_location'], $invoice['username']);
        $newStatus = is_array($remoteAfter) ? (string)($remoteAfter['status'] ?? '') : '';

        if ($newStatus === 'active') {
            \SenXify\Core\Database\Db::update('invoice', 'Status', 'active', 'id_invoice', $invoice['id_invoice']);
        } elseif ($newStatus === 'disabled') {
            \SenXify\Core\Database\Db::update('invoice', 'Status', 'disabled', 'id_invoice', $invoice['id_invoice']);
        }

        $msg = $newStatus === 'active'
            ? '💡 سرویس روشن شد'
            : '❌ سرویس خاموش شد';

        \SenXify\Api\Runtime\Response::ok([
            'kind'    => 'done',
            'message' => $msg,
            'status'  => $newStatus,
        ]);
    }


    private function handleReportProblem(array $invoice, array $panel): void
    {
        if (!\SenXify\Services\Panels\PanelFeatures::panel_feature_enabled($panel, 'disorder')) {
            \SenXify\Api\Runtime\Response::fail(409, '❌ این قابلیت درحال حاضر در دسترس نیست');
        }

        $userText = trim(\SenXify\Api\Runtime\Input::string($this->data, 'text'));
        if (mb_strlen($userText) > 500) {
            $userText = mb_substr($userText, 0, 500);
        }

        $userId = (string)$this->user['id'];
        $userName = (string)($this->user['username'] ?? '');
        $channel = (string)($this->setting['Channel_Report'] ?? '');
        $topicRow = \SenXify\Core\Database\Db::select('topicid', 'idreport', 'report', 'otherservice', 'select');
        $topic = is_array($topicRow) ? (string)($topicRow['idreport'] ?? '') : '';

        $report =
            "⚠️ گزارش اختلال سرویس (از مینی‌اپ)\n\n" .
            "<blockquote>👤 کاربر: <code>{$userId}</code>" . ($userName !== '' ? ' (@' . htmlspecialchars($userName, ENT_QUOTES) . ')' : '') . "</blockquote>\n" .
            "<blockquote>🌍 پنل: " . htmlspecialchars((string)$invoice['Service_location'], ENT_QUOTES) . "</blockquote>\n" .
            "<blockquote>🛍 محصول: " . htmlspecialchars((string)$invoice['name_product'], ENT_QUOTES) . "</blockquote>\n" .
            "<blockquote>👤 نام کاربری سرویس: <code>" . htmlspecialchars((string)$invoice['username'], ENT_QUOTES) . "</code></blockquote>\n" .
            ($userText !== '' ? "\n<blockquote>📝 توضیحات کاربر:\n" . htmlspecialchars($userText, ENT_QUOTES) . "</blockquote>\n" : '');

        if ($channel !== '') {
            try {
                telegram('sendmessage', [
                    'chat_id'           => $channel,
                    'message_thread_id' => $topic,
                    'text'              => $report,
                    'parse_mode'        => 'HTML',
                ]);
            } catch (Throwable $e) {
                \SenXify\Api\Runtime\Logger::warn('Disorder report send failed', ['err' => $e->getMessage()]);
            }
        }

        \SenXify\Api\Runtime\Response::ok([
            'kind'    => 'done',
            'message' => '✅ گزارش اختلال شما برای ادمین ارسال شد',
        ]);
    }
}

