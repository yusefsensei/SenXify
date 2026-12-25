<?php

namespace SenXify\Admin\Telegram\Handlers;

use PDO;
use RuntimeException;
use Throwable;

/**
 * Handler stage. Inherited by value: $CartManage, $SellDiscount, $adminAction, $adminExecution, $affiliates, $backadmin, $callback_query_id, $dataget, $datagetr, $datatextbot, $from_id, $json_list_marzban_panel, $json_list_product_list_admin, $keyboardadmin, $message_id, $optionMarzban, $paymentreports, $pdo, $photo, $photoid, $setting, $shopkeyboard, $text, $text_inline, $textbotlang, $update, $user, $username, $usernamebot.
 * Inherited or exported by reference: $code_product, $panel, $product, $stmt, $textcart, $values.
 * Returns true to continue the request pipeline, anything else stops it.
 */
final class DiscountsAndReferralConfiguration
{
    public static function handle(
        $CartManage,
        $SellDiscount,
        $adminAction,
        $adminExecution,
        $affiliates,
        $backadmin,
        $callback_query_id,
        &$code_product,
        $dataget,
        $datagetr,
        $datatextbot,
        $from_id,
        $json_list_marzban_panel,
        $json_list_product_list_admin,
        $keyboardadmin,
        $message_id,
        $optionMarzban,
        &$panel,
        $paymentreports,
        $pdo,
        $photo,
        $photoid,
        &$product,
        $setting,
        $shopkeyboard,
        &$stmt,
        $text,
        $text_inline,
        $textbotlang,
        &$textcart,
        $update,
        $user,
        $username,
        $usernamebot,
        &$values
    ) {
        if (!isset($adminExecution) || !$adminExecution instanceof \SenXify\Admin\Security\TelegramAccess) {
            return;
        }

        switch ($adminAction) {
        case 1:
            $discountbuytype = $dataget[1];
            rxRemoveMessageKeyboard($from_id, $message_id);
            \SenXify\Telegram\Conversation\ConversationData::savedata("save", "typediscount", $discountbuytype);
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "📌محدودیت استفاده برای یک کاربر را ارسال نمایید.", $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('getuseuser', $from_id);
            break;
        case 2:
            $userdata = json_decode($user['Processing_value'], true);
            $numberlimit = $userdata['limitDiscount'];
            if (intval($text) > intval($userdata['limitDiscount'])) {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "📌 تعداد استفاده برای یک کاربر باید کوچیک تر از محدودیت کل باشد", $backadmin, 'HTML');
                return;
            }
            \SenXify\Telegram\Navigation\Steps::step('getlocdiscount', $from_id);
            \SenXify\Telegram\Conversation\ConversationData::savedata("save", "useuser", $text);
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "📌 برای تنظیم  کد تخفیف مخصوص یک محصول ابتدا موقعیت محصول راانتخاب نمایید.
توجه : برای انتخاب تمام پنل ها کلمه<code>/all</code> را ارسال کنید", $json_list_marzban_panel, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('getlocdiscount', $from_id);
            break;
        case 3:
            if ($text == "/all") {
                $panel = ['code_panel' => "/all", 'name_panel' => '/all'];
            } else {
                $panel = method_exists(\SenXify\Telegram\Support\AdminInput::class, 'rx_resolvePanelFromInput') ? \SenXify\Telegram\Support\AdminInput::rx_resolvePanelFromInput($text, $pdo) : \SenXify\Core\Database\Db::select("marzban_panel", "*", "name_panel", $text, "select");
            }
            if ($panel == false || empty($panel))
                return;
            \SenXify\Telegram\Conversation\ConversationData::savedata("save", "code_panel", $panel['code_panel']);
            \SenXify\Telegram\Conversation\ConversationData::savedata("save", "name_panel", $panel['name_panel']);
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "📌  میخواهید کد تخفیف برای کدام محصول باشد. توجه داشتید درصورتی که میخواهید کد تخفیف برای تمامی محصولات باشد کلمه all را ارسال کنید", $json_list_product_list_admin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('getproductdiscount', $from_id);
            break;
        case 4:
            if ($text != "all") {
                $product = \SenXify\Core\Database\Db::select("product", "*", "name_product", $text, "select");
            } else {
                $product['code_product'] = "all";
            }
            if ($product == false) {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "❌ محصول انتخابی وجود ندارد", $keyboardadmin, 'HTML');
                return;
            }
            $userdata = json_decode($user['Processing_value'], true);
            $stmt = $pdo->prepare("INSERT INTO DiscountSell (codeDiscount, usedDiscount, price, limitDiscount, agent, usefirst, useuser, code_panel, code_product, time,type) VALUES (:codeDiscount, :usedDiscount, :price, :limitDiscount, :agent, :usefirst, :useuser, :code_panel, :code_product, :time,:type)");
            $values = "0";
            $values1 = "1";
            $code_product = "0";
            $stmt->bindParam(':codeDiscount', $userdata['code'], PDO::PARAM_STR);
            $stmt->bindParam(':usedDiscount', $values, PDO::PARAM_STR);
            $stmt->bindParam(':price', $userdata['price'], PDO::PARAM_STR);
            $stmt->bindParam(':limitDiscount', $userdata['limitDiscount'], PDO::PARAM_STR);
            $stmt->bindParam(':agent', $userdata['agent'], PDO::PARAM_STR);
            $stmt->bindParam(':usefirst', $userdata['usefirst'], PDO::PARAM_STR);
            $stmt->bindParam(':useuser', $userdata['useuser'], PDO::PARAM_STR);
            $stmt->bindParam(':code_panel', $userdata['code_panel'], PDO::PARAM_STR);
            $stmt->bindParam(':code_product', $product['code_product'], PDO::PARAM_STR);
            $stmt->bindParam(':time', $userdata['time'], PDO::PARAM_STR);
            $stmt->bindParam(':type', $userdata['typediscount'], PDO::PARAM_STR);
            $stmt->execute();
            $textdiscount = "
🎁 کد تخفیف شما با موفقیت ساخته شد.

📩 نام کد تخفیف: <code>{$userdata['code']}</code>
🧮 درصد کد تخفیف: {$userdata['price']}
🎛 پنل :  {$userdata['name_panel']}
📌  محصول : $text
♻️ نوع کاربری :‌ {$userdata['agent']}
🔴 محدودیت استفاده :‌ {$userdata['limitDiscount']}";
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textdiscount, $keyboardadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('home', $from_id);
            break;
        case 5:
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "🌐 ساخت و مدیریت کد تخفیف و کد هدیه از طریق ربات غیرفعال شده است.\n\nلطفاً برای ساخت یا مدیریت کدهای تخفیف و هدیه به پنل تحت وب مراجعه کنید.", $shopkeyboard, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('home', $from_id);
            break;
        case 6:
            if (!in_array($text, $SellDiscount)) {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['Discount']['NotCode'], null, 'HTML');
                return;
            }
            $stmt = $pdo->prepare("DELETE FROM Giftcodeconsumed WHERE code = :code");
            $stmt->bindParam(':code', $text, PDO::PARAM_STR);
            $stmt->execute();
            $stmt = $pdo->prepare("DELETE FROM DiscountSell WHERE codeDiscount = :codeDiscount");
            $stmt->bindParam(':codeDiscount', $text, PDO::PARAM_STR);
            $stmt->execute();
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['Discount']['RemovedCode'], $shopkeyboard, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('home', $from_id);
            break;
        case 7:
            $userdata = json_decode($user['Processing_value'], true);
            $panel = \SenXify\Core\Database\Db::select("marzban_panel", "*", "name_panel", $userdata['name_panel'], "select");
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['Inbound']['endInbound'], $optionMarzban, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('home', $from_id);
            return;
            break;
        case 8:
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['users']['affiliates']['setpercentage'], $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('setpercentage', $from_id);
            break;
        case 9:
            if (!isset($update['message']) && empty($text)) { return; }
            if (!ctype_digit($text) || (int) $text < 0 || (int) $text > 100) {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $datatextbot['dyn_affiliates_extra_invalid_percentage'] ?? "❌ درصد نامعتبر است. لطفاً عددی بین 0 تا 100 وارد کنید.", $backadmin, 'HTML');
                return;
            }
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['users']['affiliates']['changedpercentage'], $affiliates, 'HTML');
            \SenXify\Core\Database\Db::update("setting", "affiliatespercentage", $text);
            \SenXify\Telegram\Navigation\Steps::step('featnav_affiliates', $from_id);
            break;
        case 10:
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $datatextbot['dyn_affiliates_extra_banner_image_prompt'] ?? "🏞 عکس جدید بنر زیرمجموعه‌گیری را ارسال کنید.\n\nپس از دریافت عکس، متن بنر را نیز از شما می‌پرسیم.", $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('setbannerimage', $from_id);
            break;
        case 11:
            if (!isset($update['message']) && empty($text)) { return; }
            if (!$photo) {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['users']['affiliates']['invalidbanner'], $backadmin, 'HTML');
                return;
            }
            \SenXify\Core\Database\Db::update("affiliates", "id_media", $photoid);
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $datatextbot['dyn_affiliates_extra_banner_text_prompt'] ?? "📝 اکنون متن بنر زیرمجموعه‌گیری را ارسال کنید.\n\nمتغیرهای قابل استفاده:\n<code>{link}</code> لینک اختصاصی دعوت\n<code>{name}</code> نام کاربر\n<code>{code}</code> کد دعوت کاربر", $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('setbannertext', $from_id);
            break;
        case 12:
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $datatextbot['dyn_affiliates_extra_banner_text_prompt'] ?? "📝 متن جدید بنر زیرمجموعه‌گیری را ارسال کنید.\n\nمتغیرهای قابل استفاده:\n<code>{link}</code> لینک اختصاصی دعوت\n<code>{name}</code> نام کاربر\n<code>{code}</code> کد دعوت کاربر", $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('setbannertext', $from_id);
            break;
        case 13:
            if (!isset($update['message']) && empty($text)) { return; }
            \SenXify\Core\Database\Db::update("affiliates", "banner_text", $text);
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $datatextbot['dyn_affiliates_extra_banner_text_saved'] ?? "✅ متن بنر با موفقیت ذخیره شد.", $affiliates, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('featnav_affiliates', $from_id);
            break;
        case 14:
            \SenXify\Core\Database\Db::update("affiliates", "id_media", "none");
            \SenXify\Core\Database\Db::update("affiliates", "description", "none");
            \SenXify\Core\Database\Db::update("affiliates", "banner_text", null);
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $datatextbot['dyn_affiliates_extra_banner_deleted'] ?? "✅ بنر به‌طور کامل حذف شد (عکس و متن).", $affiliates, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('featnav_affiliates', $from_id);
            break;
        case 15:
            \SenXify\Core\Database\Db::update("affiliates", "id_media", "none");
            \SenXify\Core\Database\Db::update("affiliates", "description", "none");
            \SenXify\Core\Database\Db::update("affiliates", "banner_text", null);
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $datatextbot['dyn_affiliates_extra_banner_reset'] ?? "✅ بنر به حالت پیش‌فرض بازگردانی شد.", $affiliates, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('featnav_affiliates', $from_id);
            break;
        case 16:
            $rxBannerPreview = \SenXify\Core\Database\Db::select("affiliates", "*", null, null, "select");
            $rxBannerPreviewText = \SenXify\Telegram\Support\Texts::senxify_render_text(
                !empty($rxBannerPreview['banner_text']) ? $rxBannerPreview['banner_text'] : ($rxBannerPreview['description'] ?? ''),
                [
                    'link' => "https://t.me/$usernamebot?start=$from_id",
                    'name' => $user['first_name'] ?? $username,
                    'code' => $user['codeInvitation'] ?? $from_id,
                ]
            );
            if (!empty($rxBannerPreview['id_media']) && strlen($rxBannerPreview['id_media']) >= 5 && $rxBannerPreview['id_media'] !== 'none') {
                telegram('sendphoto', [
                    'chat_id' => $from_id,
                    'photo' => $rxBannerPreview['id_media'],
                    'caption' => $rxBannerPreviewText !== '' ? $rxBannerPreviewText : ($datatextbot['dyn_affiliates_extra_banner_empty'] ?? "بنری تنظیم نشده است."),
                    'parse_mode' => 'HTML',
                ]);
            } else {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $rxBannerPreviewText !== '' ? $rxBannerPreviewText : ($datatextbot['dyn_affiliates_extra_banner_empty'] ?? "بنری تنظیم نشده است."), $affiliates, 'HTML');
            }
            \SenXify\Telegram\Navigation\Steps::step('featnav_affiliates', $from_id);
            break;
        case 17:
            $PaySetting = \SenXify\Core\Database\Db::select("PaySetting", "ValuePay", "NamePay", "CartDirect");
            $textcart = "📌 نام کاربری خود را بدون @ برای دریافت شماره کارت ارسال کنید\n\n{$PaySetting['ValuePay']}";
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textcart, $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step('CartDirect', $from_id);
            break;
        case 18:
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['SettingPayment']['CartDirect'], $CartManage, 'HTML');
            \SenXify\Core\Database\Db::update("PaySetting", "ValuePay", $text, "NamePay", "CartDirect");
            \SenXify\Telegram\Navigation\Steps::step('home', $from_id);
            break;
        case 19:
            $PaySetting = \SenXify\Core\Database\Db::select("PaySetting", "ValuePay", "NamePay", "Cartstatuspv")['ValuePay'];
            $card_Statuspv = json_encode([
                'inline_keyboard' => [
                    [
                        ['text' => $PaySetting, 'callback_data' => $PaySetting],
                    ],
                    [
                        ['text' => $textbotlang['Admin']['backadmin'], 'callback_data' => 'cart_back'],
                    ],
                ]
            ]);
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['Status']['cardTitlepv'], $card_Statuspv, 'HTML');
            break;
        case 20:
            \SenXify\Core\Database\Db::update("PaySetting", "ValuePay", "offcardpv", "NamePay", "Cartstatuspv");
            $card_Statuspv = json_encode([
                'inline_keyboard' => [
                    [
                        ['text' => "offcardpv", 'callback_data' => "offcardpv"],
                    ],
                    [
                        ['text' => $textbotlang['Admin']['backadmin'], 'callback_data' => 'cart_back'],
                    ],
                ]
            ]);
            Editmessagetext($from_id, $message_id, $textbotlang['Admin']['Status']['cardStatusOffpv'], $card_Statuspv);
            break;
        case 21:
            \SenXify\Core\Database\Db::update("PaySetting", "ValuePay", "oncardpv", "NamePay", "Cartstatuspv");
            $card_Statuspv = json_encode([
                'inline_keyboard' => [
                    [
                        ['text' => "oncardpv", 'callback_data' => "oncardpv"],
                    ],
                    [
                        ['text' => $textbotlang['Admin']['backadmin'], 'callback_data' => 'cart_back'],
                    ],
                ]
            ]);
            Editmessagetext($from_id, $message_id, $textbotlang['Admin']['Status']['cardStatusonpv'], $card_Statuspv);
            break;
        case 22:
            $id_order = $datagetr[1];
            $Payment_report = \SenXify\Core\Database\Db::select("Payment_report", "*", "id_order", $id_order, "select");
            $_addbal_chat_id = !empty($Payment_report['report_chat_id']) ? $Payment_report['report_chat_id'] : ($update['callback_query']['message']['chat']['id'] ?? $from_id);
            $_addbal_msg_id = !empty($Payment_report['report_message_id']) ? (int) $Payment_report['report_message_id'] : (int) $message_id;
            $_addbal_thread_id = !empty($Payment_report['report_thread_id']) ? (int) $Payment_report['report_thread_id'] : (int) ($update['callback_query']['message']['message_thread_id'] ?? 0);
            \SenXify\Core\Database\Db::update("user", "Processing_value", $id_order, "id", $from_id);
            if ($Payment_report['payment_Status'] == "paid" || $Payment_report['payment_Status'] == "reject") {
                $ff = telegram('answerCallbackQuery', array(
                    'callback_query_id' => $callback_query_id,
                    'text' => $textbotlang['Admin']['Payment']['reviewedpayment'],
                    'show_alert' => true,
                    'cache_time' => 5,
                ));
                return;
            }
            \SenXify\Core\Database\Db::update("user", "Processing_value_four", $_addbal_chat_id . ':' . $_addbal_msg_id . ':' . $_addbal_thread_id, "id", $from_id);
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['ManageUser']['addbalanceuserdec'], $backadmin, 'html');
            \SenXify\Telegram\Navigation\Steps::step('addbalancemanual', $from_id);
            break;
        case 23:
            if (!isset($update['message']) && empty($text)) { return; }
            if (!ctype_digit($text) || intval($text) <= 0) {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['Balance']['Invalidprice'], $backadmin, 'HTML');
                return;
            }
            $Payment_report = \SenXify\Core\Database\Db::select("Payment_report", "*", "id_order", $user['Processing_value'], "select", ['cache' => false]);
            if (!is_array($Payment_report) || empty($Payment_report['id_user'])) {
                \SenXify\Telegram\Navigation\Steps::step('home', $from_id);
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "❌ فاکتور پرداخت یافت نشد.", $keyboardadmin, 'HTML');
                return;
            }
            $Balance_user = \SenXify\Core\Database\Db::select("user", "*", "id", $Payment_report['id_user'], "select", ['cache' => false]);
            $balanceusers = number_format($text, 0);
            $rxManualOk = false;
            $rxManualReviewed = false;
            try {
                $pdo->beginTransaction();
                $rxManualStep = $pdo->prepare("UPDATE user SET step = 'home' WHERE id = :admin AND step = 'addbalancemanual'");
                $rxManualStep->execute([':admin' => $from_id]);
                if ($rxManualStep->rowCount() < 1) {
                    $pdo->rollBack();
                    return;
                }
                $rxClaimAddBal = $pdo->prepare("UPDATE Payment_report SET payment_Status = 'paid', at_updated = :at WHERE id_order = :o AND payment_Status NOT IN ('paid', 'reject', 'processing')");
                $rxClaimAddBal->execute([':o' => $Payment_report['id_order'], ':at' => date('Y/m/d H:i:s')]);
                if ($rxClaimAddBal->rowCount() < 1) {
                    $rxManualReviewed = true;
                    throw new RuntimeException('payment already reviewed');
                }
                if (!\SenXify\Wallet\Balance\Balances::credit($pdo, $Payment_report['id_user'], (int) $text)) {
                    throw new RuntimeException('balance_atomic_credit returned false');
                }
                if (is_callable([\SenXify\Wallet\Ledger\Ledger::class, 'record'])) {
                    \SenXify\Wallet\Ledger\Ledger::record($pdo, $Payment_report['id_user'], 'credit', $text, 'topup_card', 'تایید رسید کارت به کارت توسط ادمین', $Payment_report['id_order']);
                }
                $pdo->commit();
                $rxManualOk = true;
            } catch (Throwable $rxManualErr) {
                if ($pdo->inTransaction()) {
                    $pdo->rollBack();
                }
                if (!$rxManualReviewed) {
                    error_log('[card_manual_add_balance] ' . $rxManualErr->getMessage());
                    if (function_exists('rx_log_event')) {
                        rx_log_event('CARD_MANUAL_CREDIT_FAILED', $rxManualErr->getMessage(), [
                            'admin_id' => $from_id,
                            'id_order' => $Payment_report['id_order'],
                            'id_user' => $Payment_report['id_user'],
                            'amount' => $text,
                        ]);
                    }
                }
            }
            if (method_exists(\SenXify\Core\Database\SelectCache::class, 'clearSelectCache')) \SenXify\Core\Database\SelectCache::clearSelectCache('Payment_report');
            if ($rxManualReviewed) {
                \SenXify\Telegram\Navigation\Steps::step('home', $from_id);
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['Payment']['reviewedpayment'], $keyboardadmin, 'HTML');
                return;
            }
            if (!$rxManualOk) {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "❌ افزایش موجودی انجام نشد. دوباره تلاش کنید.", $backadmin, 'HTML');
                return;
            }
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['Balance']['AddBalanceUser'], $keyboardadmin, 'HTML');
            $textadd = "💎 کاربر عزیز مبلغ $balanceusers تومان به موجودی کیف پول تان اضافه گردید.";
            sendmessage($Payment_report['id_user'], $textadd, null, 'HTML');
            if (method_exists(\SenXify\Telegram\Support\Texts::class, 'senxify_public_purchase_log_event')) {
                \SenXify\Telegram\Support\Texts::senxify_public_purchase_log_event('wallet_deposit', [
                    'user_id' => $Payment_report['id_user'],
                    'amount'  => $balanceusers,
                    'price'   => $balanceusers,
                ], $setting);
            }
            $text_report = "✅ رسید کارت به کارت با افزایش دستی موجودی تایید شد.

<blockquote>آیدی عددی کاربر : {$Payment_report['id_user']}</blockquote>
<blockquote>نام کاربری کاربر : {$Balance_user['username']}</blockquote>
<blockquote>مبلغ تراکنش در فاکتور :  " . \SenXify\Core\Support\Formatting::rxFormatToman($Payment_report['price']) . "</blockquote>
<blockquote>مبلغ تراکنش واریزی توسط ادمین : $text</blockquote>
<blockquote>👤آیدی عددی ادمین تایید کننده : $from_id</blockquote>
<blockquote>نام کاربری ادمین تایید کننده : @$username</blockquote>";
            $_addbal_origin = explode(':', (string) ($user['Processing_value_four'] ?? ''), 3);
            $_addbal_chat_id = $_addbal_origin[0] ?? '';
            $_addbal_message_id = $_addbal_origin[1] ?? '';
            $_addbal_thread_id = (int) ($_addbal_origin[2] ?? 0);
            if ($_addbal_chat_id === '' || $_addbal_message_id === '') {
                $_addbal_chat_id = (string) ($Payment_report['report_chat_id'] ?? '');
                $_addbal_message_id = (string) ($Payment_report['report_message_id'] ?? '');
                $_addbal_thread_id = (int) ($Payment_report['report_thread_id'] ?? 0);
            }
            if ($_addbal_chat_id !== '' && $_addbal_message_id !== '') {
                Editmessagetext($_addbal_chat_id, $_addbal_message_id, $text_report, null, 'HTML', $_addbal_thread_id > 0 ? $_addbal_thread_id : null);
                \SenXify\Core\Database\Db::update("user", "Processing_value_four", "", "id", $from_id);
            } elseif (strlen($setting['Channel_Report']) > 0) {
                telegram('sendmessage', [
                    'chat_id' => $setting['Channel_Report'],
                    'message_thread_id' => $paymentreports,
                    'text' => $text_report,
                    'parse_mode' => "HTML"
                ]);
            }
            \SenXify\Telegram\Navigation\Steps::step('home', $from_id);
            break;
        }

        return true;
    }
}
