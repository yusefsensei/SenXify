<?php

namespace SenXify\Admin\Telegram\Handlers;

/**
 * Handler stage. Inherited by value: $adminAction, $adminExecution, $backadmin, $from_id, $optionX_ui_single, $textbotlang, $update, $user.
 * Inherited or exported by reference: $baseUrl, $text.
 * Returns true to continue the request pipeline, anything else stops it.
 */
final class InboundAndProviderAccess
{
    public static function handle(
        $adminAction,
        $adminExecution,
        $backadmin,
        &$baseUrl,
        $from_id,
        $optionX_ui_single,
        &$text,
        $textbotlang,
        $update,
        $user
    ) {
        if (!isset($adminExecution) || !$adminExecution instanceof \SenXify\Admin\Security\TelegramAccess) {
            return;
        }

        switch ($adminAction) {
        case 1:
            $typepanelInboundPrompt = \SenXify\Core\Database\Db::select("marzban_panel", "*", "name_panel", $user['Processing_value'], "select");
            if (is_array($typepanelInboundPrompt) && ($typepanelInboundPrompt['type'] ?? '') === 'x-ui_single' && \SenXify\Services\Panels\Drivers\XuiSingle::xui_panel_uses_token($typepanelInboundPrompt)) {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "📌 نام کاربری (ایمیل) یک کلاینت نمونه که همین الان روی پنل ساخته شده را ارسال کنید تا ربات شناسه اینباند(های) همان کلاینت را خودکار تشخیص داده و ذخیره کند.", $backadmin, 'HTML');
            } else {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "📌 شناسه اینباندی که می خواهید کانفیگ ازآن ساخته شود راارسال نمایید.  شناسه اینباند یک عدد چند رقمی است که در پنل  در صفحه اینباند ها ستون id  نوشته شده است

⚠️ در صورتی که پنل wgdashboard هستید باید نام کانفیگ را ارسال نمایید", $backadmin, 'HTML');
            }
            \SenXify\Telegram\Navigation\Steps::step('getinboundiid', $from_id);
            break;
        case 2:
            if (!isset($update['message']) && empty($text)) { return; }
            $inboundInputRaw = trim($text);
            $typepanelInbound = \SenXify\Core\Database\Db::select("marzban_panel", "*", "name_panel", $user['Processing_value'], "select");
            if (is_array($typepanelInbound) && ($typepanelInbound['type'] ?? '') === 'x-ui_single' && \SenXify\Services\Panels\Drivers\XuiSingle::xui_panel_uses_token($typepanelInbound)) {
                $sampleClient = \SenXify\Services\Panels\Drivers\XuiSingle::xui_get_full_client($typepanelInbound, $inboundInputRaw);
                if (empty($sampleClient['status']) || empty($sampleClient['inboundIds'])) {
                    \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "❌ کلاینتی با این نام کاربری روی پنل پیدا نشد یا به هیچ اینباندی متصل نیست. نام کاربری صحیح یک کلاینت موجود روی پنل را ارسال کنید.", $backadmin, 'HTML');
                    return;
                }
                $detectedIds = array_map('intval', $sampleClient['inboundIds']);
                $text = implode(',', $detectedIds);
                $xsyncRead = \SenXify\Services\Panels\XuiInboundSync::xsync_fetch_client($typepanelInbound, $inboundInputRaw);
                if (!empty($xsyncRead['ok']) && !empty($xsyncRead['ids'])) {
                    \SenXify\Services\Panels\XuiInboundSync::xsync_enable_panel($typepanelInbound['name_panel'], $inboundInputRaw, $xsyncRead['ids'], $typepanelInbound['inboundid'] ?? '');
                }
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "✅ شناسه اینباند(های) [{$text}] از روی کلاینت «{$inboundInputRaw}» تشخیص داده و ذخیره شد", $optionX_ui_single, 'HTML');
                \SenXify\Core\Database\Db::update("marzban_panel", "inboundid", $text, "name_panel", $user['Processing_value']);
                \SenXify\Telegram\Navigation\Steps::step('PanelMenu', $from_id);
                return;
            }
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "✅ شناسه اینباند با موفقیت ذخیره گردید", $optionX_ui_single, 'HTML');
            \SenXify\Core\Database\Db::update("marzban_panel", "inboundid", $text, "name_panel", $user['Processing_value']);
            \SenXify\Telegram\Navigation\Steps::step('PanelMenu', $from_id);
            break;
        case 3:
            $panelName = \SenXify\Admin\Telegram\Support\GuardFunctionsHelpers::guardResolveUserPanelName($user);
            $typepanel = $panelName ? \SenXify\Core\Database\Db::select("marzban_panel", "*", "name_panel", $panelName, "select") : null;
            if (is_array($typepanel) && ($typepanel['type'] ?? null) == "rebecca") {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "🔑 لطفاً API Key جدید پنل Rebecca را ارسال کنید.", $backadmin, 'HTML');
                \SenXify\Telegram\Navigation\Steps::step('rebecca_edit_api_key', $from_id);
                return;
            }
            if (is_array($typepanel) && ($typepanel['type'] ?? null) == "jovadpanel") {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "🔑 لطفاً API Key جدید پنل JovadPanel را ارسال کنید.", $backadmin, 'HTML');
                \SenXify\Telegram\Navigation\Steps::step('jovad_edit_api_key', $from_id);
                return;
            }
            if (is_array($typepanel) && ($typepanel['type'] ?? null) == "pasarguard") {
                if (($typepanel['pasarguard_auth_mode'] ?? 'api_key') === 'password') {
                    \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "👤 لطفاً نام کاربری جدید پنل PasarGuard را ارسال کنید.", $backadmin, 'HTML');
                    \SenXify\Telegram\Navigation\Steps::step('pasarguard_edit_username', $from_id);
                    return;
                }
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "🔑 لطفاً API Key جدید پنل PasarGuard را ارسال کنید.", $backadmin, 'HTML');
                \SenXify\Telegram\Navigation\Steps::step('pasarguard_edit_api_key', $from_id);
                return;
            }
            if (!is_array($typepanel) || ($typepanel['type'] ?? null) != "guard") {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['invalidapikey'], $backadmin, 'HTML');
                return;
            }
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['guard']['request_api_key'], $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('guard_edit_api_key', $from_id);
            break;
        case 4:
            if (!isset($update['message']) && empty($text)) { return; }
            $panelName = \SenXify\Admin\Telegram\Support\GuardFunctionsHelpers::guardResolveUserPanelName($user);
            $typepanel = $panelName ? \SenXify\Core\Database\Db::select("marzban_panel", "*", "name_panel", $panelName, "select") : null;
            if (!is_array($typepanel) || ($typepanel['type'] ?? null) != "pasarguard") {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['invalidapikey'], $backadmin, 'HTML');
                return;
            }
            $apiKey = trim($text);
            if ($apiKey === '') {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['invalidapikey'], $backadmin, 'HTML');
                return;
            }
            $baseUrl = rtrim((string) ($typepanel['url_panel'] ?? ''), '/');
            $currentKey = trim((string) ($typepanel['api_key'] ?? ''));
            if ($currentKey !== '' && hash_equals($currentKey, $apiKey)) {
                $sameKeyMessage = "ℹ️ کلید جدید با کلید قبلی یکسان است. تغییری انجام نشد.";
                $testResult = \SenXify\Services\Panels\Drivers\PasarGuard::pasarguardTestConnection($baseUrl, $apiKey);
                if ($testResult['status'] === false) {
                    $sameKeyMessage .= "\n❌ " . ($testResult['msg'] ?? 'اتصال ناموفق بود');
                } else {
                    $sameKeyMessage .= "\n✅ اتصال برقرار است";
                }
                \SenXify\Services\Panels\PanelSetup::outtypepanel("pasarguard", $sameKeyMessage);
                \SenXify\Telegram\Navigation\Steps::step('PanelMenu', $from_id);
                return;
            }
            $testResult = \SenXify\Services\Panels\Drivers\PasarGuard::pasarguardTestConnection($baseUrl, $apiKey);
            if ($testResult['status'] === false) {
                $errorMessage = $testResult['msg'] ?? 'اتصال ناموفق بود';
                \SenXify\Services\Panels\PanelSetup::outtypepanel("pasarguard", "❌ کلید جدید ذخیره نشد، اتصال به PasarGuard ناموفق بود:\n{$errorMessage}");
                \SenXify\Telegram\Navigation\Steps::step('PanelMenu', $from_id);
                return;
            }
            \SenXify\Core\Database\Db::update("marzban_panel", "api_key", $apiKey, "name_panel", $typepanel['name_panel']);
            \SenXify\Services\Panels\PanelSetup::outtypepanel("pasarguard", "🔑 کلید PasarGuard با موفقیت ذخیره شد.\n✅ اتصال برقرار است");
            \SenXify\Telegram\Navigation\Steps::step('PanelMenu', $from_id);
            break;
        case 5:
            if (!isset($update['message']) && empty($text)) { return; }
            $panelName = \SenXify\Admin\Telegram\Support\GuardFunctionsHelpers::guardResolveUserPanelName($user);
            $typepanel = $panelName ? \SenXify\Core\Database\Db::select("marzban_panel", "*", "name_panel", $panelName, "select") : null;
            if (!is_array($typepanel) || ($typepanel['type'] ?? null) != "pasarguard") {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['invalidapikey'], $backadmin, 'HTML');
                return;
            }
            $newUsername = trim((string) $text);
            if ($newUsername === '') {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['usernameset'], $backadmin, 'HTML');
                return;
            }
            $editState = json_encode(['panel' => $panelName, 'pasarguard_edit_username_value' => $newUsername], JSON_UNESCAPED_UNICODE);
            \SenXify\Core\Database\Db::update("user", "Processing_value", $editState, "id", $from_id);
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "🔑 لطفاً رمز عبور جدید پنل PasarGuard را ارسال کنید.", $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('pasarguard_edit_password', $from_id);
            break;
        case 6:
            if (!isset($update['message']) && empty($text)) { return; }
            $panelName = \SenXify\Admin\Telegram\Support\GuardFunctionsHelpers::guardResolveUserPanelName($user);
            $typepanel = $panelName ? \SenXify\Core\Database\Db::select("marzban_panel", "*", "name_panel", $panelName, "select") : null;
            if (!is_array($typepanel) || ($typepanel['type'] ?? null) != "pasarguard") {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['invalidapikey'], $backadmin, 'HTML');
                return;
            }
            $newPassword = trim((string) $text);
            if ($newPassword === '') {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "🔑 لطفاً رمز عبور جدید پنل PasarGuard را ارسال کنید.", $backadmin, 'HTML');
                return;
            }
            $pendingData = json_decode($user['Processing_value'], true);
            $newUsername = is_array($pendingData) ? (string) ($pendingData['pasarguard_edit_username_value'] ?? '') : '';
            if ($newUsername === '') {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "❌ اطلاعات ویرایش منقضی شده است. لطفاً دوباره تلاش کنید.", $backadmin, 'HTML');
                \SenXify\Telegram\Navigation\Steps::step('PanelMenu', $from_id);
                return;
            }
            $baseUrl = rtrim((string) ($typepanel['url_panel'] ?? ''), '/');
            $testResult = \SenXify\Services\Panels\Drivers\PasarGuard::pasarguardTestConnectionUserPass($baseUrl, $newUsername, $newPassword);
            if (empty($testResult['status'])) {
                $errorMessage = $testResult['msg'] ?? 'اتصال ناموفق بود';
                \SenXify\Services\Panels\PanelSetup::outtypepanel("pasarguard", "❌ اطلاعات جدید ذخیره نشد، اتصال به PasarGuard ناموفق بود:\n{$errorMessage}");
                \SenXify\Telegram\Navigation\Steps::step('PanelMenu', $from_id);
                return;
            }
            if (method_exists(\SenXify\Services\Panels\Drivers\PasarGuard::class, 'pasarguardClearToken')) {
                \SenXify\Services\Panels\Drivers\PasarGuard::pasarguardClearToken($baseUrl, (string) ($typepanel['username_panel'] ?? ''));
            }
            \SenXify\Core\Database\Db::update("marzban_panel", "username_panel", $newUsername, "name_panel", $typepanel['name_panel']);
            \SenXify\Core\Database\Db::update("marzban_panel", "password_panel", $newPassword, "name_panel", $typepanel['name_panel']);
            \SenXify\Core\Database\Db::update("marzban_panel", "datelogin", null, "name_panel", $typepanel['name_panel']);
            \SenXify\Services\Panels\PanelSetup::outtypepanel("pasarguard", "🔑 نام کاربری و رمز عبور PasarGuard با موفقیت ذخیره شد.\n✅ اتصال برقرار است");
            \SenXify\Telegram\Navigation\Steps::step('PanelMenu', $from_id);
            break;
        case 7:
            if (!isset($update['message']) && empty($text)) { return; }
            $panelName = \SenXify\Admin\Telegram\Support\GuardFunctionsHelpers::guardResolveUserPanelName($user);
            $typepanel = $panelName ? \SenXify\Core\Database\Db::select("marzban_panel", "*", "name_panel", $panelName, "select") : null;
            if (!is_array($typepanel) || ($typepanel['type'] ?? null) != "rebecca") {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['invalidapikey'], $backadmin, 'HTML');
                return;
            }
            $apiKey = trim($text);
            if ($apiKey === '') {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['invalidapikey'], $backadmin, 'HTML');
                return;
            }
            $baseUrl = \SenXify\Services\Panels\Drivers\Rebecca::rebeccaGetBaseUrl($typepanel['url_panel'] ?? null);
            $currentKey = trim((string) ($typepanel['api_key'] ?? ''));
            if ($currentKey !== '' && hash_equals($currentKey, $apiKey)) {
                $sameKeyMessage = "ℹ️ کلید جدید با کلید قبلی یکسان است. تغییری انجام نشد.";
                $testResult = \SenXify\Services\Panels\Drivers\Rebecca::rebeccaTestConnection($baseUrl, $apiKey);
                if ($testResult['status'] === false) {
                    $sameKeyMessage .= "\n❌ " . ($testResult['msg'] ?? 'اتصال ناموفق بود');
                } else {
                    $sameKeyMessage .= "\n✅ اتصال برقرار است";
                }
                \SenXify\Services\Panels\PanelSetup::outtypepanel("rebecca", $sameKeyMessage);
                \SenXify\Telegram\Navigation\Steps::step('PanelMenu', $from_id);
                return;
            }
            $testResult = \SenXify\Services\Panels\Drivers\Rebecca::rebeccaTestConnection($baseUrl, $apiKey);
            if ($testResult['status'] === false) {
                $errorMessage = $testResult['msg'] ?? 'اتصال ناموفق بود';
                \SenXify\Services\Panels\PanelSetup::outtypepanel("rebecca", "❌ کلید جدید ذخیره نشد، اتصال به Rebecca ناموفق بود:\n{$errorMessage}");
                \SenXify\Telegram\Navigation\Steps::step('PanelMenu', $from_id);
                return;
            }
            \SenXify\Core\Database\Db::update("marzban_panel", "api_key", $apiKey, "name_panel", $typepanel['name_panel']);
            \SenXify\Services\Panels\PanelSetup::outtypepanel("rebecca", "🔑 کلید Rebecca با موفقیت ذخیره شد.\n✅ اتصال برقرار است");
            \SenXify\Telegram\Navigation\Steps::step('PanelMenu', $from_id);
            break;
        case 8:
            if (!isset($update['message']) && empty($text)) { return; }
            $panelName = \SenXify\Admin\Telegram\Support\GuardFunctionsHelpers::guardResolveUserPanelName($user);
            $typepanel = $panelName ? \SenXify\Core\Database\Db::select("marzban_panel", "*", "name_panel", $panelName, "select") : null;
            if (!is_array($typepanel) || ($typepanel['type'] ?? null) != "jovadpanel") {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['invalidapikey'], $backadmin, 'HTML');
                return;
            }
            $apiKey = trim($text);
            if ($apiKey === '') {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['invalidapikey'], $backadmin, 'HTML');
                return;
            }
            $baseUrl = \SenXify\Services\Panels\Drivers\JovadPanel::jovadpanelHostUrl($typepanel['url_panel'] ?? null);
            $currentKey = trim((string) ($typepanel['api_key'] ?? ''));
            if ($currentKey !== '' && hash_equals($currentKey, $apiKey)) {
                $sameKeyMessage = "ℹ️ کلید جدید با کلید قبلی یکسان است. تغییری انجام نشد.";
                $testResult = \SenXify\Services\Panels\Drivers\JovadPanel::jovadpanelTestConnection($baseUrl, $apiKey);
                if ($testResult['status'] === false) {
                    $sameKeyMessage .= "\n❌ " . ($testResult['msg'] ?? 'اتصال ناموفق بود');
                } else {
                    $sameKeyMessage .= "\n✅ اتصال برقرار است";
                }
                \SenXify\Services\Panels\PanelSetup::outtypepanel("jovadpanel", $sameKeyMessage);
                \SenXify\Telegram\Navigation\Steps::step('PanelMenu', $from_id);
                return;
            }
            $testResult = \SenXify\Services\Panels\Drivers\JovadPanel::jovadpanelTestConnection($baseUrl, $apiKey);
            if ($testResult['status'] === false) {
                $errorMessage = $testResult['msg'] ?? 'اتصال ناموفق بود';
                \SenXify\Services\Panels\PanelSetup::outtypepanel("jovadpanel", "❌ کلید جدید ذخیره نشد، اتصال به JovadPanel ناموفق بود:\n{$errorMessage}");
                \SenXify\Telegram\Navigation\Steps::step('PanelMenu', $from_id);
                return;
            }
            \SenXify\Core\Database\Db::update("marzban_panel", "api_key", $apiKey, "name_panel", $typepanel['name_panel']);
            \SenXify\Services\Panels\PanelSetup::outtypepanel("jovadpanel", "🔑 کلید JovadPanel با موفقیت ذخیره شد.\n✅ اتصال برقرار است");
            \SenXify\Telegram\Navigation\Steps::step('PanelMenu', $from_id);
            break;
        }

        return true;
    }
}
