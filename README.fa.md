[Uploading README.fa.md…]()
<div align="center">

<img src="docs/banner.png" alt="NexusNet Sub" width="100%">

# NexusNet Sub

**صفحه‌ی اشتراک شیک، سریع و بدون CDN برای [3x-ui (ثنایی)](https://github.com/MHSanaei/3x-ui) و [PasarGuard (پاسارگارد)](https://github.com/PasarGuard/panel)**

![version](https://img.shields.io/badge/version-3.6.3-22d3ee?style=for-the-badge&labelColor=0b1220)
![panels](https://img.shields.io/badge/3x--ui%20%C2%B7%20PasarGuard-supported-2563eb?style=for-the-badge&labelColor=0b1220)
![cdn](https://img.shields.io/badge/CDN-none-10b981?style=for-the-badge&labelColor=0b1220)
![size](https://img.shields.io/badge/single%20file-~100%20KB-f59e0b?style=for-the-badge&labelColor=0b1220)
![lang](https://img.shields.io/badge/fa%20%C2%B7%20en-RTL%20ready-a855f7?style=for-the-badge&labelColor=0b1220)

[English](README.md) · **فارسی**

</div>

<div dir="rtl">

---

## ✨ امکانات

| | |
|---|---|
| 🫧 **کره‌ی شیشه‌ای با آب زنده** | سطح آب = حجم باقی‌مانده. گوشی رو کج کن (یا موس رو حرکت بده) تا شیشه کج بشه؛ روش بزن تا موج بخوره. حجم نامحدود = شیشه‌ی پر که از لبه بیرون می‌زنه و برمی‌گرده. |
| 🚦 **وضعیت رو حس می‌کنی** | همه‌چیز خوب باشه صفحه آبیه. وقتی سرویس غیرفعال بشه، حجم تموم بشه یا زمان تموم بشه، **کل صفحه قرمز می‌شه** (پس‌زمینه، دکمه‌ها، کره). |
| ⏱ **شمارش معکوس زنده** | روز · ساعت · دقیقه · ثانیه، همین الان در حال شمارش. تاریخ شمسی. و یک جمله‌ی ساده مثل «فقط ۵ روز تا پایان اشتراک» یا «۷۵٪ از حجمت باقی مانده». |
| ⚡ **افزودن با یک لمس** | پلتفرم (اندروید، iOS، ویندوز، مک، لینوکس) رو تشخیص می‌ده و برنامه‌ی مناسب (Happ، Hiddify، V2Box، v2rayNG) رو اول نشون می‌ده. برای هر برنامه دکمه‌ی **نصب** و **افزودن** داره. |
| 📱 **اول موبایل** | تم روشن / تیره / خودکار، فارسی و انگلیسی، رعایت reduced-motion، زوم باز، دکمه‌های آیکونی برچسب دارن. از عرض ۳۶۰ پیکسل به بالا تست شده. |
| 🔌 **کاملاً آفلاین** | بدون گوگل‌فونت، بدون Font Awesome از CDN، بدون QR از CDN. آیکون‌ها SVG داخل فایل، سازندهٔ QR داخل فایل است. فونت فارسی داخل قالب است و لوگو از مبدأ صفحهٔ اشتراک بارگیری می‌شود. |
| 🖥 **مدیر ترمینال** | با `nxt-sub` نصب، آپدیت، برگشت به نسخه‌ی قبل و برندینگ (عنوان، بات، پشتیبانی، تمدید، کانال، اطلاعیه، رنگ، لوگو…) بدون دست زدن به فایل. |
| 🔒 **امن** | همه‌ی متن‌ها escape می‌شن، آدرس‌ها اعتبارسنجی می‌شن، تنظیمات با JSON تزریق می‌شن (هیچ‌وقت به‌عنوان کد اجرا نمی‌شن)، دانلودها با checksum چک می‌شن و هر تغییر بکاپ می‌گیره. |

---

## 📸 اسکرین‌شات‌ها

<div align="center">

| عادی | نامحدود | مشکل ← قرمز |
|:--:|:--:|:--:|
| <img src="docs/xui_blue.png" width="250"> | <img src="docs/xui_unlimited.png" width="250"> | <img src="docs/xui_red.png" width="250"> |
| **پاسارگارد** | **تم روشن** | **برنامه‌ها** |
| <img src="docs/pg.png" width="250"> | <img src="docs/light.png" width="250"> | <img src="docs/apps.png" width="250"> |

</div>

---

## 🚀 نصب

> پیش‌نیازها شامل لینوکس، Bash، ابزار sha256sum، دسترسی root برای نصب و یک پنل 3x-ui یا پاسارگارد است. برای دانلود از راه دور به curl یا wget هم نیاز دارید.

برای نصب اولیه با Git و sudo، دستور زیر را اجرا کنید. این دستور آخرین نسخهٔ شاخهٔ `main` را در یک پوشهٔ موقت خصوصی دریافت می‌کند، شناسهٔ کامیت را نشان می‌دهد، صحت نصب‌کننده و مدیر را بررسی می‌کند و در پایان پوشهٔ موقت را پاک می‌کند. اگر مدیر فعلی از به‌روزرسانی خودکار پشتیبانی می‌کند، اجرای `sudo nxt-sub update` کافی است.

**نکتهٔ امنیتی** — کد مخزن `OneLegChicken/NexusNet-Sub` با دسترسی root اجرا می‌شود. چون مقادیر SHA-256 از همان کامیت دریافت می‌شوند، در صورت دست‌کاری مخرب شاخه محافظتی ایجاد نمی‌کنند. برای بررسی دستی، یک کامیت مورد اعتماد را دریافت کنید، فایل‌های `install.sh` و `nxt-sub` را بررسی کنید و در همان پوشه `sudo bash ./install.sh` را اجرا کنید.

</div>

```bash
sudo -H bash -euo pipefail -c 'd=$(mktemp -d /tmp/nxt-sub.XXXXXXXXXX); trap "rm -rf -- $d" EXIT; cd "$d"; git clone --quiet --depth 1 --single-branch --branch main --no-tags https://github.com/OneLegChicken/NexusNet-Sub.git .; git rev-parse HEAD; grep -Ex "[0-9a-f]{64}  install[.]sh" SHA256SUMS | sha256sum --strict -c -; bash ./install.sh'
```

<div dir="rtl">

برای انتخاب پنل، `sudo nxt-sub install` را اجرا کنید یا یکی از دستورهای زیر را به کار ببرید. قالب از آخرین کامیت شاخهٔ `main` در مخزن `OneLegChicken/NexusNet-Sub` دریافت می‌شود و نیازی به وارد کردن شناسهٔ کامیت نیست.

</div>

```bash
sudo nxt-sub install xui    # 3x-ui
sudo nxt-sub install pg     # PasarGuard
sudo nxt-sub install both   # هر دو پنل
```

<div dir="rtl">

<details>
<summary><b>3x-ui: یک مرحله‌ی دستی</b></summary>

بعد از نصب، توی پنل برو **Settings ← Subscription** و **Sub Theme Directory** رو روی `/etc/x-ui/sub/` بذار و ریستارت کن (`x-ui restart`). `nxt-sub` خودش هم پیشنهاد ریستارت می‌ده.
</details>

<details>
<summary><b>پاسارگارد: نصب‌کننده چی کار می‌کنه؟</b></summary>

فایل `subscription/index.html` رو توی `CUSTOM_TEMPLATES_DIRECTORY` (پیش‌فرض `/var/lib/pasarguard/templates`) می‌نویسه، اگه این متغیر توی `/opt/pasarguard/.env` نباشه اضافه‌اش می‌کنه، **پوشه‌ی قالبی که از قبل استفاده می‌کنی رو هیچ‌وقت عوض نمی‌کنه**، و اگر متغیر قالب تعریف نشده باشد آن را روی `subscription/index.html` می‌گذارد. اگه `SUBSCRIPTION_PAGE_TEMPLATE` جای دیگه‌ای اشاره کنه پیشنهاد می‌ده درستش کنه.
</details>

### فونت فارسی

فونت [بی نازنین معمولی نسخهٔ ۲٫۰۱](https://www.fontyab.com/download?id=1740) (© ۲۰۰۰ برنا رایانه) در هر دو قالب تعبیه شده است. مدیر قالب را همراه فونت دانلود و صحت آن را بررسی می‌کند. نیازی به بارگذاری جداگانه نیست. اگر فایل `/etc/nxt-sub/b-nazanin.ttf` با مالکیت root موجود باشد، اولویت دارد. شرایط استفادهٔ فونت مستقل است.

### دانلود و به‌روزرسانی

دستور `sudo nxt-sub update` مدیر و فقط قالب‌های نصب‌شده را به‌روز می‌کند. نصب و به‌روزرسانی به محتوای شاخهٔ `main` اعتماد می‌کنند. مدیر در هر اجرا یک کامیت را انتخاب می‌کند، مقدار SHA-256 هر فایل را بررسی می‌کند و تنظیمات و فونت ذخیره‌شده را اعمال می‌کند. برای نصب از یک نسخهٔ مشخص، در پوشهٔ مخزن به کامیت دلخواه بروید و از `--ref` استفاده کنید. برای نصب آفلاین یک قالب از `--file` استفاده کنید.

```bash
commit=$(git rev-parse HEAD)
sudo nxt-sub install both --ref "$commit"
sudo nxt-sub update --ref "$commit"
sudo nxt-sub install xui --file ./xui-nexusnet.html
sudo nxt-sub install pg --file ./pasarguard-nexusnet.html
```

برای نصب آفلاین، در هر اجرا فقط یک پنل را انتخاب کنید. لوگوی اختیاری را روی همان مبدأ صفحهٔ اشتراک میزبانی کنید، مثلاً در مسیر `/logo.png`.

---

## 🖥 `nxt-sub` — مدیر ترمینال

</div>

<div align="center">

<img src="docs/terminal_menu.png" width="49%"> <img src="docs/terminal_settings.png" width="49%">

</div>

<div dir="rtl">

هر چیزی که توی صفحه می‌بینی رو می‌تونی از ترمینال عوض کنی و **هر تغییر همون لحظه روی قالب‌های نصب‌شده اعمال می‌شه**.

| دستور | کارش |
|---|---|
| `sudo nxt-sub` | منوی تعاملی: نصب، برند و متن‌ها، بکاپ، دکتر، حذف، آپدیت |
| `nxt-sub install` | انتخاب پنل و نصب از شاخهٔ `main` |
| `nxt-sub install xui\|pg\|both` | نصب یا آپدیت قالب (`--file` و `--ref` هم داره) |
| `nxt-sub set <key> <value>` | تغییر یک تنظیم (اعتبارسنجی و اعمال فوری) |
| `nxt-sub get <key>` · `nxt-sub config` | خوندن یک تنظیم / همه |
| `nxt-sub apply` | تزریق دوباره‌ی تنظیمات به قالب‌های نصب‌شده |
| `nxt-sub restore xui\|pg` | برگشت به آخرین بکاپ |
| `nxt-sub doctor` | عیب‌یابی مجوزها، `.env`، مسیر قالب، نسخه‌ها و اتصال |
| `nxt-sub fix` | رفع خودکار مشکلات رایجی که دکتر پیدا می‌کنه |
| `nxt-sub status` · `update` · `version` | وضعیت · به‌روزرسانی مدیر و قالب‌های نصب‌شده · نسخه |

### چی رو می‌شه شخصی‌سازی کرد؟

| کلید | مثال | کجا نشون داده می‌شه |
|---|---|---|
| `title` | `NexusNet VIP` | بالای صفحه و تب مرورگر (خالی = اسم پنل) |
| `bot` | `@MyBot` | اگه تمدید و پشتیبانی خالی باشن از این استفاده می‌شه |
| `renew` | `https://t.me/MyBot` | دکمه‌ی بزرگ **تمدید** وقتی سرویس رو به پایانه |
| `support` | `https://t.me/MySupport` | دکمه‌ی **پشتیبانی** توی تب پروفایل |
| `channel` | `https://t.me/MyChannel` | دکمه‌ی اختیاری **کانال** |
| `notice` | `امشب ساعت ۲ تعمیرات` | بنر بالای همه‌ی صفحه‌ها |
| `footer` | `© MyBrand` | یک خط کوچک پایین صفحه |
| `accent` | `#22d3ee` | رنگ برند (وقتی مشکل باشه صفحه باز هم قرمز می‌شه) |
| `logo` | `/logo.png` | لوگوی مربعی کنار عنوان |
| `lang` | `fa` · `en` | زبان پیش‌فرض برای بازدیدکننده‌ی جدید |
| `theme` | `auto` · `dark` · `light` | تم پیش‌فرض برای بازدیدکننده‌ی جدید |
| `pgcells` | `xui` · `simple` | کادرهای آمار پاسارگارد (پایین‌تر) |
| `fasize` | `140` | اندازهٔ حروف بی نازنین برحسب درصد، از ۱۰۰ تا ۱۶۰ با پیش‌فرض ۱۲۵ |

مدیر را به‌روزرسانی کنید و دستور `sudo nxt-sub set fasize 140` را اجرا کنید یا از منوی **برند و متن‌ها** گزینهٔ اندازهٔ فونت فارسی را انتخاب کنید. این تغییر فونت تعبیه‌شده را حفظ می‌کند. اگر صفحه هنوز اندازهٔ قبلی را نشان می‌دهد، 3x-ui را دوباره راه‌اندازی کنید.

ابتدا مدیر را به‌روز کنید. نصب مجدد قالب اندازهٔ ذخیره‌شده و فونت بی نازنین تعبیه‌شده را حفظ می‌کند. فایل روی سرور اولویت دارد. فونت قبلی در نسخهٔ پشتیبان قالب می‌ماند.

</div>

```bash
sudo nxt-sub set title "NexusNet VIP"
sudo nxt-sub set bot @MyBot
sudo nxt-sub set accent "#a855f7"
```

<div dir="rtl">

---

## 🧩 ثنایی در برابر پاسارگارد

چیدمان هر دو یکیه. فقط داده‌ای که پنل به صفحه می‌ده فرق داره:

| | 3x-ui (ثنایی) | PasarGuard (پاسارگارد) |
|---|---|---|
| دانلود / آپلود | ✅ جدا | ❌ فقط یک عدد کل |
| کادرهای آمار | دانلود شده · آپلود شده · مصرف‌شده · باقی‌مانده | همون چهار برچسب (`pgcells=xui`): «دانلود شده» کل مصرف رو نشون می‌ده و «آپلود شده» `—` |
| حالت دیگه | – | `pgcells=simple` (پیش‌فرض): مصرف‌شده · باقی‌مانده · کل مصرف و میانگین روزانه در صورت وجود داده |
| وضعیت | فعال / انقضا / حجم | وضعیت واقعی (`active`، `limited`، `expired`، `disabled`، `on_hold`) |


---

## ❓ سوالات متداول

<details><summary><b>صفحه هنوز طرح قدیمی رو نشون می‌ده.</b></summary>
پنل رو ریستارت کن (<code>x-ui restart</code> / <code>pasarguard restart</code>) و مرورگر رو hard-refresh کن. با <code>sudo nxt-sub doctor</code> مسیرها و مجوزها رو چک کن.
</details>

<details><summary><b>دکمه‌های تمدید و پشتیبانی نمیاد.</b></summary>
با <code>nxt-sub set renew …</code> و <code>set support …</code> بذارشون یا یک <code>bot</code> تنظیم کن. فقط لینک‌های <code>https://</code>، <code>http://</code> و <code>tg://</code> قبول می‌شن.
</details>

<details><summary><b>می‌شه حذفش کرد؟</b></summary>
بله: <code>sudo nxt-sub</code> ← <b>Uninstall</b>. پیشنهاد می‌ده فایل قبلی‌ات رو برگردونه به‌جای اینکه فقط حذف کنه.
</details>

---

## 📦 تغییرات

[CHANGELOG.md](CHANGELOG.md)

## 🙏 منابع

- آیکون‌ها: [Font Awesome Free](https://fontawesome.com/license/free) (CC BY 4.0) به‌صورت SVG داخل فایل.
- سازنده‌ی QR: © Kazuhiko Arase، MIT — <http://www.d-project.com/>.

</div>
