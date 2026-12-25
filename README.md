<p align="center">
  <img src="panel/logo/senxify.svg" alt="SenXify" width="104" height="104">
</p>

<h1 align="center">SenXify</h1>

<p align="center">
  <strong>Telegram bot, Mini App, and web admin panel for selling and managing VPN and proxy subscriptions.</strong>
</p>

<p align="center">
  Created, developed, and maintained by <strong>Yusef Sensei</strong>.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/PHP-8.2%20%7C%208.3-777BB4?style=flat-square&amp;labelColor=0b0912&amp;logo=php&amp;logoColor=white" alt="PHP 8.2 | 8.3">
  <img src="https://img.shields.io/badge/Telegram-Bot%20%26%20Mini%20App-26A5E4?style=flat-square&amp;labelColor=0b0912&amp;logo=telegram&amp;logoColor=white" alt="Telegram Bot &amp; Mini App">
  <img src="https://img.shields.io/badge/License-GPL--3.0-3DA639?style=flat-square&amp;labelColor=0b0912&amp;logo=gnu&amp;logoColor=white" alt="License GPL-3.0">
  <img src="https://img.shields.io/badge/Maintainer-Yusef%20Sensei-6D28D9?style=flat-square&amp;labelColor=0b0912" alt="Maintainer Yusef Sensei">
</p>

<p align="center">
  <a href="#english"><strong>English</strong></a> &nbsp;·&nbsp; <a href="#فارسی"><strong>فارسی</strong></a>
</p>

---

<a id="english"></a>
## English

**SenXify** is an integrated platform for selling and managing VPN and proxy subscriptions, reseller accounts, wallets, renewals, and customer service inside Telegram. The project is created, developed, and maintained by **Yusef Sensei**.

### Contents

- **[Overview](#overview)**
- **[Key features](#key-features)**
- **[Supported panels](#supported-panels)**
- **[Payment gateways](#payment-gateways)**
- **[Requirements](#requirements)**
- **[Installation](#installation)**
- **[License](#license)**

---

### Overview

SenXify consists of three connected parts that share one database:

1. **Telegram Bot**: the main interface for customers and administrators. It handles purchases, wallet top-ups, renewals, subscription delivery, and tickets.
2. **Telegram Mini App**: a single-page application inside Telegram for checking remaining traffic, expiry dates, quick purchases, and service management.
3. **Web Admin Panel**: a browser-based dashboard for sales statistics, inventory, users, and bot configuration.

---

### Key features

| Area | Capabilities |
| :--- | :--- |
| **Performance** | Redesigned core and optimized database queries for fast response times |
| **Telegram Mini App** | SPA experience for buying, renewing, and viewing service status |
| **Payment gateways** | ZarinPal, Tronado, TonPay, QubePay, BluePal, Variza, AbanGateway, NowPayments, Plisio, AtlasPay, Rialit, Tetraminator, and Forapp with automatic SMS verification |
| **Multi-panel support** | Marzban, PasarGuard, 3x-ui, Remnawave, GuardCore, Rebecca, JovadPanel, and manual sales |
| **Multi-panel connections** | Connect multiple panels and servers at the same time with automatic account delivery |
| **Appearance** | Custom button colors on the user and admin sides with modern glass-style buttons |
| **Telegram premium emojis** | Premium emoji support in bot menus and messages when enabled for the bot owner |
| **Custom banners** | Custom images for `/start`, products, and card-to-card payment flows |
| **Stickers and GIFs** | Sticker, GIF, and premium emoji support on `/start` |
| **Inventory and wholesale** | Inventory management, manual wholesale sales, emergency panel connection, and national network stock |
| **Service info card** | Generated image with username, total and remaining traffic, expiry date, and remaining days |
| **WireGuard config download** | `.conf` download from service details, with optional automatic file delivery and customizable filename, extension, and caption |
| **Ticketing** | Integrated ticketing with multiple support departments |
| **Discounts and gifts** | Percentage and fixed-amount discount codes plus gift top-up codes |
| **Trust channel** | Automatic publishing of wallet top-ups and subscription purchases to a trust channel |
| **Subscription reservation** | Reserve a new service and activate it after the current service's traffic or time expires |
| **Test accounts** | Independent test account limits for each panel |
| **Fast wallet top-up** | One-click suggested amounts and custom amount entry |
| **Card-to-card verification** | Multi-step matching of card image, last four digits, and bank receipt before admin approval |
| **Dynamic USD pricing** | Real-time panel pricing based on the USDT rate and per-panel multiplier without changing base prices |
| **Web admin panel** | Modern dashboard with complete bot management tools |
| **Telegram message tables** | Build structured tables in bot messages from the web panel without requiring Telegram Premium |

---

### Supported panels

| Panel | System ID | Authentication | Status |
| :--- | :---: | :---: | :---: |
| **Marzban** | `marzban` | Username / Password | Stable |
| **PasarGuard** | `PasarGuard` | Static API Token | Stable |
| **3x-ui** | `3x-ui` | User / Password + Web API | Stable |
| **Remnawave** | `remnawave` | Static Token + Squad ID | Full support |
| **Rebecca** | `rebecca` | Static API Token | Full support |
| **JovadPanel** | `jovadpanel` | API Key | Supported |
| **GuardCore** | `guard` | API Key | Full support |
| **Manual sale** | `Manualsale` | Inventory code management | Default |

---

### Payment gateways

- **ZarinPal**
- **TonPay**
- **Tronado**
- **QubePay**
- **BluePal**
- **AbanGateway**
- **Variza**
- **NowPayments** (cryptocurrencies)
- **Plisio** (international crypto gateway)
- **AtlasPay**
- **Rialit**
- **Tetraminator**
- **Forapp** (automatic SMS verification, no fee)
- **Manual card-to-card** (receipt upload and admin approval)

---

### Requirements

| Item | Requirement |
| :--- | :--- |
| **Runtime** | Linux server (Ubuntu 22.04 LTS or newer) or shared hosting (cPanel / aaPanel) |
| **PHP** | PHP 8.2 or PHP 8.3 |
| **PHP extensions** | `gd`, `intl`, `zip`, `sodium`, `curl`, `pdo_mysql`, `mbstring` |
| **Database** | MySQL 5.7+ or MariaDB 10.4+ |
| **Domain and SSL** | Active domain with a valid SSL certificate (`https://` is required) |
| **Cron job** | Required for automatic renewal, reports, expiry checks, and reminders |

---

### Installation

**Quick one-line Docker installation (Ubuntu 22.04 / 24.04 — recommended):**

```bash
curl -fsSL https://raw.githubusercontent.com/yusefsensei/SenXify/main/install.sh -o /tmp/senxify-install.sh && sudo bash /tmp/senxify-install.sh --quick
```

Or clone the repository and launch the interactive installer menu:

```bash
git clone https://github.com/yusefsensei/SenXify.git /opt/faoxima
cd /opt/faoxima
sudo bash install.sh
```

The installer automatically installs Docker, configures `.env`, `config.php`, MySQL, SSL (Let's Encrypt), and the Telegram webhook, and links the `senxify` management command. Detailed Ubuntu 22.04 deployment and troubleshooting steps are available in `DEPLOY_UBUNTU_22.md`.

**Manual installation:**

```bash
composer install
cp .env.example .env    # set DOMAIN, database credentials, and TELEGRAM_BOT_TOKEN
# import backup.sql, configure config.php, and point the web root to this directory
```

---

### License

**SenXify** is a free and open-source project created, developed, and maintained by **Yusef Sensei**.

Copyright (C) 2026 Yusef Sensei

SenXify is licensed under the **GNU General Public License v3.0 (GPL-3.0)**. You are free to use, study, modify, and redistribute the project under the terms of this license.

- [Official GNU GPL v3.0 license page](https://www.gnu.org/licenses/gpl-3.0.html)
- [Full license text in this repository](LICENSE)

Selling the source code or charging for it is a violation of the license.

---

<a id="فارسی"></a>

<div dir="rtl">

## فارسی

پروژه **SenXify** یک پلتفرم یکپارچه برای فروش و مدیریت اشتراک‌های VPN و پروکسی، حساب‌های نمایندگی، کیف پول، تمدید و پشتیبانی کاربران در تلگرام است. این پروژه توسط **Yusef Sensei** ایجاد، توسعه و نگهداری می‌شود.

### فهرست مطالب

- **[معرفی](#معرفی)**
- **[امکانات کلیدی](#امکانات-کلیدی)**
- **[پنل‌های پشتیبانی‌شده](#پنل‌های-پشتیبانی‌شده)**
- **[درگاه‌های پرداخت](#درگاه‌های-پرداخت)**
- **[پیش‌نیازها](#پیش‌نیازها)**
- **[نصب و راه‌اندازی](#نصب-و-راه‌اندازی)**
- **[لایسنس](#لایسنس)**

---

### معرفی

پروژه SenXify از سه بخش اصلی تشکیل شده است که روی یک پایگاه‌داده مشترک کار می‌کنند:

1. **ربات تلگرام**: رابط اصلی مشتریان و مدیران برای خرید، شارژ کیف پول، تمدید، تحویل اشتراک و مدیریت تیکت‌ها.
2. **مینی‌اپ تلگرام**: یک اپلیکیشن تک‌صفحه‌ای درون تلگرام برای مشاهده حجم باقی‌مانده، تاریخ انقضا، خرید سریع و مدیریت سرویس‌ها.
3. **پنل مدیریت وب**: داشبورد تحت مرورگر برای آمار فروش، انبار، مدیریت کاربران و تنظیمات ربات.

---

### امکانات کلیدی

| بخش | امکانات |
| --- | --- |
| **عملکرد** | هسته بازطراحی‌شده و کوئری‌های بهینه‌شده برای پاسخ‌دهی سریع |
| **مینی‌اپ تلگرام** | تجربه خرید، تمدید و مشاهده وضعیت سرویس در قالب SPA |
| **درگاه‌های پرداخت** | زرین‌پال، ترونادو، تون‌پی، کیوب‌پی، بلوپال، Variza، AbanGateway، NowPayments، Plisio، اطلس پی، ریالیت، تترامیناتور و فوراپ با تأیید خودکار پیامکی |
| **پشتیبانی چندپنلی** | مرزبان، پاسارگارد، 3x-ui، Remnawave، GuardCore، Rebecca، JovadPanel و فروش دستی |
| **اتصال چندپنلی** | اتصال هم‌زمان به چند پنل و سرور با تحویل خودکار اکانت |
| **ظاهر** | شخصی‌سازی رنگ دکمه‌ها در سمت کاربر و مدیر با دکمه‌های شیشه‌ای مدرن |
| **ایموجی‌های پرمیوم** | پشتیبانی از ایموجی‌های پرمیوم در منوها و پیام‌های ربات در صورت فعال بودن برای مالک ربات |
| **بنر اختصاصی** | تصویر دلخواه برای `/start`، بخش محصولات و پرداخت کارت‌به‌کارت |
| **استیکر و GIF** | پشتیبانی از استیکر، GIF و ایموجی پرمیوم هنگام اجرای `/start` |
| **انبار و فروش عمده** | مدیریت انبار، فروش دستی عمده، اتصال پنل اضطراری و انبار شبکه ملی |
| **کارت اطلاعات سرویس** | تولید تصویر شامل نام کاربری، حجم کل و باقی‌مانده، تاریخ انقضا و روزهای باقی‌مانده |
| **دریافت کانفیگ WireGuard** | دریافت فایل `.conf` از جزئیات سرویس و امکان ارسال خودکار فایل در تلگرام با نام، پسوند و کپشن دلخواه |
| **تیکت‌ها** | سیستم تیکتینگ یکپارچه با پشتیبانی از دپارتمان‌های متعدد |
| **تخفیف و هدیه** | کدهای تخفیف درصدی و مبلغی و کدهای شارژ هدیه |
| **کانال اعتماد** | انتشار خودکار شارژ کیف پول و خرید اشتراک در کانال اعتماد |
| **رزرو اشتراک** | رزرو سرویس جدید و فعال‌سازی خودکار پس از پایان حجم یا زمان سرویس فعلی |
| **اکانت تست** | محدودیت مستقل اکانت تست برای هر پنل |
| **شارژ سریع کیف پول** | مبالغ پیشنهادی تک‌کلیکی و امکان وارد کردن مبلغ دلخواه |
| **تأیید کارت‌به‌کارت** | تطبیق چندمرحله‌ای تصویر کارت، چهار رقم آخر و رسید بانکی پیش از تأیید مدیر |
| **قیمت‌گذاری پویای دلاری** | محاسبه لحظه‌ای قیمت هر پنل بر اساس نرخ تتر و ضریب اختصاصی بدون تغییر قیمت پایه |
| **پنل مدیریت وب** | داشبورد مدرن با ابزارهای کامل مدیریت ربات |
| **جدول در پیام‌های تلگرام** | ساخت جدول در پیام‌های ربات از پنل وب بدون نیاز به Telegram Premium |

---

### پنل‌های پشتیبانی‌شده

| پنل | شناسه سیستمی | احراز هویت | وضعیت |
| --- | :---: | :---: | :---: |
| **مرزبان (Marzban)** | `marzban` | نام کاربری / رمز عبور | پایدار |
| **پاسارگارد (PasarGuard)** | `PasarGuard` | Static API Token | پایدار |
| **ثنایی (3x-ui)** | `3x-ui` | نام کاربری / رمز عبور + Web API | پایدار |
| **Remnawave** | `remnawave` | Static Token + Squad ID | پشتیبانی کامل |
| **ربکا (Rebecca)** | `rebecca` | Static API Token | پشتیبانی کامل |
| **JovadPanel** | `jovadpanel` | API Key | پشتیبانی‌شده |
| **گارد (GuardCore)** | `guard` | API Key | پشتیبانی کامل |
| **فروش دستی** | `Manualsale` | مدیریت کدهای انبار | پیش‌فرض |

---

### درگاه‌های پرداخت

- **زرین‌پال (ZarinPal)**
- **تون‌پی (TonPay)**
- **ترونادو (Tronado)**
- **کیوب‌پی (QubePay)**
- **بلوپال (BluePal)**
- **AbanGateway**
- **Variza**
- **NowPayments** (ارزهای دیجیتال)
- **Plisio** (درگاه بین‌المللی کریپتو)
- **اطلس پی**
- **ریالیت**
- **تترامیناتور**
- **فوراپ** (تأیید خودکار پیامکی، بدون کارمزد)
- **کارت‌به‌کارت دستی** (ثبت فیش و تأیید مدیر)

---

### پیش‌نیازها

| عنوان | پیش‌نیاز |
| --- | --- |
| **محیط اجرا** | سرور لینوکس (Ubuntu 22.04 LTS یا جدیدتر) یا هاست اشتراکی (cPanel / aaPanel) |
| **PHP** | PHP 8.2 یا PHP 8.3 |
| **اکستنشن‌های PHP** | `gd`، `intl`، `zip`، `sodium`، `curl`، `pdo_mysql`، `mbstring` |
| **پایگاه‌داده** | MySQL 5.7+ یا MariaDB 10.4+ |
| **دامنه و SSL** | دامنه فعال با گواهینامه معتبر SSL (استفاده از `https://` الزامی است) |
| **کرون‌جاب** | برای تمدید خودکار، گزارش‌ها، بررسی انقضا و یادآوری‌ها الزامی است |

---

### نصب و راه‌اندازی

**نصب سریع تک‌خطی با Docker روی سرور اوبونتو (پیشنهادی):**

</div>

```bash
curl -fsSL https://raw.githubusercontent.com/yusefsensei/SenXify/main/install.sh -o /tmp/senxify-install.sh && sudo bash /tmp/senxify-install.sh --quick
```

<div dir="rtl">

یا با کلون مستقیم ریپو و اجرای منوی کامل نصب‌کننده:

</div>

```bash
git clone https://github.com/yusefsensei/SenXify.git /opt/faoxima
cd /opt/faoxima
sudo bash install.sh
```

<div dir="rtl">

نصب‌کننده به‌صورت خودکار Docker، فایل‌های `.env` و `config.php`، پایگاه‌داده MySQL، گواهی SSL (Let's Encrypt) و وب‌هوک تلگرام را تنظیم می‌کند و دستور میان‌بر `senxify` را فعال می‌سازد. راهنمای کامل استقرار و رفع خطا روی Ubuntu 22.04 در فایل `DEPLOY_UBUNTU_22.md` قرار دارد.

**نصب دستی:**

</div>

```bash
composer install
cp .env.example .env    # DOMAIN، اطلاعات پایگاه‌داده و TELEGRAM_BOT_TOKEN را تنظیم کنید
# backup.sql را وارد کنید، config.php را تنظیم کنید و ریشه وب را به این پوشه بدهید
```

<div dir="rtl">

---

### لایسنس

**SenXify** یک پروژه رایگان و متن‌باز است که توسط **Yusef Sensei** ایجاد، توسعه و نگهداری می‌شود.

Copyright (C) 2026 Yusef Sensei

این پروژه تحت لایسنس **GNU General Public License v3.0 (GPL-3.0)** منتشر شده است. شما می‌توانید از این پروژه استفاده کنید، آن را مطالعه و اصلاح کنید و تحت شرایط این لایسنس بازتوزیع کنید.

- [صفحه رسمی لایسنس GNU GPL v3.0](https://www.gnu.org/licenses/gpl-3.0.html)
- [متن کامل لایسنس در این مخزن](LICENSE)

فروش سورس‌کد یا دریافت وجه بابت آن نقض لایسنس محسوب می‌شود.

</div>
