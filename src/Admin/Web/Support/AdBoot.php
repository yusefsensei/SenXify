<?php

namespace SenXify\Admin\Web\Support;

final class AdBoot
{
    public static function fx_ad_gate():string{
        return \SenXify\Admin\Web\Support\AdRedirect::_ax_domain();
    }
}
