<?php

namespace SenXify\Admin\Telegram\Handlers;

use PDO;
use PDOException;

/**
 * Handler stage. Inherited by value: $CartManage, $adminAction, $adminExecution, $admin_ids, $adminrulecheck, $backadmin, $callback_query_id, $datain, $from_id, $helpedit, $json_list_helpkey, $keyboardadmin, $message_id, $pdo, $photo, $photoid, $setting, $setting_panel, $text, $textbotlang, $update, $video, $videoid.
 * Inherited or exported by reference: $user.
 * Returns true to continue the request pipeline, anything else stops it.
 */
final class WorkerSettingsAndCatalogControls
{
    public static function handle(
        $CartManage,
        $adminAction,
        $adminExecution,
        $admin_ids,
        $adminrulecheck,
        $backadmin,
        $callback_query_id,
        $datain,
        $from_id,
        $helpedit,
        $json_list_helpkey,
        $keyboardadmin,
        $message_id,
        $pdo,
        $photo,
        $photoid,
        $setting,
        $setting_panel,
        $text,
        $textbotlang,
        $update,
        &$user,
        $video,
        $videoid
    ) {
        if (!isset($adminExecution) || !$adminExecution instanceof \SenXify\Admin\Security\TelegramAccess) {
            return;
        }

        switch ($adminAction) {
        case 1:
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['cronjob']['setdayremove'] . $setting['removedayc'] . "روز", $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step("getdaycron", $from_id);
            break;
        case 2:
            if (!isset($update['message']) && empty($text)) { return; }
            if (!ctype_digit($text)) {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['agent']['invalidvlue'], $backadmin, 'HTML');
                return;
            }
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['cronjob']['changeddata'], $setting_panel, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step("home", $from_id);
            \SenXify\Core\Database\Db::update("setting", "removedayc", $text);
            break;
        case 3:
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['Help']['SelectName'], $json_list_helpkey, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step("getnameforedite", $from_id);
            break;
        case 4:
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['users']['selectoption'], $helpedit, 'HTML');
            \SenXify\Core\Database\Db::update("user", "Processing_value", $text, "id", $from_id);
            \SenXify\Telegram\Navigation\Steps::step("help_edit", $from_id);
            break;
        case 5:
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "نام جدید آموزش را ارسال کنید", $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('changenamehelp', $from_id);
            break;
        case 6:
            if (!isset($update['message']) && empty($text)) { return; }
            if (strlen($text) >= 150) {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "❌ نام آموزش باید کمتر از 150 کاراکتر باشد", null, 'HTML');
                return;
            }
            try {
                $rxHelpStmt = $pdo->prepare("SELECT id FROM help WHERE name_os = ? ORDER BY id LIMIT 1");
                $rxHelpStmt->execute([(string) $user['Processing_value']]);
                $rxHelpId = $rxHelpStmt->fetchColumn();
                if ($rxHelpId === false) {
                    \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "❌ آموزش انتخاب‌شده یافت نشد. لطفاً دوباره آموزش را انتخاب کنید.", $backadmin, 'HTML');
                    return;
                }
                $rxHelpDupStmt = $pdo->prepare("SELECT 1 FROM help WHERE name_os = ? AND id <> ? LIMIT 1");
                $rxHelpDupStmt->execute([$text, $rxHelpId]);
                if ($rxHelpDupStmt->fetchColumn() !== false) {
                    \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "❌ آموزشی با این نام قبلاً ثبت شده است. نام دیگری ارسال کنید.", $backadmin, 'HTML');
                    return;
                }
                $rxHelpRenameStmt = $pdo->prepare("UPDATE help SET name_os = ? WHERE id = ?");
                $rxHelpRenameStmt->execute([$text, $rxHelpId]);
            } catch (PDOException $e) {
                error_log('help rename failed: ' . $e->getMessage());
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "❌ بروزرسانی نام آموزش ناموفق بود. دوباره تلاش کنید.", $backadmin, 'HTML');
                return;
            }
            \SenXify\Core\Database\SelectCache::clearSelectCache('help');
            \SenXify\Core\Database\Db::update("user", "Processing_value", $text, "id", $from_id);
            $user['Processing_value'] = $text;
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "✅ نام آموزش بروزرسانی شد", $helpedit, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('help_edit', $from_id);
            break;
        case 7:
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "دسته بندی جدید خود را ارسال کنید", $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('changecategoryhelp', $from_id);
            break;
        case 8:
            if (!isset($update['message']) && empty($text)) { return; }
            if (strlen($text) >= 150) {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "❌ نام آموزش باید کمتر از 150 کاراکتر باشد", null, 'HTML');
                return;
            }
            if (!self::saveHelpEdit($pdo, 'category = ?', [$text], $user, $from_id, $backadmin, $json_list_helpkey)) {
                return;
            }
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "✅ نام دسته آموزش بروزرسانی شد", $helpedit, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('help_edit', $from_id);
            break;
        case 9:
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "توضیحات جدید را ارسال کنید", $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('changedeshelp', $from_id);
            break;
        case 10:
            if (!isset($update['message']) && empty($text)) { return; }
            if (!self::saveHelpEdit($pdo, 'Description_os = ?', [$text], $user, $from_id, $backadmin, $json_list_helpkey)) {
                return;
            }
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "✅ توضیحات  آموزش بروزرسانی شد", $helpedit, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('help_edit', $from_id);
            break;
        case 11:
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "تصویر یا فیلم جدید را ارسال کنید", $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('changemedia', $from_id);
            break;
        case 12:
            if (!isset($update['message']) && empty($text)) { return; }
            if ($photo && !empty($photoid)) {
                $media = [$photoid, 'photo'];
            } elseif ($video && !empty($videoid)) {
                $media = [$videoid, 'video'];
            } else {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "❌ لطفاً یک تصویر یا ویدیو برای آموزش ارسال کنید.", $backadmin, 'HTML');
                return;
            }
            if (!self::saveHelpEdit($pdo, 'Media_os = ?, type_Media_os = ?', $media, $user, $from_id, $backadmin, $json_list_helpkey)) {
                return;
            }
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "✅ رسانهٔ آموزش به‌روزرسانی شد.", $helpedit, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('help_edit', $from_id);
            break;
        case 13:
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "📌 متن دکمه لینک دانلود برنامه را ارسال کنید", $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('changeapptitlehelp', $from_id);
            break;
        case 14:
            if (!isset($update['message']) && empty($text)) { return; }
            if (strlen($text) > 200) {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "📌 نام باید کمتر از ۲۰۰ کاراکتر باشد.", $backadmin, 'HTML');
                return;
            }
            if (!self::saveHelpEdit($pdo, 'app_title = ?', [$text], $user, $from_id, $backadmin, $json_list_helpkey)) {
                return;
            }
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "📌 لینک دانلود اپ را ارسال نمایید", $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('changeapplinkhelp', $from_id);
            break;
        case 15:
            if (!isset($update['message']) && empty($text)) { return; }
            if (!filter_var($text, FILTER_VALIDATE_URL)) {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['Invalid-domain'], $backadmin, 'HTML');
                return;
            }
            if (!self::saveHelpEdit($pdo, 'app_link = ?', [$text], $user, $from_id, $backadmin, $json_list_helpkey)) {
                return;
            }
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "✅ لینک برنامه با موفقیت بروزرسانی گردید.", $helpedit, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('help_edit', $from_id);
            break;
        case 16:
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "برای تمامی کاربران غیرفعال گردید یا کاربران جدید؟
    کاربران جدید 0
    همه کاربران 1
    2 کاربران بجز نمایندگان", null, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('showcardallusers', $from_id);
            break;
        case 17:
            if (!ctype_digit($text)) {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['agent']['invalidvlue'], $backadmin, 'HTML');
                return;
            }
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['SettingnowPayment']['disableshowcardstatus'], null, 'HTML');
            if (intval($text) == "1") {
                \SenXify\Core\Database\Db::update("user", "cardpayment", "0");
                \SenXify\Core\Database\Db::update("setting", "showcard", "0");
            } elseif (intval($text) == 2) {
                \SenXify\Core\Database\Db::update("user", "cardpayment", "0", "agent", "f");
                \SenXify\Core\Database\Db::update("setting", "showcard", "0");
            } else {
                \SenXify\Core\Database\Db::update("setting", "showcard", "0");
            }
            \SenXify\Telegram\Navigation\Steps::step('home', $from_id);
            if (isset($CartManage)) {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['Back-menu'] ?? 'بازگشت', $CartManage, 'HTML');
            }
            break;
        case 18:
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['SettingnowPayment']['activeshowcardstatus'], null, 'HTML');
            \SenXify\Core\Database\Db::update("user", "cardpayment", "1");
            \SenXify\Core\Database\Db::update("setting", "showcard", "1");
            break;
        case 19:
            $rxReservationAnswer = function ($message = '', $alert = false) use ($callback_query_id) {
                if (!empty($callback_query_id)) {
                    telegram('answerCallbackQuery', array_filter([
                        'callback_query_id' => $callback_query_id,
                        'text' => $message !== '' ? strip_tags($message) : null,
                        'show_alert' => $alert ?: null,
                    ], function ($value) {
                        return $value !== null;
                    }));
                }
            };
            if (!in_array($from_id, $admin_ids) || ($adminrulecheck['rule'] ?? '') != "administrator") {
                $rxReservationAnswer('⛔️', true);
                return;
            }
            $rxReservationParsed = \SenXify\Services\Renewal\Reservations::rxReservationAdminParse($datain);
            $rxReservationPanel = is_array($rxReservationParsed) ? \SenXify\Core\Database\Db::select("marzban_panel", "*", "code_panel", $rxReservationParsed['code'], "select") : false;
            if (!is_array($rxReservationParsed) || !is_array($rxReservationPanel) || ($rxReservationPanel['type'] ?? '') === 'Manualsale') {
                $rxReservationAnswer(\SenXify\Services\Renewal\RenewalText::rxRenewalText('admin_outdated'), true);
                return;
            }
            $rxReservationState = $rxReservationParsed['state'];
            $rxReservationAction = $rxReservationParsed['action'];
            if ($rxReservationAction === 'p') {
                $rxReservationState['selected'] = true;
            } elseif (empty($rxReservationState['selected']) && !in_array($rxReservationAction, ['x', 'b'], true)) {
                $rxReservationAnswer(\SenXify\Services\Renewal\RenewalText::rxRenewalText('admin_outdated'), true);
                return;
            }
            if ($rxReservationAction === 'x') {
                $rxReservationAnswer();
                return;
            }
            if ($rxReservationAction === 'b') {
                $rxReservationAnswer(\SenXify\Services\Renewal\RenewalText::rxRenewalText('admin_cancelled'));
                Editmessagetext($from_id, $message_id, \SenXify\Services\Renewal\RenewalText::rxRenewalText('admin_cancelled'), json_encode(['inline_keyboard' => []]));
                \SenXify\Core\Database\Db::update("user", "Processing_value", $rxReservationPanel['name_panel'], "id", $from_id);
                \SenXify\Telegram\Navigation\Steps::step('PanelMenu', $from_id);
                \SenXify\Services\Panels\PanelSetup::outtypepanel($rxReservationPanel['type'], $textbotlang['Admin']['Back-menu']);
                return;
            }
            $rxReservationDateOn = (((int) $rxReservationState['mask'] >> 2) & 1) === 1;
            if ($rxReservationAction === 'e' || ($rxReservationAction === 'c' && $rxReservationParsed['arg'] === 2 && !$rxReservationDateOn)) {
                $rxReservationAnswer();
                $rxReservationState['mask'] = ((int) $rxReservationState['mask'] | 4) & 7;
                \SenXify\Core\Database\Db::update("user", "Processing_value", $rxReservationPanel['name_panel'], "id", $from_id);
                \SenXify\Telegram\Navigation\Steps::step(\SenXify\Services\Renewal\Reservations::rxReservationAdminStepEncode((string) $rxReservationPanel['code_panel'], $rxReservationState), $from_id);
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, \SenXify\Services\Renewal\RenewalText::rxRenewalText('admin_date_prompt', ['tz' => date_default_timezone_get()]), $backadmin ?? null, 'HTML');
                return;
            }
            if ($rxReservationAction === 's') {
                $rxReservationError = \SenXify\Services\Renewal\Reservations::rxReservationAdminValidate($rxReservationState, time());
                if ($rxReservationError !== null) {
                    $rxReservationAnswer($rxReservationError, true);
                    $rxReservationAdminView = \SenXify\Services\Renewal\Reservations::rxReservationAdminView($rxReservationPanel, $rxReservationState, $rxReservationError);
                    Editmessagetext($from_id, $message_id, $rxReservationAdminView['text'], $rxReservationAdminView['keyboard'], 'HTML');
                    return;
                }
                \SenXify\Services\Renewal\ReservationStore::ensureSchema($pdo);
                \SenXify\Core\Database\Db::update("marzban_panel", "reservation_settings", \SenXify\Services\Renewal\ReservationCriteria::reservationSettingsJson(\SenXify\Services\Renewal\Reservations::rxReservationAdminSettingsFromState($rxReservationState)), "code_panel", $rxReservationPanel['code_panel']);
                \SenXify\Core\Database\Db::update("marzban_panel", "Methodextend", 'رزرو اشتراک', "code_panel", $rxReservationPanel['code_panel']);
                $rxReservationAnswer(\SenXify\Services\Renewal\RenewalText::rxRenewalText('admin_saved'));
                Editmessagetext($from_id, $message_id, \SenXify\Services\Renewal\RenewalText::rxRenewalText('admin_saved') . "\n" . \SenXify\Services\Renewal\RenewalText::rxRenewalText('admin_summary', ['text' => \SenXify\Services\Renewal\Reservations::rxReservationActivationText(\SenXify\Services\Renewal\Reservations::rxReservationAdminSettingsFromState($rxReservationState)['conditions'], $rxReservationState['at'])]), json_encode(['inline_keyboard' => []]));
                \SenXify\Core\Database\Db::update("user", "Processing_value", $rxReservationPanel['name_panel'], "id", $from_id);
                \SenXify\Telegram\Navigation\Steps::step('PanelMenu', $from_id);
                \SenXify\Services\Panels\PanelSetup::outtypepanel($rxReservationPanel['type'], $textbotlang['Admin']['Algortimeextend']['SaveData']);
                return;
            }
            $rxReservationState = \SenXify\Services\Renewal\Reservations::rxReservationAdminApply($rxReservationState, $rxReservationAction, $rxReservationParsed['arg']);
            $rxReservationAnswer();
            $rxReservationAdminView = \SenXify\Services\Renewal\Reservations::rxReservationAdminView($rxReservationPanel, $rxReservationState);
            Editmessagetext($from_id, $message_id, $rxReservationAdminView['text'], $rxReservationAdminView['keyboard'], 'HTML');
            break;
        case 20:
            if (!isset($update['message']) && empty($text)) { return; }
            $rxReservationDraft = \SenXify\Services\Renewal\Reservations::rxReservationAdminStepDecode((string) $user['step']);
            $rxReservationPanel = is_array($rxReservationDraft) ? \SenXify\Core\Database\Db::select("marzban_panel", "*", "code_panel", $rxReservationDraft['code'], "select") : false;
            if (!in_array($from_id, $admin_ids) || ($adminrulecheck['rule'] ?? '') != "administrator" || !is_array($rxReservationDraft) || !is_array($rxReservationPanel)) {
                \SenXify\Telegram\Navigation\Steps::step('home', $from_id);
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, \SenXify\Services\Renewal\RenewalText::rxRenewalText('admin_outdated'), $keyboardadmin ?? null, 'HTML');
                return;
            }
            $rxReservationAt = \SenXify\Services\Renewal\ReservationCriteria::reservationParseDate($text, time());
            if ($rxReservationAt === null) {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, \SenXify\Services\Renewal\RenewalText::rxRenewalText('admin_date_invalid'), null, 'HTML');
                return;
            }
            $rxReservationState = $rxReservationDraft['state'];
            $rxReservationState['selected'] = true;
            $rxReservationState['mask'] = ((int) $rxReservationState['mask'] | 4) & 7;
            $rxReservationState['at'] = $rxReservationAt;
            \SenXify\Telegram\Navigation\Steps::step('PanelMenu', $from_id);
            $rxReservationAdminView = \SenXify\Services\Renewal\Reservations::rxReservationAdminView($rxReservationPanel, $rxReservationState, \SenXify\Services\Renewal\RenewalText::rxRenewalText('admin_date_saved', ['date' => \SenXify\Services\Renewal\RenewalText::rxRenewalFormatExpire($rxReservationAt)]));
            sendmessage($from_id, $rxReservationAdminView['text'], $rxReservationAdminView['keyboard'], 'HTML');
            break;
        }

        return true;
    }

    private static function saveHelpEdit(PDO $pdo, string $assignments, array $values, array $user, $adminId, $backKeyboard, $helpList): bool
    {
        $name = (string) ($user['Processing_value'] ?? '');
        try {
            if ($name !== '') {
                $stmt = $pdo->prepare("UPDATE help SET {$assignments} WHERE name_os = ?");
                $stmt->execute([...$values, $name]);
                if ($stmt->rowCount() > 0) {
                    \SenXify\Core\Database\SelectCache::clearSelectCache('help');
                    return true;
                }
                // MySQL can report zero affected rows when the submitted value is unchanged.
                $exists = $pdo->prepare('SELECT 1 FROM help WHERE name_os = ? LIMIT 1');
                $exists->execute([$name]);
                if ($exists->fetchColumn() !== false) {
                    return true;
                }
            }
        } catch (PDOException $e) {
            error_log('[admin help edit] ' . $e->getMessage());
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($adminId, "❌ ذخیرهٔ تغییرات آموزش ممکن نشد. لطفاً دوباره تلاش کنید.", $backKeyboard, 'HTML');
            return false;
        }

        \SenXify\Telegram\Navigation\Steps::step('getnameforedite', $adminId);
        \SenXify\Telegram\Support\Replies::nm_adminInstantReply($adminId, "❌ آموزش انتخاب‌شده پیدا نشد. لطفاً دوباره یک آموزش انتخاب کنید.", $helpList, 'HTML');
        return false;
    }
}
