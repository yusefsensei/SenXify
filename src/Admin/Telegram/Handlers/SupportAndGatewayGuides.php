<?php

namespace SenXify\Admin\Telegram\Handlers;

/**
 * Handler stage. Inherited by value: $CartManage, $adminAction, $adminExecution, $backadmin, $caption, $from_id, $nowpayment_setting_keyboard, $photo, $photoid, $supportcenter, $text, $textbotlang, $tonpay, $video, $videoid.
 * Inherited or exported by reference: $data.
 * Returns true to continue the request pipeline, anything else stops it.
 */
final class SupportAndGatewayGuides
{
    public static function handle(
        $CartManage,
        $adminAction,
        $adminExecution,
        $backadmin,
        $caption,
        &$data,
        $from_id,
        $nowpayment_setting_keyboard,
        $photo,
        $photoid,
        $supportcenter,
        $text,
        $textbotlang,
        $tonpay,
        $video,
        $videoid
    ) {
        if (!isset($adminExecution) || !$adminExecution instanceof \SenXify\Admin\Security\TelegramAccess) {
            return;
        }

        switch ($adminAction) {
        case 1:
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, $textbotlang['Admin']['SettingPayment']['CartDirect'], $supportcenter, 'HTML');
            \SenXify\Core\Database\Db::update("setting", "id_support", $text, null, null);
            \SenXify\Telegram\Navigation\Steps::step('home', $from_id);
            break;
        case 2:
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "📌آموزش خود را ارسال نمایید .
۱ - در صورتی که میخواید اموزشی نشان داده نشود عدد 2 را ارسال کنید
۲ - شما می توانید آموزش بصورت فیلم ُ  متن ُ تصویر ارسال نمایید", $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step("gethelpcart", $from_id);
            break;
        case 3:
            if ($text) {
                if (intval($text) == 2) {
                    \SenXify\Core\Database\Db::update("PaySetting", "ValuePay", "2", "NamePay", "helpcart");
                } else {
                    $data = json_encode(array(
                        'type' => "text",
                        'text' => $text
                    ));
                    \SenXify\Core\Database\Db::update("PaySetting", "ValuePay", $data, "NamePay", "helpcart");
                }
            } elseif ($photo) {
                $data = json_encode(array(
                    'type' => "photo",
                    'text' => $caption,
                    'photoid' => $photoid
                ));
                \SenXify\Core\Database\Db::update("PaySetting", "ValuePay", $data, "NamePay", "helpcart");
            } elseif ($video) {
                $data = json_encode(array(
                    'type' => "video",
                    'text' => $caption,
                    'videoid' => $videoid
                ));
                \SenXify\Core\Database\Db::update("PaySetting", "ValuePay", $data, "NamePay", "helpcart");
            } else {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "❌ محتوای ارسال نامعتبر است.", $backadmin, 'HTML');
                return;
            }
            \SenXify\Telegram\Navigation\Steps::step('home', $from_id);
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "✅ آموزش با موفقیت ذخیره گردید.", $CartManage, 'HTML');
            break;
        case 4:
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "📌آموزش خود را ارسال نمایید .
۱ - در صورتی که میخواید اموزشی نشان داده نشود عدد 2 را ارسال کنید
۲ - شما می توانید آموزش بصورت فیلم ُ  متن ُ تصویر ارسال نمایید", $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step("gethelpnowpayment", $from_id);
            break;
        case 5:
            if ($text) {
                if (intval($text) == 2) {
                    \SenXify\Core\Database\Db::update("PaySetting", "ValuePay", "2", "NamePay", "helpnowpayment");
                } else {
                    $data = json_encode(array(
                        'type' => "text",
                        'text' => $text
                    ));
                    \SenXify\Core\Database\Db::update("PaySetting", "ValuePay", $data, "NamePay", "helpnowpayment");
                }
            } elseif ($photo) {
                $data = json_encode(array(
                    'type' => "photo",
                    'text' => $caption,
                    'photoid' => $photoid
                ));
                \SenXify\Core\Database\Db::update("PaySetting", "ValuePay", $data, "NamePay", "helpnowpayment");
            } elseif ($video) {
                $data = json_encode(array(
                    'type' => "video",
                    'text' => $caption,
                    'videoid' => $videoid
                ));
                \SenXify\Core\Database\Db::update("PaySetting", "ValuePay", $data, "NamePay", "helpnowpayment");
            } else {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "❌ محتوای ارسال نامعتبر است.", $backadmin, 'HTML');
                return;
            }
            \SenXify\Telegram\Navigation\Steps::step('home', $from_id);
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "✅ آموزش با موفقیت ذخیره گردید.", $nowpayment_setting_keyboard, 'HTML');
            break;
        case 6:
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "📌آموزش خود را ارسال نمایید .
۱ - در صورتی که میخواید اموزشی نشان داده نشود عدد 2 را ارسال کنید
۲ - شما می توانید آموزش بصورت فیلم ُ  متن ُ تصویر ارسال نمایید", $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step("gethelpperfect", $from_id);
            break;
        case 7:
            if ($text) {
                if (intval($text) == 2) {
                    \SenXify\Core\Database\Db::update("PaySetting", "ValuePay", "0", "NamePay", "helpperfectmony");
                } else {
                    $data = json_encode(array(
                        'type' => "text",
                        'text' => $text
                    ));
                    \SenXify\Core\Database\Db::update("PaySetting", "ValuePay", $data, "NamePay", "helpperfectmony");
                }
            } elseif ($photo) {
                $data = json_encode(array(
                    'type' => "photo",
                    'text' => $caption,
                    'photoid' => $photoid
                ));
                \SenXify\Core\Database\Db::update("PaySetting", "ValuePay", $data, "NamePay", "helpperfectmony");
            } elseif ($video) {
                $data = json_encode(array(
                    'type' => "video",
                    'text' => $caption,
                    'videoid' => $videoid
                ));
                \SenXify\Core\Database\Db::update("PaySetting", "ValuePay", $data, "NamePay", "helpperfectmony");
            } else {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "❌ محتوای ارسال نامعتبر است.", $backadmin, 'HTML');
                return;
            }
            \SenXify\Telegram\Navigation\Steps::step('home', $from_id);
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "✅ آموزش با موفقیت ذخیره گردید.", $CartManage, 'HTML');
            break;
        case 8:
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "📌آموزش خود را ارسال نمایید .
۱ - در صورتی که میخواید اموزشی نشان داده نشود عدد 2 را ارسال کنید
۲ - شما می توانید آموزش بصورت فیلم ُ  متن ُ تصویر ارسال نمایید", $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step("gethelpplisio", $from_id);
            break;
        case 9:
            if ($text) {
                if (intval($text) == 2) {
                    \SenXify\Core\Database\Db::update("PaySetting", "ValuePay", "0", "NamePay", "helpplisio");
                } else {
                    $data = json_encode(array(
                        'type' => "text",
                        'text' => $text
                    ));
                    \SenXify\Core\Database\Db::update("PaySetting", "ValuePay", $data, "NamePay", "helpplisio");
                }
            } elseif ($photo) {
                $data = json_encode(array(
                    'type' => "photo",
                    'text' => $caption,
                    'photoid' => $photoid
                ));
                \SenXify\Core\Database\Db::update("PaySetting", "ValuePay", $data, "NamePay", "helpplisio");
            } elseif ($video) {
                $data = json_encode(array(
                    'type' => "video",
                    'text' => $caption,
                    'videoid' => $videoid
                ));
                \SenXify\Core\Database\Db::update("PaySetting", "ValuePay", $data, "NamePay", "helpplisio");
            } else {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "❌ محتوای ارسال نامعتبر است.", $backadmin, 'HTML');
                return;
            }
            \SenXify\Telegram\Navigation\Steps::step('home', $from_id);
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "✅ آموزش با موفقیت ذخیره گردید.", $CartManage, 'HTML');
            break;
        case 10:
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "📌آموزش خود را ارسال نمایید .
۱ - در صورتی که میخواید اموزشی نشان داده نشود عدد 2 را ارسال کنید
۲ - شما می توانید آموزش بصورت فیلم ُ  متن ُ تصویر ارسال نمایید", $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step("helpiranpay2", $from_id);
            break;
        case 11:
            if ($text) {
                if (intval($text) == 2) {
                    \SenXify\Core\Database\Db::update("PaySetting", "ValuePay", "0", "NamePay", "helpiranpay2");
                } else {
                    $data = json_encode(array(
                        'type' => "text",
                        'text' => $text
                    ));
                    \SenXify\Core\Database\Db::update("PaySetting", "ValuePay", $data, "NamePay", "helpiranpay2");
                }
            } elseif ($photo) {
                $data = json_encode(array(
                    'type' => "photo",
                    'text' => $caption,
                    'photoid' => $photoid
                ));
                \SenXify\Core\Database\Db::update("PaySetting", "ValuePay", $data, "NamePay", "helpiranpay2");
            } elseif ($video) {
                $data = json_encode(array(
                    'type' => "video",
                    'text' => $caption,
                    'videoid' => $videoid
                ));
                \SenXify\Core\Database\Db::update("PaySetting", "ValuePay", $data, "NamePay", "helpiranpay2");
            } else {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "❌ محتوای ارسال نامعتبر است.", $backadmin, 'HTML');
                return;
            }
            \SenXify\Telegram\Navigation\Steps::step('home', $from_id);
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "✅ آموزش با موفقیت ذخیره گردید.", $CartManage, 'HTML');
            break;
        case 12:
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "📌آموزش خود را ارسال نمایید .
۱ - در صورتی که میخواید اموزشی نشان داده نشود عدد 2 را ارسال کنید
۲ - شما می توانید آموزش بصورت فیلم ُ  متن ُ تصویر ارسال نمایید", $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step("helptonpay", $from_id);
            break;
        case 13:
            if ($text) {
                if (intval($text) == 2) {
                    \SenXify\Core\Database\Db::update("PaySetting", "ValuePay", "0", "NamePay", "helptonpay");
                } else {
                    $data = json_encode(array(
                        'type' => "text",
                        'text' => $text
                    ));
                    \SenXify\Core\Database\Db::update("PaySetting", "ValuePay", $data, "NamePay", "helptonpay");
                }
            } elseif ($photo) {
                $data = json_encode(array(
                    'type' => "photo",
                    'text' => $caption,
                    'photoid' => $photoid
                ));
                \SenXify\Core\Database\Db::update("PaySetting", "ValuePay", $data, "NamePay", "helptonpay");
            } elseif ($video) {
                $data = json_encode(array(
                    'type' => "video",
                    'text' => $caption,
                    'videoid' => $videoid
                ));
                \SenXify\Core\Database\Db::update("PaySetting", "ValuePay", $data, "NamePay", "helptonpay");
            } else {
                \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "❌ محتوای ارسال نامعتبر است.", $backadmin, 'HTML');
                return;
            }
            \SenXify\Telegram\Navigation\Steps::step('home', $from_id);
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "✅ آموزش با موفقیت ذخیره گردید.", $tonpay, 'HTML');
            break;
        case 14:
            \SenXify\Telegram\Support\Replies::nm_adminInstantReply($from_id, "📌آموزش خود را ارسال نمایید .
۱ - در صورتی که میخواید اموزشی نشان داده نشود عدد 2 را ارسال کنید
۲ - شما می توانید آموزش بصورت فیلم ُ  متن ُ تصویر ارسال نمایید", $backadmin, 'HTML');
            \SenXify\Telegram\Navigation\Steps::step("helpblupal", $from_id);
            break;
        }

        return true;
    }
}
