<p align="center">
  <img src="panel/logo/senxify.svg" alt="SenXify" width="96" height="96">
</p>

<h1 align="center">SenXify</h1>

<p align="center">
  <strong>پلتفرم یکپارچه فروش و مدیریت اشتراک VPN و پروکسی در تلگرام</strong><br>
  <sub>Telegram Bot · Liquid Glass Mini App · Web Admin Panel</sub>
</p>

<p align="center">
  <a href="https://github.com/yusefsensei/SenXify/releases"><img src="https://img.shields.io/badge/Version-v1.1.0-6D28D9?style=flat-square&labelColor=0b0912" alt="Version v1.1.0"></a>
  <img src="https://img.shields.io/badge/PHP-8.2%20%7C%208.3-777BB4?style=flat-square&labelColor=0b0912&logo=php&logoColor=white" alt="PHP 8.2 | 8.3">
  <img src="https://img.shields.io/badge/Docker-Ready-2496ED?style=flat-square&labelColor=0b0912&logo=docker&logoColor=white" alt="Docker Ready">
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-GPL--3.0-22C55E?style=flat-square&labelColor=0b0912" alt="GPL-3.0"></a>
  <a href="https://t.me/yusefsensei"><img src="https://img.shields.io/badge/Telegram-@yusefsensei-26A5E4?style=flat-square&labelColor=0b0912&logo=telegram&logoColor=white" alt="Telegram Channel"></a>
</p>

<p align="center">
  <a href="#فارسی"><strong>فارسی</strong></a> ·
  <a href="#english"><strong>English</strong></a> ·
  <a href="docs/INSTALLATION.md"><strong>راهنمای کامل نصب</strong></a> ·
  <a href="CHANGELOG.md"><strong>تغییرات و نسخه‌ها</strong></a> ·
  <a href="https://t.me/yusefsensei"><strong>کانال تلگرام</strong></a>
</p>

---

<a id="فارسی"></a>
<div dir="rtl">

## معرفی پروژه

**SenXify** سه بخش **ربات تلگرام**، **مینی‌اپ تلگرام (SPA)** و **پنل مدیریت تحت وب** را روی یک پایگاه‌داده مشترک کنار هم قرار می‌دهد تا فروش اشتراک، شارژ کیف پول، تمدید، پشتیبانی و اتصال چندپنلی بدون درگیری با ربات‌های شلوغ یا صفحات پرداخت پرخطا انجام شود.

- **مینی‌اپ تلگرام:** رابط شیشه‌ای بهینه‌شده برای ۶۰ فریم روی گوشی‌های میان‌رده، کارت کیف پول سه‌بعدی یاقوت سرخ، منوی پایین کپسولی، خرید سریع، هدایت مستقیم کمبود موجودی به کیف پول و کپی تک‌کلیکی کانفیگ.
- **پنل مدیریت وب:** داشبورد تیره و روشن (Obsidian و VisionOS Light) برای مشاهده آمار فروش، سفارش‌ها، رسیدهای پرداخت، کاربران، انبار و تنظیمات کامل فروشگاه.
- **ربات تلگرام:** مدیریت ادمین و مشتری، تحویل آنی سرویس با کارت QR اختصاصی SenXify، تیکتینگ چنددپارتمانه، کد تخفیف و هدیه، رزرو اشتراک و تنظیم کانال رسمی مینی‌اپ.

---

## پیش‌نمایش رابط کاربری

<p align="center">
  <img src="docs/images/miniapp-preview.jpg" alt="پیش‌نمایش مینی‌اپ SenXify: خانه، فروشگاه و کیف پول" width="100%">
</p>

<p align="center">
  <img src="docs/images/panel-preview.jpg" alt="پیش‌نمایش پنل مدیریت وب SenXify در حالت تیره و روشن" width="100%">
</p>

---

## امکانات کلیدی

| بخش | قابلیت‌ها |
| --- | --- |
| **مینی‌اپ تلگرام** | خرید چندسروره، تمدید، مشاهده حجم و انقضا، دریافت فایل `.conf` وایرگارد، کارت سه‌بعدی با ۵ تم جواهری و تنظیم کانال رسمی فروشگاه در صفحه راهنما |
| **کیف پول و پرداخت** | بازه شارژ `۱٬۰۰۰` تا `۱٬۰۰۰٬۰۰۰` تومان، مبالغ پیشنهادی تک‌کلیکی، هدایت مستقیم هنگام کمبود موجودی به کیف پول، تأیید چندمرحله‌ای کارت‌به‌کارت و تاریخچه تراکنش |
| **پشتیبانی چندپنلی (۸ هسته)** | `Marzban`، `PasarGuard`، `3x-ui`، `Remnawave`، `Rebecca`، `GuardCore`، `JovadPanel` و فروش دستی (انبار کد) با اتصال هم‌زمان چند سرور |
| **درگاه‌های پرداخت (۱۴ روش)** | `ZarinPal`، `TonPay`، `Tronado`، `QubePay`، `BluePal`، `AbanGateway`، `Variza`، `NowPayments`، `Plisio`، `AtlasPay`، `Rialit`، `Tetraminator`، `Forapp` و کارت‌به‌کارت دستی |
| **ابزارهای فروش و مدیریت** | قیمت‌گذاری پویای دلاری (بر اساس تتر)، کارت اطلاعات و QR اختصاصی SenXify، اکانت تست با محدودیت مستقل برای هر پنل، رزرو اشتراک، کانال اعتماد، تیکتینگ و ساخت جدول در پیام ربات |

---

## نصب سریع

برای نصب کامل و خودکار با Docker روی **Ubuntu 22.04 / 24.04** (شامل MySQL، Nginx، گواهی SSL رایگان Let's Encrypt، ثبت وب‌هوک تلگرام و دستور میان‌بر `senxify`):

</div>

```bash
curl -fsSL https://raw.githubusercontent.com/yusefsensei/SenXify/main/install.sh -o /tmp/senxify-install.sh && sudo bash /tmp/senxify-install.sh --quick
```

<div dir="rtl">

برای مطالعه **تمام روش‌های نصب** (منوی کامل `install.sh`، نصب دستی روی cPanel / aaPanel / VPS، تنظیمات پس از نصب، تنظیم کانال رسمی مینی‌اپ، بکاپ و عیب‌یابی) راهنماهای زیر را ببینید:

- **[راهنمای کامل نصب و راه‌اندازی (`docs/INSTALLATION.md`)](docs/INSTALLATION.md)**
- **[راهنمای تفصیلی استقرار روی اوبونتو ۲۲.۰۴ (`DEPLOY_UBUNTU_22.md`)](DEPLOY_UBUNTU_22.md)**

---

## نسخه‌ها و انتشارها (Releases)

نسخه فعلی: **`v1.1.0`**

- تمام جزئیات تغییرات، رفع باگ‌ها و یادداشت‌های ارتقا را در **[CHANGELOG.md](CHANGELOG.md)** بخوانید.
- برای دانلود مستقیم سورس نسخه‌های منتشرشده به صفحه **[GitHub Releases](https://github.com/yusefsensei/SenXify/releases)** مراجعه کنید.

</div>

---

<a id="english"></a>

## English Overview

**SenXify** is a free, open-source platform for selling and managing VPN and proxy subscriptions directly inside Telegram. It combines three synchronized components on a single MySQL/MariaDB database:

1. **Telegram Mini App (SPA):** Liquid Crystal Glass interface tuned for smooth 60fps mobile rendering, interactive 3D Ruby wallet card, expanding pill navigation dock, clean shortfall-to-wallet checkout flow (`1,000` to `1,000,000` Toman top-up), and 1-tap config copy / WireGuard `.conf` download.
2. **Web Admin Panel:** Dual-theme glass dashboard (Obsidian Dark and VisionOS Light) for sales metrics, order tracking, payment receipt verification, user management, stock, and shop settings.
3. **Telegram Bot:** Customer and admin workflows with instant branded SenXify QR delivery cards, multi-department ticketing, discount and gift codes, dynamic USDT pricing, subscription reservation, and configurable Mini App official channel.

### Supported Panels & Gateways

- **Panels (8):** `Marzban`, `PasarGuard`, `3x-ui`, `Remnawave`, `Rebecca`, `GuardCore`, `JovadPanel`, and `Manualsale` (stock codes).
- **Payments (14):** `ZarinPal`, `TonPay`, `Tronado`, `QubePay`, `BluePal`, `AbanGateway`, `Variza`, `NowPayments`, `Plisio`, `AtlasPay`, `Rialit`, `Tetraminator`, `Forapp` (SMS auto-verify), and manual card-to-card verification.

### Quick Start (Docker on Ubuntu 22.04 / 24.04)

```bash
curl -fsSL https://raw.githubusercontent.com/yusefsensei/SenXify/main/install.sh -o /tmp/senxify-install.sh && sudo bash /tmp/senxify-install.sh --quick
```

- Full installation guide (Docker, interactive menu, manual cPanel/aaPanel/VPS setup, webhook, cron, and troubleshooting): **[docs/INSTALLATION.md](docs/INSTALLATION.md)**
- Release history and upgrade notes (`v1.1.0`): **[CHANGELOG.md](CHANGELOG.md)** · **[GitHub Releases](https://github.com/yusefsensei/SenXify/releases)**

---

## License

**SenXify** is created and maintained by **Yusef Sensei** and licensed under the **[GNU General Public License v3.0 (GPL-3.0)](LICENSE)**.  
Selling the source code or redistributing it outside the GPL-3.0 terms is prohibited.

<p align="center">
  <br>
  <strong>کانال رسمی توسعه‌دهنده و آخرین آپدیت‌ها · Developer Channel</strong><br><br>
  <a href="https://t.me/yusefsensei">
    <img src="https://img.shields.io/badge/Telegram-@yusefsensei-26A5E4?style=for-the-badge&logo=telegram&logoColor=white" alt="Join @yusefsensei on Telegram">
  </a>
</p>
