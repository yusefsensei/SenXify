<?php

namespace SenXify\Admin\Web\Pages;

final class MiscsettingsRequestHelpers
{
    public static function senxify_misc_enabled($value): bool
{
    return !in_array(strtolower(trim((string)$value)), ['0', 'off', 'false', 'no'], true);
}
}
