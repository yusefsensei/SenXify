<?php

declare(strict_types=1);

namespace SenXify\Api\Handlers;

final class CheckJoinHandler
{
    public static function run(): void
    {
        \SenXify\Api\Handlers\VerifyHandler::run();
    }
}
