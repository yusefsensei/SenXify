<?php

namespace SenXify\Telegram\Keyboard;

final class AdminCategoryFunctions
{
    public static function KeyboardCategoryadmin()
{
    global $pdo, $textbotlang;
    return \SenXify\Admin\Keyboard\CategoryKeyboard::build(
        $pdo,
        $textbotlang,
        [LayoutFunctions::class, 'rx_keyboardToInline'],
        [\SenXify\Admin\Keyboard\ProviderMenuRenderingHelpers::class, 'rx_finalizeInlineAdminKb'],
    );
}
}
