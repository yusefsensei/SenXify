<?php

namespace SenXify\Admin\Telegram\Handlers;

/**
 * Handler stage. Inherited by value: $adminAction, $adminExecution, $backadmin, $callback_query_id, $datain, $from_id, $text, $textbotlang, $user.
 * Inherited or exported by reference: none.
 * Returns true to continue the request pipeline, anything else stops it.
 */
final class FxPricing
{
    public static function handle(
        $adminAction,
        $adminExecution,
        $backadmin,
        $callback_query_id,
        $datain,
        $from_id,
        $text,
        $textbotlang,
        $user
    ) {
        if (!isset($adminExecution) || !$adminExecution instanceof \SenXify\Admin\Security\TelegramAccess) {
            return;
        }

        switch ($adminAction) {
        case 1:
            $rxFxPanelName = is_callable([\SenXify\Orders\Catalog\Products::class, 'nmResolvePanelNameForUser']) ? \SenXify\Orders\Catalog\Products::nmResolvePanelNameForUser($user) : (string)($user['Processing_value'] ?? '');
            $rxFxPanel = $rxFxPanelName !== '' ? \SenXify\Core\Database\Db::select("marzban_panel", "*", "name_panel", $rxFxPanelName, "select", ['cache' => false]) : false;
            if (!is_array($rxFxPanel) || empty($rxFxPanel['code_panel'])) {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['nullpanel'], $backadmin, 'HTML');
                return;
            }
            \SenXify\Telegram\Navigation\Steps::step('PanelMenu', $from_id);
            \SenXify\Core\Database\Db::update("user", "Processing_value_tow", "", "id", $from_id);
            $rxFxMenu = \SenXify\Orders\Pricing\ExchangePricing::fxAdminMenuRender($rxFxPanel);
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $rxFxMenu['text'], $rxFxMenu['keyboard'], 'HTML');
            break;
        case 2:
            if (!preg_match('/^fxp_(menu|back|on|onok|off|rebase|base|markup|round|stale|jump|tp|tcv|tct|tev|tet|tp0|tp1|tcv0|tcv1|tct0|tct1|tev0|tev1|tet0|tet1|manual|unmanual|test)_([A-Za-z0-9_-]{1,100})$/', $datain, $rxFxCb)) {
                if (!empty($callback_query_id)) {
                    telegram('answerCallbackQuery', ['callback_query_id' => $callback_query_id, 'text' => "❌ درخواست نامعتبر است.", 'show_alert' => false]);
                }
                return;
            }
            $rxFxPanel = \SenXify\Orders\Pricing\ExchangePricing::fxAdminLoadPanel($rxFxCb[2]);
            $rxFxCurrentName = is_callable([\SenXify\Orders\Catalog\Products::class, 'nmResolvePanelNameForUser']) ? \SenXify\Orders\Catalog\Products::nmResolvePanelNameForUser($user) : (string)($user['Processing_value'] ?? '');
            if ($rxFxPanel === null || (string)$rxFxPanel['name_panel'] !== (string)$rxFxCurrentName) {
                if (!empty($callback_query_id)) {
                    telegram('answerCallbackQuery', ['callback_query_id' => $callback_query_id, 'text' => "⚠️ این منو منقضی شده است؛ دوباره از مدیریت پنل وارد شوید.", 'show_alert' => true]);
                }
                return;
            }
            $rxFxAction = $rxFxCb[1];
            $rxFxCode = (string)$rxFxPanel['code_panel'];
            $rxFxConfig = \SenXify\Orders\Pricing\ExchangePricing::fxPanelConfig($rxFxPanel);
            $rxFxEffective = \SenXify\Orders\Pricing\ExchangeRates::fxRateGetEffective($rxFxConfig['pair'], $rxFxConfig);
            $rxFxRender = static function (string $prefix, string $code) use ($from_id, $backadmin, $textbotlang) {
                $panel = \SenXify\Orders\Pricing\ExchangePricing::fxAdminLoadPanel($code);
                if ($panel === null) {
                    \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['nullpanel'], $backadmin, 'HTML');
                    return;
                }
                $menu = \SenXify\Orders\Pricing\ExchangePricing::fxAdminMenuRender($panel);
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $prefix . $menu['text'], $menu['keyboard'], 'HTML');
            };
            if ($rxFxAction === 'back') {
                \SenXify\Telegram\Navigation\Steps::step('PanelMenu', $from_id);
                \SenXify\Core\Database\Db::update("user", "Processing_value_tow", "", "id", $from_id);
                \SenXify\Services\Panels\PanelSetup::outtypepanel($rxFxPanel['type'], $textbotlang['Admin']['Back-menu']);
                return;
            }
            if ($rxFxAction === 'menu') {
                \SenXify\Telegram\Navigation\Steps::step('PanelMenu', $from_id);
                \SenXify\Core\Database\Db::update("user", "Processing_value_tow", "", "id", $from_id);
                $rxFxRender('', $rxFxCode);
                return;
            }
            if ($rxFxAction === 'on') {
                \SenXify\Telegram\Navigation\Steps::step('PanelMenu', $from_id);
                $rxFxEnable = \SenXify\Orders\Pricing\ExchangePricing::fxAdminEnableRender($rxFxPanel);
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $rxFxEnable['text'], $rxFxEnable['keyboard'], 'HTML');
                return;
            }
            if ($rxFxAction === 'onok' || $rxFxAction === 'rebase') {
                \SenXify\Telegram\Navigation\Steps::step('PanelMenu', $from_id);
                if (!$rxFxEffective['ok'] || $rxFxEffective['rate'] === null) {
                    $rxFxRender("❌ نرخ معتبر USDT/IRT در دسترس نیست؛ تغییری ذخیره نشد.\n\n", $rxFxCode);
                    return;
                }
                $rxFxConfig['base_rate'] = $rxFxEffective['rate'];
                if ($rxFxAction === 'onok') {
                    $rxFxConfig['enabled'] = '1';
                    $rxFxConfig['enabled_at'] = time();
                }
                $rxFxSaved = \SenXify\Orders\Pricing\ExchangePricing::fxPanelSaveConfig($rxFxPanel, $rxFxConfig);
                $rxFxPrefix = $rxFxSaved
                    ? ($rxFxAction === 'onok'
                        ? "✅ قیمت‌گذاری دلاری فعال شد. نرخ پایه: " . \SenXify\Orders\Pricing\ExchangePricing::fxFormatToman($rxFxEffective['rate']) . "\n\n"
                        : "✅ نرخ فعلی (" . \SenXify\Orders\Pricing\ExchangePricing::fxFormatToman($rxFxEffective['rate']) . ") به‌عنوان نرخ پایه ذخیره شد.\n\n")
                    : "❌ ذخیره تنظیمات انجام نشد.\n\n";
                $rxFxRender($rxFxPrefix, $rxFxCode);
                return;
            }
            if ($rxFxAction === 'off') {
                \SenXify\Telegram\Navigation\Steps::step('PanelMenu', $from_id);
                $rxFxConfig['enabled'] = '0';
                $rxFxSaved = \SenXify\Orders\Pricing\ExchangePricing::fxPanelSaveConfig($rxFxPanel, $rxFxConfig);
                $rxFxRender($rxFxSaved ? "✅ قیمت‌گذاری دلاری غیرفعال شد؛ قیمت‌های پایه تومانی اعمال می‌شوند.\n\n" : "❌ ذخیره تنظیمات انجام نشد.\n\n", $rxFxCode);
                return;
            }
            $rxFxToggleMap = [
                'tp'  => 'apply_products',
                'tcv' => 'apply_custom_volume',
                'tct' => 'apply_custom_time',
                'tev' => 'apply_extra_volume',
                'tet' => 'apply_extra_time',
            ];
            if (isset($rxFxToggleMap[$rxFxAction])) {
                \SenXify\Telegram\Navigation\Steps::step('PanelMenu', $from_id);
                $rxFxRender("🔄 این منو بروزرسانی شد؛ لطفاً دوباره گزینه را انتخاب کنید.\n\n", $rxFxCode);
                return;
            }
            $rxFxToggleBase = substr($rxFxAction, 0, -1);
            $rxFxTargetValue = substr($rxFxAction, -1);
            if (isset($rxFxToggleMap[$rxFxToggleBase]) && ($rxFxTargetValue === '0' || $rxFxTargetValue === '1')) {
                \SenXify\Telegram\Navigation\Steps::step('PanelMenu', $from_id);
                $rxFxKey = $rxFxToggleMap[$rxFxToggleBase];
                $rxFxConfig[$rxFxKey] = $rxFxTargetValue;
                $rxFxSaved = \SenXify\Orders\Pricing\ExchangePricing::fxPanelSaveConfig($rxFxPanel, $rxFxConfig);
                if ($rxFxSaved) {
                    $rxFxReloaded = \SenXify\Orders\Pricing\ExchangePricing::fxAdminLoadPanel($rxFxCode);
                    $rxFxSaved = $rxFxReloaded !== null && \SenXify\Orders\Pricing\ExchangePricing::fxPanelConfig($rxFxReloaded)[$rxFxKey] === $rxFxTargetValue;
                }
                $rxFxRender($rxFxSaved ? "✅ ذخیره شد.\n\n" : "❌ ذخیره تنظیمات انجام نشد.\n\n", $rxFxCode);
                return;
            }
            if ($rxFxAction === 'unmanual') {
                \SenXify\Telegram\Navigation\Steps::step('PanelMenu', $from_id);
                $rxFxConfig['manual_rate'] = null;
                $rxFxSaved = \SenXify\Orders\Pricing\ExchangePricing::fxPanelSaveConfig($rxFxPanel, $rxFxConfig);
                $rxFxRender($rxFxSaved ? "✅ نرخ اضطراری دستی حذف شد؛ قیمت‌ها دوباره از نرخ ذخیره‌شده API محاسبه می‌شوند.\n\n" : "❌ ذخیره تنظیمات انجام نشد.\n\n", $rxFxCode);
                return;
            }
            $rxFxPrompts = [
                'base'   => "✍️ نرخ پایه USDT/IRT (تومان) را ارسال کنید.\n⚠️ قیمت‌های ثبت‌شده محصولات این پنل معادل همین نرخ در نظر گرفته می‌شوند.",
                'markup' => "📈 درصد افزایش (Markup) را ارسال کنید.\nمثال: 5 یا 2.5 — برای حذف، 0 ارسال کنید. (بین -90 تا 1000)",
                'round'  => "🔢 گام گرد کردن قیمت نهایی (تومان) را ارسال کنید.\nمثال: 1000 — قیمت نهایی به مضرب بعدی این عدد گرد می‌شود.",
                'stale'  => "⏱ آستانه قدیمی‌شدن نرخ (دقیقه) را ارسال کنید. (بین 5 تا 10080)",
                'jump'   => "📊 حداکثر درصد جهش مجاز نرخ را ارسال کنید. (بین 1 تا 100)",
                'manual' => "🚨 نرخ اضطراری دستی USDT/IRT (تومان) را ارسال کنید.\nتا زمان حذف دستی، این نرخ به جای نرخ API استفاده می‌شود.",
                'test'   => "🧮 یک قیمت پایه نمونه (تومان) ارسال کنید تا قیمت نهایی محاسبه شود.",
            ];
            if (isset($rxFxPrompts[$rxFxAction])) {
                \SenXify\Core\Database\Db::update("user", "Processing_value_tow", "fxp|" . $rxFxAction . "|" . $rxFxCode, "id", $from_id);
                \SenXify\Telegram\Navigation\Steps::step('fxp_input', $from_id);
                $rxFxPromptKb = json_encode(['inline_keyboard' => [[['text' => "🔙 بازگشت", 'callback_data' => 'fxp_menu_' . $rxFxCode]]]], JSON_UNESCAPED_UNICODE);
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $rxFxPrompts[$rxFxAction], $rxFxPromptKb, 'HTML');
                return;
            }
            break;
        case 3:
            $rxFxState = explode('|', (string)($user['Processing_value_tow'] ?? ''));
            $rxFxPanel = (count($rxFxState) === 3 && $rxFxState[0] === 'fxp') ? \SenXify\Orders\Pricing\ExchangePricing::fxAdminLoadPanel($rxFxState[2]) : null;
            $rxFxCurrentName = is_callable([\SenXify\Orders\Catalog\Products::class, 'nmResolvePanelNameForUser']) ? \SenXify\Orders\Catalog\Products::nmResolvePanelNameForUser($user) : (string)($user['Processing_value'] ?? '');
            if ($rxFxPanel === null || (string)$rxFxPanel['name_panel'] !== (string)$rxFxCurrentName) {
                \SenXify\Telegram\Navigation\Steps::step('PanelMenu', $from_id);
                \SenXify\Core\Database\Db::update("user", "Processing_value_tow", "", "id", $from_id);
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "⚠️ این مرحله منقضی شده است؛ دوباره از مدیریت پنل وارد شوید.", $backadmin, 'HTML');
                return;
            }
            $rxFxAction = $rxFxState[1];
            $rxFxCode = (string)$rxFxPanel['code_panel'];
            $rxFxConfig = \SenXify\Orders\Pricing\ExchangePricing::fxPanelConfig($rxFxPanel);
            $rxFxPromptKb = json_encode(['inline_keyboard' => [[['text' => "🔙 بازگشت", 'callback_data' => 'fxp_menu_' . $rxFxCode]]]], JSON_UNESCAPED_UNICODE);
            $rxFxValue = \SenXify\Orders\Pricing\ExchangePricing::fxParseAdminNumber((string)$text, $rxFxAction === 'markup');
            $rxFxInputStatus = \SenXify\Admin\Telegram\Support\PricingInputHelpers::rxAdminPricingInputStatus($rxFxAction, $rxFxValue);
            if ($rxFxInputStatus === 'unknown_action') {
                \SenXify\Telegram\Navigation\Steps::step('PanelMenu', $from_id);
                \SenXify\Core\Database\Db::update("user", "Processing_value_tow", "", "id", $from_id);
                return;
            }
            if ($rxFxInputStatus === 'invalid_value') {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "❌ مقدار نامعتبر است. یک عدد معتبر در بازه مجاز ارسال کنید.", $rxFxPromptKb, 'HTML');
                return;
            }
            if ($rxFxAction === 'test') {
                $rxFxEffective = \SenXify\Orders\Pricing\ExchangeRates::fxRateGetEffective($rxFxConfig['pair'], $rxFxConfig);
                if (!$rxFxEffective['ok']) {
                    \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "❌ نرخ معتبر USDT/IRT در دسترس نیست؛ محاسبه ممکن نیست.", $rxFxPromptKb, 'HTML');
                    return;
                }
                $rxFxTestConfig = $rxFxConfig;
                $rxFxTestConfig['enabled'] = '1';
                $rxFxTestConfig['apply_products'] = '1';
                if ($rxFxTestConfig['base_rate'] === null) {
                    $rxFxTestConfig['base_rate'] = $rxFxEffective['rate'];
                }
                $rxFxTestPanel = $rxFxPanel;
                $rxFxTestPanel['fx_pricing_config'] = json_encode(\SenXify\Orders\Pricing\ExchangePricing::fxSanitizeConfig($rxFxTestConfig));
                $rxFxTestPrice = \SenXify\Orders\Pricing\ExchangePricing::fxAdjustBaseToman($rxFxValue, $rxFxTestPanel, 'product');
                $rxFxMultiplier = ($rxFxEffective['rate'] / $rxFxTestConfig['base_rate']) * (1 + $rxFxTestConfig['markup_percent'] / 100);
                $rxFxTestText = "🧮 <b>نتیجه تست محاسبه</b>\n\n"
                    . "💰 قیمت پایه: " . \SenXify\Orders\Pricing\ExchangePricing::fxFormatToman($rxFxValue) . "\n"
                    . "💱 نرخ فعلی: " . \SenXify\Orders\Pricing\ExchangePricing::fxFormatToman($rxFxEffective['rate']) . ($rxFxEffective['manual'] ? ' (دستی)' : '') . "\n"
                    . "🏁 نرخ پایه: " . \SenXify\Orders\Pricing\ExchangePricing::fxFormatToman($rxFxTestConfig['base_rate']) . "\n"
                    . "📈 درصد افزایش: " . $rxFxTestConfig['markup_percent'] . "%\n"
                    . "✖️ ضریب: " . number_format($rxFxMultiplier, 4) . "\n"
                    . "🔢 گام گرد کردن: " . number_format($rxFxTestConfig['round_step']) . "\n\n"
                    . "✅ قیمت نهایی: <b>" . \SenXify\Orders\Pricing\ExchangePricing::fxFormatToman($rxFxTestPrice) . "</b>"
                    . ($rxFxConfig['enabled'] === '1' ? '' : "\n\nℹ️ قیمت‌گذاری دلاری این پنل فعلاً غیرفعال است؛ این فقط یک محاسبه نمونه است.");
                \SenXify\Telegram\Navigation\Steps::step('PanelMenu', $from_id);
                \SenXify\Core\Database\Db::update("user", "Processing_value_tow", "", "id", $from_id);
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $rxFxTestText, $rxFxPromptKb, 'HTML');
                return;
            }
            $rxFxFieldMap = [
                'base'   => 'base_rate',
                'markup' => 'markup_percent',
                'round'  => 'round_step',
                'stale'  => 'stale_after_minutes',
                'jump'   => 'max_jump_percent',
                'manual' => 'manual_rate',
            ];
            $rxFxConfig[$rxFxFieldMap[$rxFxAction]] = $rxFxValue;
            $rxFxSaved = \SenXify\Orders\Pricing\ExchangePricing::fxPanelSaveConfig($rxFxPanel, $rxFxConfig);
            \SenXify\Telegram\Navigation\Steps::step('PanelMenu', $from_id);
            \SenXify\Core\Database\Db::update("user", "Processing_value_tow", "", "id", $from_id);
            $rxFxPanel = \SenXify\Orders\Pricing\ExchangePricing::fxAdminLoadPanel($rxFxCode);
            if ($rxFxPanel === null) {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['managepanel']['nullpanel'], $backadmin, 'HTML');
                return;
            }
            $rxFxMenu = \SenXify\Orders\Pricing\ExchangePricing::fxAdminMenuRender($rxFxPanel);
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, ($rxFxSaved ? "✅ ذخیره شد.\n\n" : "❌ ذخیره تنظیمات انجام نشد.\n\n") . $rxFxMenu['text'], $rxFxMenu['keyboard'], 'HTML');
            break;
        }

        return true;
    }
}
