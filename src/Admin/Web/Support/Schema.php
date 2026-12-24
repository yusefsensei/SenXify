<?php

namespace Faoxima\Admin\Web\Support;

use PDO;

final class Schema
{
    public static function faoxima_schema_table_exists(PDO $pdo, string $table): bool {
    try {
        $stmt = $pdo->prepare(
            "SELECT 1 FROM INFORMATION_SCHEMA.TABLES
             WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = :t LIMIT 1"
        );
        $stmt->execute([':t' => $table]);
        return (bool)$stmt->fetchColumn();
    } catch (\Throwable $e) {
        error_log('[schema] table_exists ' . $table . ': ' . $e->getMessage());
        return false;
    }
}

    public static function faoxima_schema_column_exists(PDO $pdo, string $table, string $column): bool {
    try {
        $stmt = $pdo->prepare(
            "SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS
             WHERE TABLE_SCHEMA = DATABASE()
               AND TABLE_NAME   = :t
               AND COLUMN_NAME  = :c LIMIT 1"
        );
        $stmt->execute([':t' => $table, ':c' => $column]);
        return (bool)$stmt->fetchColumn();
    } catch (\Throwable $e) {
        error_log('[schema] column_exists ' . $table . '.' . $column . ': ' . $e->getMessage());
        return false;
    }
}

    public static function faoxima_schema_ensure_column(PDO $pdo, string $table, string $column, string $definition): void {
    if (!self::faoxima_schema_table_exists($pdo, $table)) {

        return;
    }
    if (self::faoxima_schema_column_exists($pdo, $table, $column)) {
        return;
    }
    try {
        $sanT = preg_replace('/[^A-Za-z0-9_]/', '', $table);
        $sanC = preg_replace('/[^A-Za-z0-9_]/', '', $column);
        $pdo->exec("ALTER TABLE `{$sanT}` ADD COLUMN `{$sanC}` {$definition}");
    } catch (\PDOException $e) {

        if (!empty($e->errorInfo[1]) && (int)$e->errorInfo[1] === 1060) return;
        error_log('[schema] ensure_column ' . $table . '.' . $column . ': ' . $e->getMessage());
    } catch (\Throwable $e) {
        error_log('[schema] ensure_column ' . $table . '.' . $column . ': ' . $e->getMessage());
    }
}

    public static function faoxima_schema_ready(PDO $pdo): void {
    if (!empty($_SESSION['__faoxima_schema_ok'])) {
        return;
    }


    self::faoxima_schema_ensure_column($pdo, 'admin', 'ad_modal_hidden_until', 'INT(11) NULL DEFAULT 0');

    self::faoxima_schema_ensure_column(
        $pdo, 'marzban_panel', 'national_net_status',
        "VARCHAR(50) NOT NULL DEFAULT 'off_national_net'"
    );
    self::faoxima_schema_ensure_column(
        $pdo, 'marzban_panel', 'stock_source_panel',
        "VARCHAR(191) NULL"
    );
    self::faoxima_schema_ensure_column(
        $pdo, 'setting', 'redis_enabled',
        "VARCHAR(20) NOT NULL DEFAULT '0'"
    );


    if (!self::faoxima_schema_table_exists($pdo, 'crypto_wallets')) {
        try {
            $pdo->exec("CREATE TABLE IF NOT EXISTS crypto_wallets (
                id INT(6) UNSIGNED AUTO_INCREMENT PRIMARY KEY,
                currency VARCHAR(20) NOT NULL,
                network VARCHAR(20) NOT NULL,
                wallet_address VARCHAR(255) NOT NULL DEFAULT '',
                label VARCHAR(255) DEFAULT NULL,
                enabled TINYINT(1) NOT NULL DEFAULT 0,
                min_irt BIGINT NOT NULL DEFAULT 1000,
                max_irt BIGINT NOT NULL DEFAULT 1000000,
                cashback_percent DECIMAL(6,2) NOT NULL DEFAULT 0,
                rate_irt_override DECIMAL(20,4) DEFAULT NULL,
                verification_mode ENUM('automated','manual') NOT NULL DEFAULT 'automated',
                created_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
                updated_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
                UNIQUE KEY uniq_currency (currency)
            ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci");

            $seed = $pdo->prepare(
                "INSERT IGNORE INTO crypto_wallets (currency, network, wallet_address, label, enabled)
                 VALUES (?,?,?,?,0)"
            );
            foreach ([
                ['TRX',         'TRON', '', 'ترون (TRX)'],
                ['TON',         'TON',  '', 'تون (TON)'],
                ['USDT_TRC20',  'TRON', '', 'تتر روی شبکه ترون (USDT-TRC20)'],
                ['USDT_TON',    'TON',  '', 'تتر روی شبکه تون (USDT-TON)'],
            ] as $r) $seed->execute($r);
        } catch (\Throwable $e) {
            error_log('[schema] crypto_wallets: ' . $e->getMessage());
        }
    }
    self::faoxima_schema_ensure_column(
        $pdo, 'crypto_wallets', 'verification_mode',
        "ENUM('automated','manual') NOT NULL DEFAULT 'automated'"
    );


    if (!self::faoxima_schema_table_exists($pdo, 'app')) {
        try {
            $pdo->exec("CREATE TABLE IF NOT EXISTS app (
                id INT(6) UNSIGNED AUTO_INCREMENT PRIMARY KEY,
                name VARCHAR(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
                link VARCHAR(500) NOT NULL
            ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE utf8mb4_unicode_ci");
        } catch (\Throwable $e) {
            error_log('[schema] app: ' . $e->getMessage());
        }
    }


    if (!self::faoxima_schema_table_exists($pdo, 'shopSetting')) {
        try {
            $pdo->exec("CREATE TABLE IF NOT EXISTS shopSetting (
                Namevalue VARCHAR(500) PRIMARY KEY NOT NULL,
                value TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL
            ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE utf8mb4_unicode_ci");

            $seed = $pdo->prepare(
                "INSERT IGNORE INTO shopSetting (Namevalue, value) VALUES (?, ?)"
            );
            foreach ([
                ['statusextra',         'offextra'],
                ['statusdirectpabuy',   'offdirectbuy'],
                ['statustimeextra',     'ontimeextraa'],
                ['statusdisorder',      'offdisorder'],
                ['statuschangeservice', 'onstatus'],
                ['statusshowprice',     'offshowprice'],
                ['configshow',          'onconfig'],
                ['backserviecstatus',   'on'],
                ['minbalancebuybulk',   '0'],
                ['customvolmef',        '4000'],
                ['customvolmen',        '4000'],
                ['customvolmen2',       '4000'],
                ['customtimepricef',    '4000'],
                ['customtimepricen',    '4000'],
                ['customtimepricen2',   '4000'],
            ] as $r) $seed->execute($r);
        } catch (\Throwable $e) {
            error_log('[schema] shopSetting: ' . $e->getMessage());
        }
    }


    try {
        if (self::faoxima_schema_table_exists($pdo, 'shopSetting') && self::faoxima_schema_table_exists($pdo, 'PaySetting')) {
            $migStmt = $pdo->prepare("SELECT value FROM shopSetting WHERE Namevalue = 'senxify_wallet_limits_v110' LIMIT 1");
            $migStmt->execute();
            if ((string)$migStmt->fetchColumn() !== '1') {
                $minStmt = $pdo->prepare("SELECT ValuePay FROM PaySetting WHERE NamePay = 'minbalance' LIMIT 1");
                $minStmt->execute();
                $minRaw = trim((string)$minStmt->fetchColumn());
                $minDec = $minRaw !== '' ? json_decode($minRaw, true) : null;
                if (is_array($minDec)) {
                    $changedMin = false;
                    foreach (['f', 'n', 'n2'] as $ak) {
                        if (!isset($minDec[$ak]) || in_array((int)$minDec[$ak], [10000, 20000], true)) {
                            $minDec[$ak] = '1000';
                            $changedMin = true;
                        }
                    }
                    if ($changedMin) {
                        $pdo->prepare("UPDATE PaySetting SET ValuePay = ? WHERE NamePay = 'minbalance'")->execute([json_encode($minDec)]);
                    }
                } elseif ($minRaw === '' || in_array((int)$minRaw, [10000, 20000], true)) {
                    $pdo->prepare("UPDATE PaySetting SET ValuePay = ? WHERE NamePay = 'minbalance'")->execute([json_encode(['f' => '1000', 'n' => '1000', 'n2' => '1000'])]);
                }
                $pdo->exec("UPDATE PaySetting SET ValuePay = '1000' WHERE NamePay IN ('minbalancecart','minbalancestar','minbalanceplisio','minbalancedigitaltron','minbalanceiranpay2','minbalancepaynotverify','minbalanceperfect','minbalancezarinpal','minbalanceiranpay','minbalancenowpayment','minbalancetonpay','minbalancecubepay','minbalanceblupal','minbalancevariza','minbalanceabangateway') AND CAST(ValuePay AS UNSIGNED) IN (10000, 20000)");
                $pdo->exec("UPDATE shopSetting SET value = 'offdirectbuy' WHERE Namevalue = 'statusdirectpabuy'");
                $pdo->prepare("INSERT INTO shopSetting (Namevalue, value) VALUES ('senxify_wallet_limits_v110', '1') ON DUPLICATE KEY UPDATE value = '1'")->execute();
            }
        }
    } catch (\Throwable $e) {
        error_log('[schema] senxify_wallet_limits_v110: ' . $e->getMessage());
    }

    $_SESSION['__faoxima_schema_ok'] = true;
}
}
