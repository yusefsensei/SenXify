# تاریخچه نسخه‌ها و تغییرات (Changelog & Releases)

تمامی تغییرات رسمی و منتشرشده پروژه **SenXify** در این فایل ثبت می‌شود.  
برای دریافت پکیج‌های آماده به صفحه **[GitHub Releases](https://github.com/yusefsensei/SenXify/releases)** مراجعه کنید.

---

## [v1.1.0] - 2026-12-25

<div dir="rtl">

### تغییرات و قابلیت‌های جدید (فارسی)

#### طراحی و تجربه کاربری (Liquid Crystal Glass)
- بازطراحی کامل رابط **مینی‌اپ تلگرام** و **پنل مدیریت وب** با سیستم شیشه‌ای کریستالی در دو حالت **Obsidian Dark** و **VisionOS Light**.
- طراحی **کارت سه‌بعدی تعاملی کیف پول** با رنگ پیش‌فرض یاقوت سرخ و ۵ تم جواهری قابل انتخاب.
- طراحی **منوی شناور پایین (Expanding Pill Dock)** با انیمیشن کپسولی برای تب فعال و نمایش برچسب خوانا برای سایر تب‌ها.
- بهینه‌سازی کامل رندر برای اجرای **۶۰ فریم روان روی گوشی‌های میان‌رده اندروید** (حذف blurهای سنگین و انیمیشن‌های پرمصرف GPU).
- جایگزینی پس‌زمینه کارت تحویل QR با طراحی اختصاصی **SenXify**.

#### رفع باگ‌های کلیدی خرید و کیف پول
- حذف مسیر پرخطای فاکتور پرداخت مابقی هنگام کمبود موجودی در فروشگاه؛ در صورت کافی نبودن موجودی، کاربر مستقیماً با دکمه اختصاصی به صفحه **کیف پول** هدایت می‌شود.
- اصلاح محدودیت شارژ کیف پول به بازه **`۱٬۰۰۰` تا `۱٬۰۰۰٬۰۰۰` تومان**.

#### کانال رسمی داینامیک در صفحه راهنما
- حذف کامل کانال فروشگاهی هاردکدشده از صفحه راهنمای مینی‌اپ (در نصب تازه هیچ کانال فروشگاهی نمایش داده نمی‌شود).
- امکان ثبت، ویرایش و حذف **نام و لینک کانال رسمی فروشگاه** از سه مسیر:
  - ربات تلگرام (`📢 کانال و اطلاع‌رسانی` ← `📱 کانال رسمی مینی‌اپ`)
  - پنل مدیریت وب (`قابلیت‌های فروشگاه`)
  - تنظیمات مینی‌اپ (بخش ادمین)

#### استقرار، نصب‌کننده و یکپارچه‌سازی کدبیس
- بازنویسی و تثبیت [install.sh](install.sh) روی مخزن رسمی `yusefsensei/SenXify` با پشتیبانی از نصب سریع تک‌خطی (`--quick`)، fallback امن در نبود ریلیز، فرمت `LF` خالص و دسترسی اجرایی `755`.
- مهاجرت کامل مسیرهای نصب، داکر، URL و کدبیس به **SenXify** (`/opt/senxify`، `/senxify`، Namespace رسمی `SenXify\...`، کلیدهای `senxify.*` و `_senxify_webhook_secret`) و پاکسازی کامل `config.php`.
- هماهنگ‌سازی برچسب نسخه در سراسر مینی‌اپ، پنل وب و ربات روی **`v1.1.0`**.

#### نکته ارتقا برای سرورهای قبلی
- اگر از نسخه قبلی روی سرور فعال آپدیت می‌کنید، پس از `git pull` و بازسازی کانتینرها یک‌بار از منوی `senxify` گزینه **Domain & SSL** را اجرا کنید تا وب‌هوک تلگرام با سکرت جدید (`_senxify_webhook_secret`) ثبت شود.

</div>

---

### English Release Notes (`v1.1.0`)

- **UI & Performance:** Upgraded Telegram Mini App and Web Admin Panel (Dark Obsidian & VisionOS Light) to the Liquid Crystal Glass design system, with a 3D Ruby interactive wallet card, expanding horizontal pill dock, branded SenXify QR delivery card, and a 60fps mid-range Android WebView GPU budget.
- **Checkout & Wallet Fixes:** Replaced the buggy partial-payment shortfall flow in the Store with a direct redirect CTA to the Wallet page, and updated the wallet top-up range to `1,000`–`1,000,000` Toman.
- **Dynamic Mini App Official Channel:** Removed hardcoded store channel entries from the Guide page; admins can now configure or clear their official channel name and link via Telegram Bot, Web Admin Panel, or Mini App Settings.
- **Installer & Full Rebrand:** Locked `install.sh` to `yusefsensei/SenXify` with `--quick` one-line Docker setup, clean `LF` endings, `/opt/senxify` & `/senxify` paths, cleared default credentials in `config.php`, unified version strings to `v1.1.0`, and migrated internal PHP namespaces (`SenXify\...`), JS keys (`senxify.*`), and webhook secret naming (`_senxify_webhook_secret`).

---

<p align="center">
  <a href="https://t.me/yusefsensei"><strong>Telegram Channel: @yusefsensei</strong></a>
</p>
