<p align="center">
  <a href="../README.md">بازگشت به صفحه اصلی</a> ·
  <a href="#پیش-نیازها">پیش‌نیازها</a> ·
  <a href="#روش-۱-نصب-سریع-تک-خطی-docker">نصب سریع Docker</a> ·
  <a href="#روش-۲-منوی-تعاملی-و-مدیریت">منوی تعاملی</a> ·
  <a href="#روش-۳-نصب-دستی-cpanel-aapanel-vps">نصب دستی</a> ·
  <a href="#تنظیمات-پس-از-نصب">تنظیمات پس از نصب</a> ·
  <a href="#english-guide">English</a>
</p>

<div dir="rtl">

# راهنمای جامع نصب و راه‌اندازی SenXify

این راهنما تمام مراحل نصب، تنظیم دامنه و SSL، اتصال ربات تلگرام، نصب دستی روی هاست اشتراکی، به‌روزرسانی و عیب‌یابی **SenXify v1.1.0** را پوشش می‌دهد.

> برای جزئیات تکمیلی سرور Ubuntu 22.04 و انتقال دستی سورس، فایل [DEPLOY_UBUNTU_22.md](../DEPLOY_UBUNTU_22.md) نیز در مخزن موجود است.

---

<a id="پیش-نیازها"></a>

## ۱. پیش‌نیازها

| مورد | مقدار پیشنهادی |
| --- | --- |
| **سرور (روش Docker)** | Ubuntu 22.04 LTS یا Ubuntu 24.04 LTS با دسترسی `root` یا `sudo` (حداقل ۲ گیگابایت RAM) |
| **هاست اشتراکی / نصب دستی** | PHP 8.2 یا 8.3 با اکستنشن‌های `gd`, `intl`, `zip`, `sodium`, `curl`, `pdo_mysql`, `mbstring` |
| **پایگاه‌داده** | MySQL 5.7+ یا MariaDB 10.4+ (در روش Docker خودکار نصب می‌شود) |
| **دامنه و DNS** | یک دامنه یا ساب‌دامنه با رکورد `A` متصل به IP سرور (پورت‌های `80` و `443` آزاد باشند) |
| **اطلاعات تلگرام** | توکن ربات از `@BotFather` و شناسه عددی ادمین اصلی از `@userinfobot` |

### آدرس‌های نهایی پس از نصب با Docker

| بخش | مسیر پیش‌فرض |
| --- | --- |
| پوشه نصب روی سرور | `/opt/senxify` |
| وب‌هوک ربات تلگرام | `https://<DOMAIN>/senxify/index.php` |
| مینی‌اپ تلگرام | `https://<DOMAIN>/senxify/app/` |
| پنل مدیریت وب | `https://<DOMAIN>/senxify/panel/` |
| فایل کرون | `https://<DOMAIN>/senxify/cron/cron.php` |
| دستور مدیریت سریع | `senxify` |

---

<a id="روش-۱-نصب-سریع-تک-خطی-docker"></a>

## ۲. روش ۱ (پیشنهادی): نصب سریع تک‌خطی با Docker

روی سرور تازه Ubuntu 22.04 / 24.04 کافی است این یک دستور را اجرا کنید:

</div>

```bash
curl -fsSL https://raw.githubusercontent.com/yusefsensei/SenXify/main/install.sh -o /tmp/senxify-install.sh && sudo bash /tmp/senxify-install.sh --quick
```

<div dir="rtl">

نصب‌کننده فقط سه مورد از شما می‌پرسد:
1. **دامنه (`Domain`):** فقط نام دامنه بدون `https://` (مثال: `bot.example.com`)
2. **توکن ربات (`Bot Token`):** توکن دریافتی از `@BotFather`
3. **آیدی عددی ادمین (`Admin Telegram ID`):** عدد تلگرام مالک ربات

سپس به‌صورت خودکار Docker، پایگاه‌داده MySQL، فایل‌های `.env` و `config.php`، جداول دیتابیس، گواهی SSL رایگان Let's Encrypt، وب‌هوک ایمن تلگرام (همراه با `secret_token`) و دستور میان‌بر `senxify` را راه‌اندازی می‌کند.

---

<a id="روش-۲-منوی-تعاملی-و-مدیریت"></a>

## ۳. روش ۲: نصب تعاملی و مدیریت با دستور `senxify`

اگر می‌خواهید مخزن را دستی کلون کنید یا پس از نصب به منوی مدیریت دسترسی داشته باشید:

</div>

```bash
git clone https://github.com/yusefsensei/SenXify.git /opt/senxify
cd /opt/senxify
sudo bash install.sh
```

<div dir="rtl">

پس از اولین نصب، از هر مسیر سرور فقط دستور زیر را بزنید:

</div>

```bash
senxify
```

<div dir="rtl">

امکانات اصلی منوی مدیریت `senxify`:
- نصب یا بازنصب ربات و ایمیج Docker
- به‌روزرسانی مستقیم از ریپو رسمی `yusefsensei/SenXify`
- مدیریت **Domain & SSL** و ثبت مجدد وب‌هوک تلگرام
- بکاپ‌گیری و بازیابی پایگاه‌داده
- مشاهده وضعیت سرویس‌ها و لاگ کانتینرها

---

<a id="روش-۳-نصب-دستی-cpanel-aapanel-vps"></a>

## ۴. روش ۳: نصب دستی (cPanel / aaPanel / VPS بدون Docker)

1. سورس مخزن را در پوشه وب (مثلاً `public_html/senxify`) قرار دهید و وابستگی‌ها را نصب کنید:

</div>

```bash
composer install --no-dev --optimize-autoloader
cp .env.example .env
```

<div dir="rtl">

2. یک پایگاه‌داده MySQL/MariaDB بسازید و فایل `backup.sql` را در آن Import کنید.
3. مقادیر پایگاه‌داده، دامنه (`DOMAIN` و `URL_PATH=senxify`)، توکن ربات و شناسه ادمین را در `.env` و `config.php` وارد کنید (مقدار `$domainhosts` بدون `https://` و بدون اسلش انتهایی باشد، مثلاً `bot.example.com/senxify`).
4. دامنه را با گواهی SSL معتبر (`https://`) فعال کنید.
5. وب‌هوک تلگرام را همراه با سکرت‌توکن مشتق از توکن ربات ثبت کنید:

</div>

```bash
SECRET=$(php -r "require 'lib/WebhookAuth.php'; echo SenXifyWebhookAuth::secretForToken('YOUR_BOT_TOKEN');")
curl -s "https://api.telegram.org/botYOUR_BOT_TOKEN/setWebhook" \
  -d "url=https://YOUR_DOMAIN/senxify/index.php" \
  -d "secret_token=${SECRET}"
```

<div dir="rtl">

6. کرون‌جاب را هر ۱ دقیقه روی سرور تنظیم کنید (برای تمدید خودکار، یادآوری انقضا و گزارش‌ها):

</div>

```cron
* * * * * curl -fsS https://YOUR_DOMAIN/senxify/cron/cron.php >/dev/null 2>&1
```

<div dir="rtl">

---

<a id="تنظیمات-پس-از-نصب"></a>

## ۵. تنظیمات ضروری پس از نصب

1. **ورود به ربات و ساخت ادمین پنل وب:**
   - در تلگرام `/start` بفرستید و وارد منوی مدیریت شوید.
   - از بخش مدیریت ادمین‌ها، نام کاربری و رمز عبور ورود به پنل وب (`https://<DOMAIN>/senxify/panel/`) را بسازید.
2. **تنظیم کانال رسمی فروشگاه در مینی‌اپ (اختیاری و داینامیک):**
   - به‌صورت پیش‌فرض هیچ کانال فروشگاهی در صفحه راهنمای مینی‌اپ هاردکد نشده است.
   - برای نمایش کانال اختصاصی خودتان، نام کانال و لینک/آیدی (`@MyChannel` یا `https://t.me/MyChannel`) را از یکی از سه مسیر زیر وارد کنید:
     - **ربات تلگرام:** مدیریت → `📢 کانال و اطلاع‌رسانی` → `📱 کانال رسمی مینی‌اپ`
     - **پنل وب:** `قابلیت‌های فروشگاه` → بخش کانال رسمی مینی‌اپ
     - **تنظیمات مینی‌اپ (ادمین):** بخش «کانال رسمی و پشتیبانی»
3. **اتصال پنل VPN و درگاه‌های پرداخت:**
   - پنل‌های Marzban، PasarGuard، 3x-ui، Remnawave یا سایر پنل‌ها را از منوی مدیریت ربات یا پنل وب اضافه کنید.
   - درگاه‌های پرداخت یا کارت‌به‌کارت را فعال کنید (بازه پیش‌فرض شارژ کیف پول بین `۱٬۰۰۰` تا `۱٬۰۰۰٬۰۰۰` تومان است).

---

## ۶. به‌روزرسانی و ارتقا به `v1.1.0`

</div>

```bash
cd /opt/senxify
git pull origin main
docker compose up -d --build
```

<div dir="rtl">

> **نکته مهم برای سرورهایی که از نسخه قبلی ارتقا می‌دهند:** در نسخه `v1.1.0` شناسه داخلی سکرت وب‌هوک به `_senxify_webhook_secret` تغییر یافته است. پس از آپدیت، یک‌بار از دستور `senxify` گزینه **Domain & SSL** را اجرا کنید تا وب‌هوک با سکرت جدید روی تلگرام ثبت شود.

---

## ۷. عیب‌یابی سریع

| مشکل | بررسی و راه‌حل |
| --- | --- |
| خطای پورت `80` یا `443` هنگام نصب | بررسی کنید Nginx یا Apache دیگری روی هاست فعال نباشد: `ss -tulpn \| grep -E ':(80\|443)\s'` |
| خطای صدور SSL | مطمئن شوید رکورد `A` دامنه دقیقاً به IP سرور اشاره دارد (`dig +short A <DOMAIN>`) و فایروال پورت `80` را نبسته باشد |
| ربات به `/start` پاسخ نمی‌دهد | خروجی `getWebhookInfo` را چک کنید و از منوی `senxify` گزینه Domain & SSL را دوباره اجرا کنید |
| مشاهده لاگ خطاهای کانتینر | `cd /opt/senxify && docker compose logs --tail=100 app nginx` |

</div>

---

<a id="english-guide"></a>

## English Quick Installation Reference

### Requirements
- **Docker install (recommended):** Ubuntu 22.04 / 24.04 LTS with root/sudo access, free ports `80` & `443`, a domain with an `A` record pointing to the server IP, Telegram Bot Token, and numeric Admin Telegram ID.
- **Manual install:** PHP 8.2 / 8.3 (`gd`, `intl`, `zip`, `sodium`, `curl`, `pdo_mysql`, `mbstring`), MySQL 5.7+ / MariaDB 10.4+, valid HTTPS SSL, and 1-minute cron job.

### One-Line Docker Install

```bash
curl -fsSL https://raw.githubusercontent.com/yusefsensei/SenXify/main/install.sh -o /tmp/senxify-install.sh && sudo bash /tmp/senxify-install.sh --quick
```

After setup:
- **Install directory:** `/opt/senxify`
- **Mini App URL:** `https://<DOMAIN>/senxify/app/`
- **Web Admin Panel:** `https://<DOMAIN>/senxify/panel/`
- **Management CLI:** `senxify`

### Upgrading to `v1.1.0`
Pull `main`, rebuild containers (`docker compose up -d --build`), and re-run **Domain & SSL** once in `senxify` so Telegram registers the updated `_senxify_webhook_secret` token.

---

<p align="center">
  پشتیبانی و اطلاع‌رسانی آپدیت‌ها · <a href="https://t.me/yusefsensei"><strong>@yusefsensei</strong></a>
</p>
