<?php

namespace SenXify\Admin\Telegram\Handlers;

use Throwable;

/**
 * Handler stage. Inherited by value: $adminAction, $adminExecution, $affiliates, $backadmin, $callback_query_id, $dataget, $from_id, $rxPanelCat, $text, $textbotlang, $update, $user.
 * Inherited or exported by reference: $connectionResult.
 * Returns true to continue the request pipeline, anything else stops it.
 */
final class ReferralAndPanelSetup
{
    public static function handle(
        $adminAction,
        $adminExecution,
        $affiliates,
        $backadmin,
        $callback_query_id,
        &$connectionResult,
        $dataget,
        $from_id,
        $rxPanelCat,
        $text,
        $textbotlang,
        $update,
        $user
    ) {
        if (!isset($adminExecution) || !$adminExecution instanceof \SenXify\Admin\Security\TelegramAccess) {
            return;
        }

        switch ($adminAction) {
        case 1:
            \SenXify\Telegram\Navigation\Steps::step('featnav_affiliates', $from_id);
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['users']['selectoption'], $affiliates, 'HTML');
            break;
        case 2:
            \SenXify\Services\Panels\PanelSetup::rxAddPanelShowCategory($from_id);
            break;
        case 3:
            \SenXify\Services\Panels\PanelSetup::rxAddPanelShowCategory($from_id, $rxPanelCat[1]);
            break;
        case 4:
            $typepanel = $dataget[1] === 'pasargard' ? 'pasarguard' : $dataget[1];
            \SenXify\Services\Panels\PanelSetup::rxAddPanelResetDraft($from_id);
            $rx_addpanel_back_kb = \SenXify\Services\Panels\PanelSetup::rxAddPanelBackKeyboard($typepanel);
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['addpanelname'], $rx_addpanel_back_kb, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step("add_name_panel", $from_id);
            \SenXify\Telegram\Conversation\ConversationData::savedata("clear", "type", $typepanel);
            break;
        case 5:
            if (!isset($update['message']) && empty($text)) { return; }
            $namePanelDraft = json_decode((string) ($user['Processing_value'] ?? ''), true);
            $namePanelBackKeyboard = \SenXify\Services\Panels\PanelSetup::rxAddPanelBackKeyboard(is_array($namePanelDraft) ? ($namePanelDraft['type'] ?? '') : '');
            $panelNameInput = trim((string) $text);
            if ($panelNameInput === '') {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['addpanelname'], $namePanelBackKeyboard, 'HTML');
                return;
            }
            $existingPanel = \SenXify\Core\Database\Db::select("marzban_panel", "*", "name_panel", $panelNameInput, "select", ['cache' => false]);
            if (is_array($existingPanel) && !empty($existingPanel)) {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['Repeatpanel'], $namePanelBackKeyboard, 'HTML');
                return;
            }
            $userdata = json_decode($user['Processing_value'], true);
            if (!is_array($userdata) || !in_array((string) ($userdata['type'] ?? ''), ['marzban', 'rebecca', 'pasarguard', 'remnawave', 'guard', 'x-ui_single', 'jovadpanel', 'Manualsale'], true)) {
                \SenXify\Services\Panels\PanelSetup::rxAddPanelShowCategory($from_id, is_array($userdata) ? ($userdata['type'] ?? '') : '', "❌ اطلاعات افزودن پنل منقضی شده است. لطفاً نوع پنل را دوباره انتخاب کنید.");
                return;
            }
            \SenXify\Telegram\Conversation\ConversationData::savedata("save", "namepanel", $panelNameInput);
            if ($userdata['type'] == "Manualsale") {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['getlimitedpanel'], $backadmin, 'HTML');
                \SenXify\Telegram\Navigation\Steps::step('getlimitedpanel', $from_id);
                \SenXify\Telegram\Conversation\ConversationData::savedata("save", "url_panel", "null");
                \SenXify\Admin\Telegram\Support\CoreFunctionsHelpers::rxAdminClearPanelCredentials();
                return;
            }
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, \SenXify\Services\Panels\PanelSetup::rxPanelUrlPrompt(is_array($userdata) ? ($userdata['type'] ?? '') : ''), $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('add_link_panel', $from_id);
            break;
        case 6:
            if (!isset($update['message']) && empty($text)) { return; }
            $rxPanelUrlInput = \SenXify\Admin\Telegram\Support\CoreFunctionsHelpers::rxAdminPanelUrlInput($text, $user, 'type');
            if ($rxPanelUrlInput['status'] === 'invalid_url') {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['Invalid-domain'], $backadmin, 'HTML');
                return;
            }
            if ($rxPanelUrlInput['status'] === 'invalid_path') {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $rxPanelUrlInput['warning'], $backadmin, 'HTML');
                return;
            }
            $normalizedPanelUrl = $rxPanelUrlInput['url'];
            \SenXify\Telegram\Conversation\ConversationData::savedata("save", "url_panel", $normalizedPanelUrl);
            $userdata = json_decode($user['Processing_value'], true);
            if (!is_array($userdata) || empty($userdata['type']) || empty($userdata['namepanel'])) {
                \SenXify\Services\Panels\PanelSetup::rxAddPanelShowCategory($from_id, is_array($userdata) ? ($userdata['type'] ?? '') : '', "❌ اطلاعات افزودن پنل ناقص یا منقضی شده است. لطفاً افزودن پنل را از ابتدا انجام دهید.");
                return;
            }
            if ($userdata['type'] == "guard") {
                \SenXify\Admin\Telegram\Support\CoreFunctionsHelpers::rxAdminClearPanelCredentials();
                \SenXify\Telegram\Navigation\Steps::rxRenderWizardStep('add_guard_version', $from_id);
                \SenXify\Telegram\Navigation\Steps::step('add_guard_version', $from_id);
                return;
            } elseif ($userdata['type'] == "WGDashboard") {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "📌 توکن را ارسال نمایید", $backadmin, 'HTML');
                \SenXify\Telegram\Navigation\Steps::step('add_password_panel', $from_id);
                \SenXify\Telegram\Conversation\ConversationData::savedata("save", "username", "null");
                return;
            } elseif ($userdata['type'] == "remnawave") {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "📌 توکن ثابت API رمن‌ویو را ارسال نمایید.
(از مسیر API Tokens در داشبورد ادمین رمن‌ویو بسازید)", $backadmin, 'HTML');
                \SenXify\Telegram\Navigation\Steps::step('add_remna_token_setup', $from_id);
                \SenXify\Admin\Telegram\Support\CoreFunctionsHelpers::rxAdminClearPanelCredentials();
                return;
            } elseif ($userdata['type'] == "rebecca") {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "🔑 لطفاً API Key پنل Rebecca را ارسال کنید.", $backadmin, 'HTML');
                \SenXify\Telegram\Navigation\Steps::step('add_rebecca_api_key', $from_id);
                \SenXify\Admin\Telegram\Support\CoreFunctionsHelpers::rxAdminClearPanelCredentials();
                return;
            } elseif ($userdata['type'] == "jovadpanel") {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "🔑 لطفاً API Key فروشندگی پنل JovadPanel را ارسال کنید.
(از بخش Developers در پنل فروشنده ساخته می‌شود و فقط یک بار نمایش داده می‌شود)", $backadmin, 'HTML');
                \SenXify\Telegram\Navigation\Steps::step('add_jovad_api_key', $from_id);
                \SenXify\Admin\Telegram\Support\CoreFunctionsHelpers::rxAdminClearPanelCredentials();
                return;
            } elseif ($userdata['type'] == "pasarguard") {
                \SenXify\Telegram\Navigation\Steps::rxRenderWizardStep('add_pasarguard_auth_method', $from_id);
                \SenXify\Telegram\Navigation\Steps::step('add_pasarguard_auth_method', $from_id);
                return;
            } elseif ($userdata['type'] == "x-ui_single") {
                \SenXify\Telegram\Navigation\Steps::rxRenderWizardStep('add_xui_api_mode', $from_id);
                \SenXify\Telegram\Navigation\Steps::step('add_xui_api_mode', $from_id);
                return;
            }
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['usernameset'], $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('add_username_panel', $from_id);
            break;
        case 7:
            $guardVersion = $dataget[1];
            if (!empty($callback_query_id)) {
                telegram('answerCallbackQuery', [
                    'callback_query_id' => $callback_query_id,
                    'text' => "نسخه {$guardVersion} انتخاب شد.",
                    'show_alert' => false,
                    'cache_time' => 3,
                ]);
            }
            if (function_exists('rx_releaseWebhookConnection')) {
                rx_releaseWebhookConnection();
            }
            \SenXify\Telegram\Conversation\ConversationData::savedata("save", "guard_version", $guardVersion);
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['getapikey'], $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('add_guard_api_key', $from_id);
            break;
        case 8:
            $xuiMode = $dataget[1];
            \SenXify\Telegram\Conversation\ConversationData::savedata("save", "xui_api_mode", $xuiMode);
            if ($xuiMode === 'token') {
                \SenXify\Admin\Telegram\Support\CoreFunctionsHelpers::rxAdminClearPanelCredentials();
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['getxuiapitoken'], $backadmin, 'HTML');
                \SenXify\Telegram\Navigation\Steps::step('add_xui_api_token', $from_id);
            } else {
                \SenXify\Telegram\Conversation\ConversationData::savedata("save", "xui_api_token", "null");
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['usernameset'], $backadmin, 'HTML');
                \SenXify\Telegram\Navigation\Steps::step('add_username_panel', $from_id);
            }
            break;
        case 9:
            if (!isset($update['message']) && empty($text)) { return; }
            $xuiApiToken = trim($text);
            if ($xuiApiToken === '') {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['invalidxuiapitoken'], $backadmin, 'HTML');
                return;
            }
            \SenXify\Telegram\Conversation\ConversationData::savedata("save", "xui_api_token", $xuiApiToken);
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['getlimitedpanel'], $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('getlimitedpanel', $from_id);
            break;
        case 10:
            if (!isset($update['message']) && empty($text)) { return; }
            $remnaApiToken = trim((string) $text);
            if ($remnaApiToken === '') {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "❌ توکن API نمی‌تواند خالی باشد.", $backadmin, 'HTML');
                return;
            }
            \SenXify\Telegram\Conversation\ConversationData::savedata("save", "remna_api_token", $remnaApiToken);
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['getlimitedpanel'], $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('getlimitedpanel', $from_id);
            break;
        case 11:
            if (!isset($update['message']) && empty($text)) { return; }
            $apiKey = trim($text);
            if ($apiKey === '') {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['invalidapikey'], $backadmin, 'HTML');
                return;
            }
            $userdata = json_decode($user['Processing_value'], true);
            $rebeccaBaseUrl = \SenXify\Services\Panels\Drivers\Rebecca::rebeccaGetBaseUrl(isset($userdata['url_panel']) ? $userdata['url_panel'] : '');
            try {
                $connectionResult = \SenXify\Services\Panels\Drivers\Rebecca::rebeccaTestConnection($rebeccaBaseUrl, $apiKey);
            } catch (Throwable $rebeccaConnectionError) {
                $connectionResult = ['status' => false, 'msg' => $rebeccaConnectionError->getMessage()];
            }
            if (!is_array($connectionResult) || empty($connectionResult['status'])) {
                $errorMessage = is_array($connectionResult) ? ($connectionResult['msg'] ?? $textbotlang['Admin']['managepanel']['invalidapikey']) : $textbotlang['Admin']['managepanel']['invalidapikey'];
                $feedback = "❌ اتصال به Rebecca ناموفق بود:\n{$errorMessage}\n\n📌 لطفاً API Key را بررسی کرده و مجدداً ارسال کنید.";
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $feedback, $backadmin, 'HTML');
                \SenXify\Telegram\Navigation\Steps::step('add_rebecca_api_key', $from_id);
                return;
            }
            $panelConfig = $connectionResult['panel_config'] ?? [
                'status' => true,
                'panel' => [
                    'type' => 'rebecca',
                    'url_panel' => $rebeccaBaseUrl,
                    'api_key' => $apiKey,
                ],
                'api_key' => $apiKey,
            ];
            \SenXify\Telegram\Conversation\ConversationData::savedata("save", "api_key", $apiKey);
            \SenXify\Telegram\Conversation\ConversationData::savedata("save", "url_panel", $rebeccaBaseUrl);
            \SenXify\Telegram\Conversation\ConversationData::savedata("save", "rebecca_service_id", "auto");
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "✅ اتصال به Rebecca برقرار شد.\n" . $textbotlang['Admin']['managepanel']['getlimitedpanel'], $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('getlimitedpanel', $from_id);
            break;
        case 12:
            if (!isset($update['message']) && empty($text)) { return; }
            $apiKey = trim((string) $text);
            if ($apiKey === '') {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['invalidapikey'], $backadmin, 'HTML');
                return;
            }
            $userdata = json_decode($user['Processing_value'], true);
            $jovadBaseUrl = \SenXify\Services\Panels\Drivers\JovadPanel::jovadpanelHostUrl(isset($userdata['url_panel']) ? $userdata['url_panel'] : '');
            try {
                $connectionResult = \SenXify\Services\Panels\Drivers\JovadPanel::jovadpanelTestConnection($jovadBaseUrl, $apiKey);
            } catch (Throwable $jovadConnectionError) {
                $connectionResult = ['status' => false, 'msg' => $jovadConnectionError->getMessage()];
            }
            if (!is_array($connectionResult) || empty($connectionResult['status'])) {
                $errorMessage = is_array($connectionResult) ? ($connectionResult['msg'] ?? $textbotlang['Admin']['managepanel']['invalidapikey']) : $textbotlang['Admin']['managepanel']['invalidapikey'];
                $feedback = "❌ اتصال به JovadPanel ناموفق بود:\n{$errorMessage}\n\n📌 لطفاً API Key را بررسی کرده و مجدداً ارسال کنید.";
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $feedback, $backadmin, 'HTML');
                \SenXify\Telegram\Navigation\Steps::step('add_jovad_api_key', $from_id);
                return;
            }
            \SenXify\Telegram\Conversation\ConversationData::savedata("save", "api_key", $apiKey);
            \SenXify\Telegram\Conversation\ConversationData::savedata("save", "url_panel", $jovadBaseUrl);
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "✅ اتصال به JovadPanel برقرار شد.\n\n" . $textbotlang['Admin']['managepanel']['getlimitedpanel'], $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('getlimitedpanel', $from_id);
            break;
        case 13:
            if (!isset($update['message']) && empty($text)) { return; }
            if (trim((string) $text) === '') {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['usernameset'], $backadmin, 'HTML');
                return;
            }
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['getpassword'], $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('add_password_panel', $from_id);
            \SenXify\Telegram\Conversation\ConversationData::savedata("save", "username", trim((string) $text));
            break;
        case 14:
            if (!isset($update['message']) && empty($text)) { return; }
            $apiKey = trim($text);
            if ($apiKey === '') {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['invalidapikey'], $backadmin, 'HTML');
                return;
            }
            $userdata = json_decode($user['Processing_value'], true);
            $guardBaseUrl = \SenXify\Services\Panels\Drivers\Guard::guardGetBaseUrl(isset($userdata['url_panel']) ? $userdata['url_panel'] : '');
            $guardVersionForTest = isset($userdata['guard_version']) && $userdata['guard_version'] === 'v2' ? 'v2' : 'v1';
            try {
                $connectionResult = \SenXify\Services\Panels\Drivers\Guard::guardTestConnection($guardBaseUrl, $apiKey, $guardVersionForTest);
            } catch (Throwable $guardConnectionError) {
                $connectionResult = ['status' => false, 'msg' => $guardConnectionError->getMessage()];
            }
            if (!is_array($connectionResult) || empty($connectionResult['status'])) {
                $errorMessage = is_array($connectionResult) ? ($connectionResult['msg'] ?? $textbotlang['Admin']['managepanel']['invalidapikey']) : $textbotlang['Admin']['managepanel']['invalidapikey'];
                $feedback = "❌ اتصال به گارد ناموفق بود:\n{$errorMessage}\n\n📌 لطفاً API Key را بررسی کرده و مجدداً ارسال کنید.";
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $feedback, $backadmin, 'HTML');
                \SenXify\Telegram\Navigation\Steps::step('add_guard_api_key', $from_id);
                return;
            }
            \SenXify\Telegram\Conversation\ConversationData::savedata("save", "api_key", $apiKey);
            \SenXify\Telegram\Conversation\ConversationData::savedata("save", "url_panel", $guardBaseUrl);
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply(
                $from_id,
                "✅ اتصال به گارد برقرار شد.\n\n⚠️ توجه: سرویس‌های قابل ساخت روی این پنل هنوز تنظیم نشده‌اند. پیش از فروش، از منوی «مدیریت پنل‌ها ← ⚙️ تنظیم سرویس‌ها» آن‌ها را مشخص کنید؛ در غیر این صورت ساخت سرویس روی این پنل با خطا مواجه می‌شود.\n\n"
                    . $textbotlang['Admin']['managepanel']['getlimitedpanel'],
                $backadmin,
                'HTML'
            );
            \SenXify\Telegram\Navigation\Steps::step('getlimitedpanel', $from_id);
            break;
        }

        return true;
    }
}
