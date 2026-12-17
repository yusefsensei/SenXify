# SenXify

[English](#english) · [فارسی](#فارسی)

---

<a id="english"></a>
## English

**SenXify** is an open-source Telegram bot, Mini App, and web panel for selling
and managing VPN subscriptions and reseller accounts. Built by **Yusef Sensei**.

<p align="center">
  <img src="installer/assets/img/senxify.svg" alt="SenXify" width="120">
</p>

### Features

- Telegram bot with wallet, card-to-card top-up, automatic bank-SMS verification,
  renewals, tickets, and a trust channel.
- Responsive Telegram Mini App: dynamic store, wallet, service management,
  discounts, and dark/light themes.
- Web admin panel for users, products, panels, discounts, receipts, and reports.
- Multi-panel support: Marzban, PasarGuard, 3x-ui, Remnawave, Rebecca,
  JovadPanel, Guard, and manual sales.
- Payment gateways: ZarinPal, TonPay, Tronado, QubePay, BluePal, AbanGateway,
  Variza, NowPayments, Plisio, AtlasPay, Rialit, Tetraminator, Forapp, and
  manual card-to-card.
- Dynamic USD pricing, stock management, config delivery, and cron jobs.

### Requirements

- Ubuntu 22.04+ server or cPanel/aaPanel hosting
- PHP 8.2 or 8.3 with `gd`, `intl`, `zip`, `sodium`, `curl`, `pdo_mysql`, `mbstring`
- MySQL 5.7+ or MariaDB 10.4+
- Domain with HTTPS and a cron job

### Install

Docker (recommended):

```bash
tar -xzf senxify.tar.gz -C /opt/faoxima
cd /opt/faoxima
bash install.sh
```

The installer sets up Docker, `.env`, the database, HTTPS, and the bot webhook.
After installation run `faoxima` to manage the bot.

Manual install:

```bash
composer install
cp .env.example .env    # set DOMAIN, database, and TELEGRAM_BOT_TOKEN
# import backup.sql, configure config.php, then point your web root to this folder
```

Detailed Ubuntu guide: [DEPLOY_UBUNTU_22.md](DEPLOY_UBUNTU_22.md).

### Community

Developer channel: [@yusefsensei](https://t.me/yusefsensei)

### License

GPL-3.0. SenXify is free and open source.

---

<a id="فارسی"></a>
## فارسی

**SenXify** یک ربات تلگرام، مینی‌اپ و پنل وب متن‌باز برای فروش و مدیریت
اشتراک‌های VPN و نمایندگی است. توسعه‌دهنده: **Yusef Sensei**.

<p align="center">
  <img src="installer/assets/img/senxify.svg" alt="SenXify" width="120">
</p>

### امکانات

- ربات تلگرام با کیف پول، شارژ کارت‌به‌کارت، تأیید خودکار پیامک بانکی، تمدید،
  تیکت و کانال اعتماد.
- مینی‌اپ واکنش‌گرا تلگرام: فروشگاه پویا، کیف پول، مدیریت سرویس، کد تخفیف و
  تم روشن/تاریک.
- پنل وب مدیریت برای کاربران، محصولات، پنل‌ها، تخفیف‌ها، رسیدها و گزارش‌ها.
- پشتیبانی چندپنلی: مرزبان، پاسارگارد، 3x-ui، Remnawave، Rebecca،
  JovadPanel، Guard و فروش دستی.
- درگاه‌های پرداخت: زرین‌پال، تون‌پی، ترونادو، کیوب‌پی، بلوپال، AbanGateway،
  Variza، NowPayments، Plisio، اطلس پی، ریالیت، تترامیناتور، فوراپ و کارت‌به‌کارت.
- قیمت‌گذاری پویا دلاری، مدیریت انبار، تحویل کانفیگ و کرون‌جاب.

### پیش‌نیازها

- سرور Ubuntu 22.04 به بالا یا هاست cPanel/aaPanel
- PHP 8.2 یا 8.3 با اکستنشن‌های `gd`، `intl`، `zip`، `sodium`، `curl`، `pdo_mysql`، `mbstring`
- MySQL 5.7+ یا MariaDB 10.4+
- دامنه با HTTPS و کرون‌جاب

### نصب

داکر (پیشنهادی):

```bash
tar -xzf senxify.tar.gz -C /opt/faoxima
cd /opt/faoxima
bash install.sh
```

نصب‌کننده Docker، فایل `.env`، دیتابیس، HTTPS و وب‌هوک ربات را تنظیم می‌کند.
پس از نصب فرمان `faoxima` برای مدیریت ربات در دسترس است.

نصب دستی:

```bash
composer install
cp .env.example .env    # DOMAIN، دیتابیس و TELEGRAM_BOT_TOKEN را تنظیم کنید
# backup.sql را وارد کنید، config.php را تنظیم کنید و ریشهٔ وب را به این پوشه بدهید
```

راهنمای کامل Ubuntu: [DEPLOY_UBUNTU_22.md](DEPLOY_UBUNTU_22.md).

### ارتباط

کانال توسعه‌دهنده: [@yusefsensei](https://t.me/yusefsensei)

### لایسنس

GPL-3.0. SenXify رایگان و متن‌باز است.
