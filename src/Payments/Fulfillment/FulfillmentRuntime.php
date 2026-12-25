<?php

namespace SenXify\Payments\Fulfillment;

use PDO;

final class FulfillmentRuntime
{
    public static function rx_pf_wallet_schema_verify(PDO $pdo): array
    {
        return \SenXify\Payments\Fulfillment\WalletSchema::walletSchemaVerify($pdo);
    }

    public static function rx_pf_wallet_ready(): bool
    {
        global $pdo;
        return \SenXify\Payments\Fulfillment\WalletSchema::walletReady($pdo);
    }

    public static function rx_pf_claim(string $orderId, array $opts = []): array
    {
        global $pdo;
        return \SenXify\Payments\Fulfillment\Claims::claim($pdo, $orderId, $opts);
    }

    public static function rx_pf_recover(string $orderId): array
    {
        global $pdo;
        return \SenXify\Payments\Fulfillment\Recovery::recover($pdo, $orderId);
    }
}
