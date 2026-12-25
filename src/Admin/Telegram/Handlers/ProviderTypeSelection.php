<?php

namespace SenXify\Admin\Telegram\Handlers;

/**
 * Handler stage. Inherited by value: $adminAction, $adminExecution, $adminPanelsMenu, $backadmin, $callback_query_id, $dataget, $from_id, $rxSwitchPanelCat, $text, $textbotlang, $update, $user.
 * Inherited or exported by reference: $connectionResult.
 * Returns true to continue the request pipeline, anything else stops it.
 */
final class ProviderTypeSelection
{
    public static function handle(
        $adminAction,
        $adminExecution,
        $adminPanelsMenu,
        $backadmin,
        $callback_query_id,
        &$connectionResult,
        $dataget,
        $from_id,
        $rxSwitchPanelCat,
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
            $rxSwitchCategory = $rxSwitchPanelCat[1];
            if ($rxSwitchCategory === 'menu') {
                $rxSwitchDraft = json_decode((string) ($user['Processing_value'] ?? ''), true);
                $rxSwitchPanelName = is_array($rxSwitchDraft) ? (string) ($rxSwitchDraft['name_panel'] ?? '') : '';
                $rxSwitchPanel = $rxSwitchPanelName !== '' ? \SenXify\Core\Database\Db::select("marzban_panel", "*", "name_panel", $rxSwitchPanelName, "select") : false;
                if (is_array($rxSwitchPanel) && !empty($rxSwitchPanel)) {
                    \SenXify\Core\Database\Db::update("user", "Processing_value", $rxSwitchPanel['name_panel'], "id", $from_id);
                    \SenXify\Services\Panels\PanelSetup::outtypepanel($rxSwitchPanel['type'], $textbotlang['Admin']['Back-menu']);
                } else {
                    \SenXify\Telegram\Navigation\Steps::step('home', $from_id);
                    \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['users']['selectoption'], $adminPanelsMenu, 'HTML');
                }
            } else {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, \SenXify\Services\Panels\PanelSetup::rxAddPanelCategoryMessage($rxSwitchCategory), \SenXify\Services\Panels\PanelSetup::rxSwitchTypeKeyboard($rxSwitchCategory), 'HTML');
            }
            break;
        case 2:
            $newType = $dataget[1];
            \SenXify\Telegram\Conversation\ConversationData::savedata("save", "new_type", $newType);
            if ($newType == "Manualsale") {
                \SenXify\Telegram\Conversation\ConversationData::savedata("save", "url_panel", "null");
                \SenXify\Admin\Telegram\Support\CoreFunctionsHelpers::rxAdminClearPanelCredentials();
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['getlimitedpanel'], $backadmin, 'HTML');
                \SenXify\Telegram\Navigation\Steps::step('switchtype_confirm', $from_id);
            } else {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, \SenXify\Services\Panels\PanelSetup::rxPanelUrlPrompt($newType), $backadmin, 'HTML');
                \SenXify\Telegram\Navigation\Steps::step('switchtype_link_panel', $from_id);
            }
            break;
        case 3:
            if (!isset($update['message']) && empty($text)) { return; }
            $rxPanelUrlInput = \SenXify\Admin\Telegram\Support\CoreFunctionsHelpers::rxAdminPanelUrlInput($text, $user, 'new_type');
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
            if ($userdata['new_type'] == "guard") {
                \SenXify\Admin\Telegram\Support\CoreFunctionsHelpers::rxAdminClearPanelCredentials();
                $guardVersionKb = json_encode([
                    'inline_keyboard' => [
                        [['text' => 'v1', 'callback_data' => 'switchguardversion#v1']],
                        [['text' => 'v2', 'callback_data' => 'switchguardversion#v2']],
                    ],
                ]);
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['guard']['getversion'] ?? '🛡 نسخه پنل Guard را انتخاب کنید:', $guardVersionKb, 'HTML');
                \SenXify\Telegram\Navigation\Steps::step('switchtype_guard_version', $from_id);
            } elseif ($userdata['new_type'] == "WGDashboard") {
                \SenXify\Telegram\Conversation\ConversationData::savedata("save", "username", "null");
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "📌 توکن را ارسال نمایید", $backadmin, 'HTML');
                \SenXify\Telegram\Navigation\Steps::step('switchtype_password_panel', $from_id);
            } elseif ($userdata['new_type'] == "remnawave") {
                \SenXify\Admin\Telegram\Support\CoreFunctionsHelpers::rxAdminClearPanelCredentials();
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "📌 توکن ثابت API رمن‌ویو را ارسال نمایید.
(از مسیر API Tokens در داشبورد ادمین رمن‌ویو بسازید)", $backadmin, 'HTML');
                \SenXify\Telegram\Navigation\Steps::step('switchtype_remna_token', $from_id);
            } elseif ($userdata['new_type'] == "rebecca") {
                \SenXify\Admin\Telegram\Support\CoreFunctionsHelpers::rxAdminClearPanelCredentials();
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "🔑 لطفاً API Key پنل Rebecca را ارسال کنید.", $backadmin, 'HTML');
                \SenXify\Telegram\Navigation\Steps::step('switchtype_rebecca_api_key', $from_id);
            } elseif ($userdata['new_type'] == "jovadpanel") {
                \SenXify\Admin\Telegram\Support\CoreFunctionsHelpers::rxAdminClearPanelCredentials();
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "🔑 لطفاً API Key فروشندگی پنل JovadPanel را ارسال کنید.", $backadmin, 'HTML');
                \SenXify\Telegram\Navigation\Steps::step('switchtype_jovad_api_key', $from_id);
            } elseif ($userdata['new_type'] == "pasarguard" || $userdata['new_type'] == "pasargard") {
                \SenXify\Telegram\Conversation\ConversationData::savedata("save", "new_type", "pasarguard");
                $switchPasarguardAuthKb = json_encode([
                    'inline_keyboard' => [
                        [['text' => '👤 نام کاربری / رمز عبور', 'callback_data' => 'switchpasarguardauth#password']],
                        [['text' => '🔑 API Key', 'callback_data' => 'switchpasarguardauth#api_key']],
                    ],
                ]);
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "🔐 روش احراز هویت پنل PasarGuard را انتخاب کنید:", $switchPasarguardAuthKb, 'HTML');
                \SenXify\Telegram\Navigation\Steps::step('switchtype_pasarguard_auth_method', $from_id);
            } elseif ($userdata['new_type'] == "x-ui_single") {
                $xuiModeKb = json_encode([
                    'inline_keyboard' => [
                        [['text' => $textbotlang['Admin']['managepanel']['xuimodelegacy'], 'callback_data' => 'switchxuimode#legacy']],
                        [['text' => $textbotlang['Admin']['managepanel']['xuimodetoken'], 'callback_data' => 'switchxuimode#token']],
                    ],
                ]);
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['getxuimode'], $xuiModeKb, 'HTML');
                \SenXify\Telegram\Navigation\Steps::step('switchtype_xui_api_mode', $from_id);
            } else {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['usernameset'], $backadmin, 'HTML');
                \SenXify\Telegram\Navigation\Steps::step('switchtype_username_panel', $from_id);
            }
            break;
        case 4:
            $xuiMode = $dataget[1];
            \SenXify\Telegram\Conversation\ConversationData::savedata("save", "xui_api_mode", $xuiMode);
            if ($xuiMode === 'token') {
                \SenXify\Admin\Telegram\Support\CoreFunctionsHelpers::rxAdminClearPanelCredentials();
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['getxuiapitoken'], $backadmin, 'HTML');
                \SenXify\Telegram\Navigation\Steps::step('switchtype_xui_token', $from_id);
            } else {
                \SenXify\Telegram\Conversation\ConversationData::savedata("save", "xui_api_token", "null");
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['usernameset'], $backadmin, 'HTML');
                \SenXify\Telegram\Navigation\Steps::step('switchtype_username_panel', $from_id);
            }
            break;
        case 5:
            if (!isset($update['message']) && empty($text)) { return; }
            $xuiApiToken = trim($text);
            if ($xuiApiToken === '') {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['invalidxuiapitoken'], $backadmin, 'HTML');
                return;
            }
            \SenXify\Telegram\Conversation\ConversationData::savedata("save", "xui_api_token", $xuiApiToken);
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['getlimitedpanel'], $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('switchtype_confirm', $from_id);
            break;
        case 6:
            if (!isset($update['message']) && empty($text)) { return; }
            \SenXify\Telegram\Conversation\ConversationData::savedata("save", "remna_api_token", trim($text));
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['getlimitedpanel'], $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('switchtype_confirm', $from_id);
            break;
        case 7:
            if (!isset($update['message']) && empty($text)) { return; }
            \SenXify\Telegram\Conversation\ConversationData::savedata("save", "username", $text);
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['getpassword'], $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('switchtype_password_panel', $from_id);
            break;
        case 8:
            if (!isset($update['message']) && empty($text)) { return; }
            \SenXify\Telegram\Conversation\ConversationData::savedata("save", "password", $text);
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['getlimitedpanel'], $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('switchtype_confirm', $from_id);
            break;
        case 9:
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
            \SenXify\Telegram\Navigation\Steps::step('switchtype_guard_api_key', $from_id);
            break;
        case 10:
            if (!isset($update['message']) && empty($text)) { return; }
            $apiKey = trim($text);
            if ($apiKey === '') {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['invalidapikey'], $backadmin, 'HTML');
                return;
            }
            \SenXify\Telegram\Conversation\ConversationData::savedata("save", "api_key", $apiKey);
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['getlimitedpanel'], $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('switchtype_confirm', $from_id);
            break;
        case 11:
            if (!isset($update['message']) && empty($text)) { return; }
            $apiKey = trim($text);
            if ($apiKey === '') {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['invalidapikey'], $backadmin, 'HTML');
                return;
            }
            \SenXify\Telegram\Conversation\ConversationData::savedata("save", "api_key", $apiKey);
            \SenXify\Telegram\Conversation\ConversationData::savedata("save", "rebecca_service_id", "auto");
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['getlimitedpanel'], $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('switchtype_confirm', $from_id);
            break;
        case 12:
            if (!isset($update['message']) && empty($text)) { return; }
            $apiKey = trim($text);
            if ($apiKey === '') {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['invalidapikey'], $backadmin, 'HTML');
                return;
            }
            \SenXify\Telegram\Conversation\ConversationData::savedata("save", "api_key", $apiKey);
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['getlimitedpanel'], $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('switchtype_confirm', $from_id);
            break;
        case 13:
            $pasarguardAuthMethod = $dataget[1];
            \SenXify\Telegram\Conversation\ConversationData::savedata("save", "pasarguard_auth_mode", $pasarguardAuthMethod);
            if ($pasarguardAuthMethod === 'password') {
                \SenXify\Telegram\Conversation\ConversationData::savedata("save", "api_key", "null");
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['usernameset'], $backadmin, 'HTML');
                \SenXify\Telegram\Navigation\Steps::step('switchtype_pasarguard_username', $from_id);
            } else {
                \SenXify\Admin\Telegram\Support\CoreFunctionsHelpers::rxAdminClearPanelCredentials();
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "🔑 لطفاً API Key پنل PasarGuard را ارسال کنید.", $backadmin, 'HTML');
                \SenXify\Telegram\Navigation\Steps::step('switchtype_pasarguard_api_key', $from_id);
            }
            break;
        case 14:
            if (!isset($update['message']) && empty($text)) { return; }
            $pasarguardUsername = trim((string) $text);
            if ($pasarguardUsername === '') {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['usernameset'], $backadmin, 'HTML');
                return;
            }
            \SenXify\Telegram\Conversation\ConversationData::savedata("save", "username", $pasarguardUsername);
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['getpassword'], $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('switchtype_pasarguard_password', $from_id);
            break;
        case 15:
            if (!isset($update['message']) && empty($text)) { return; }
            $pasarguardPassword = trim((string) $text);
            if ($pasarguardPassword === '') {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['getpassword'], $backadmin, 'HTML');
                return;
            }
            $userdata = json_decode($user['Processing_value'], true);
            $pasarguardBaseUrl = rtrim((string) ($userdata['url_panel'] ?? ''), '/');
            $pasarguardUsernameForTest = (string) ($userdata['username'] ?? '');
            $connectionResult = \SenXify\Services\Panels\Drivers\PasarGuard::pasarguardTestConnectionUserPass($pasarguardBaseUrl, $pasarguardUsernameForTest, $pasarguardPassword);
            if (empty($connectionResult['status'])) {
                $errorMessage = $connectionResult['msg'] ?? $textbotlang['Admin']['managepanel']['getpassword'];
                $feedback = "❌ اتصال به پاسارگارد ناموفق بود:\n{$errorMessage}\n\n📌 لطفاً نام کاربری و رمز عبور را بررسی کرده و رمز عبور را مجدداً ارسال کنید.";
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $feedback, $backadmin, 'HTML');
                \SenXify\Telegram\Navigation\Steps::step('switchtype_pasarguard_password', $from_id);
                return;
            }
            \SenXify\Telegram\Conversation\ConversationData::savedata("save", "password", $pasarguardPassword);
            \SenXify\Telegram\Conversation\ConversationData::savedata("save", "url_panel", $pasarguardBaseUrl);
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "✅ اتصال به پاسارگارد برقرار شد.\n\n" . $textbotlang['Admin']['managepanel']['getlimitedpanel'], $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('switchtype_confirm', $from_id);
            break;
        case 16:
            if (!isset($update['message']) && empty($text)) { return; }
            $apiKey = trim($text);
            if ($apiKey === '') {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['invalidapikey'], $backadmin, 'HTML');
                return;
            }
            $userdata = json_decode($user['Processing_value'], true);
            $pasarguardBaseUrl = rtrim((string) ($userdata['url_panel'] ?? ''), '/');
            $connectionResult = \SenXify\Services\Panels\Drivers\PasarGuard::pasarguardTestConnection($pasarguardBaseUrl, $apiKey);
            if ($connectionResult['status'] === false) {
                $errorMessage = $connectionResult['msg'] ?? $textbotlang['Admin']['managepanel']['invalidapikey'];
                $feedback = "❌ اتصال به پاسارگارد ناموفق بود:\n{$errorMessage}\n\n📌 لطفاً API Key را بررسی کرده و مجدداً ارسال کنید.";
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $feedback, $backadmin, 'HTML');
                \SenXify\Telegram\Navigation\Steps::step('switchtype_pasarguard_api_key', $from_id);
                return;
            }
            \SenXify\Telegram\Conversation\ConversationData::savedata("save", "api_key", $apiKey);
            \SenXify\Telegram\Conversation\ConversationData::savedata("save", "url_panel", $pasarguardBaseUrl);
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "✅ اتصال به پاسارگارد برقرار شد.\n\n" . $textbotlang['Admin']['managepanel']['getlimitedpanel'], $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('switchtype_confirm', $from_id);
            break;
        }

        return true;
    }
}
