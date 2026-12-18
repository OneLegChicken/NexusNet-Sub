<div align="center">

# 📤 راهنمای آپلود NexusNet Sub روی گیت‌هاب

</div>

این راهنما برای آپلود نسخه‌ی **3.6.3** روی اکانت گیت‌هاب نوشته شده تا توضیحات، عکس‌ها و نصب ترمینال همه درست کار کنند.

---

## ۱) قبل از آپلود

- محتویات **داخل پوشه‌ی `NexusNet-Sub`** را آپلود کن، نه خود پوشه‌ی والد را.
- این ساختار باید حفظ شود:

```
├─ README.md            ← توضیحات انگلیسی (صفحه‌ی اصلی مخزن)
├─ README.fa.md         ← توضیحات فارسی
├─ UPLOAD-GUIDE.fa.md   ← همین راهنما
├─ install.sh
├─ nxt-sub
├─ xui-nexusnet.html
├─ pasarguard-nexusnet.html
├─ SHA256SUMS
├─ build.py · build.mjs
├─ src/
├─ docs/                ← همه‌ی عکس‌ها باید آپلود شوند
```

> عکس‌های README با مسیر `docs/...` لود می‌شوند. اگر پوشه‌ی `docs` را آپلود نکنی، عکس‌ها در گیت‌هاب نمایش داده نمی‌شوند.

---

## ۲) آپلود با مرورگر گیت‌هاب

1. در گیت‌هاب یک مخزن جدید بساز (Public).
2. اگر مخزن از قبل هست، واردش شو.
3. روی **Add file ← Upload files** بزن.
4. تمام فایل‌ها و پوشه‌های **داخل** `NexusNet-Sub` را بکش و رها کن (پوشه‌های `src` و `docs` هم باید آپلود شوند).
5. در قسمت Commit message بنویس: `Release 3.6.3` و روی **Commit changes** بزن.

اگر خواستی با Git آپلود کنی:

```bash
cd NexusNet-Sub
git init
git add .
git commit -m "NexusNet Sub 3.6.3"
git branch -M main
git remote add origin https://github.com/USERNAME/NexusNet-Sub.git
git push -u origin main
```

---

## ۳) توضیحات پیشنهادی مخزن (About)

**Description (انگلیسی):**

> Beautiful, fast, CDN-free subscription page themes for 3x-ui (Sanaei) and PasarGuard — liquid-glass orb, live countdown, one-tap app import, PasarGuard panel apps, offline installer.

**Description (فارسی):**

> صفحه‌ی اشتراک شیک و سریع برای 3x-ui و پاسارگارد با کره‌ی شیشه‌ای، شمارش معکوس زنده، افزودن یک‌لمسی برنامه‌ها، خواندن برنامه‌های پیشنهادی از خود پاسارگارد و نصب‌کننده‌ی آفلاین.

**Topics (موضوع‌ها):**

```
3x-ui, x-ui, pasarguard, subscription, subscription-page, v2ray, vless, vmess, dark-theme, rtl, persian, pwa, no-cdn, bash, installer
```

**Website:** اگر صفحه‌ی معرفی یا کانال تلگرام داری، لینکش را بگذار.

---

## ۴) عکس‌ها و بنر

این عکس‌ها داخل `docs/` هستند و در README اصلی نمایش داده می‌شوند:

| فایل | کاربرد |
|---|---|
| `docs/banner.png` | بنر بالای README |
| `docs/xui_blue.png` · `docs/xui_unlimited.png` · `docs/xui_red.png` | حالت عادی، نامحدود و قرمز |
| `docs/pg.png` | صفحه‌ی پاسارگارد |
| `docs/light.png` | تم روشن |
| `docs/apps.png` | لیست برنامه‌های پیش‌فرض |
| `docs/apps_pg.png` | برنامه‌های پاسارگارد از تنظیمات پنل (جدید در 3.6.3) |
| `docs/configs.png` | بخش کانفیگ‌ها |
| `docs/terminal_menu.png` · `docs/terminal_settings.png` | مدیر ترمینال `nxt-sub` |

> بعد از آپلود، README اصلی را در حالت Preview ببین تا از نمایش عکس‌ها مطمئن شوی.

---

## ۵) انتشار نسخه (Release)

1. در گیت‌هاب برو به **Releases ← Draft a new release**.
2. Tag: `v3.6.3` · Title: `NexusNet Sub 3.6.3`.
3. فایل `NexusNet-Sub-3.6.3.zip` را پیوست کن.
4. توضیحات Release را از `CHANGELOG.md` بخش 3.6.3 کپی کن.

---

## ۶) آزمون نصب

برای نصب مدیر و بررسی قالب‌ها از [دستور نصب در README فارسی](README.fa.md#-نصب) استفاده کن. مدیر از نسخهٔ محلی نصب می‌شود و دانلودها از مخزن OneLegChicken با شناسهٔ کامل کامیت و تطبیق SHA-256 انجام می‌شوند.
