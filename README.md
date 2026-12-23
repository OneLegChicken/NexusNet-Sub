[Uploading README.md…]()
<div align="center">

<img src="docs/banner.png" alt="NexusNet Sub" width="100%">

# NexusNet Sub

**Beautiful, fast, CDN-free subscription pages for [3x-ui (Sanaei)](https://github.com/MHSanaei/3x-ui) and [PasarGuard](https://github.com/PasarGuard/panel)**

![version](https://img.shields.io/badge/version-3.6.3-22d3ee?style=for-the-badge&labelColor=0b1220)
![panels](https://img.shields.io/badge/3x--ui%20%C2%B7%20PasarGuard-supported-2563eb?style=for-the-badge&labelColor=0b1220)
![cdn](https://img.shields.io/badge/CDN-none-10b981?style=for-the-badge&labelColor=0b1220)
![size](https://img.shields.io/badge/single%20file-~100%20KB-f59e0b?style=for-the-badge&labelColor=0b1220)
![lang](https://img.shields.io/badge/fa%20%C2%B7%20en-RTL%20ready-a855f7?style=for-the-badge&labelColor=0b1220)

**English** · [فارسی](README.fa.md)

</div>

---

## ✨ Highlights

| | |
|---|---|
| 🫧 **Liquid-glass volume orb** | Water level = remaining data. Tilt your phone (or move the mouse) and the glass tilts with it, tap it to make waves. Unlimited = a full glass that sloshes over the rim. |
| 🚦 **Status you can feel** | Blue when everything is fine. The **whole page turns red** — background, buttons, orb — when the service is disabled, the quota is used up or it has expired. |
| ⏱ **Live countdown** | Days · hours · minutes · seconds, ticking. Jalali (Persian) dates. A plain-language headline: *"Only 5 days left"*, *"75% of your data left"*. |
| ⚡ **One-tap import** | Detects Android / iOS / Windows / macOS / Linux and offers the right app first (Happ, Hiddify, V2Box, v2rayNG). Quick Add shows two apps when available. PasarGuard can supply its own list, with per-app **Install** and **Add** buttons. |
| 📱 **Mobile-first** | Light / dark / auto theme, fa / en, reduced-motion aware, pinch-zoom allowed, icon buttons have labels. Tested from 360 px up. |
| 🔌 **Works offline** | Zero third-party requests: no Google Fonts, no Font Awesome CDN, no QR CDN. Icons are inline SVG, the QR generator is built in, the Persian font is embedded and the optional logo loads from the subscription page’s own origin. |
| 🖥 **Terminal manager** | `nxt-sub` — install, update, roll back, re-brand (title, bot, support, renew, channel, notice, accent, logo…) without touching a file. |
| 🔒 **Safe by design** | All dynamic text is escaped, URL schemes are validated, settings are JSON-escaped on injection (never evaluated as code), downloads are checksum-verified, every change makes a backup. |

---

## 📸 Screenshots

<div align="center">

| Normal | Unlimited | Problem → red |
|:--:|:--:|:--:|
| <img src="docs/xui_blue.png" width="250"> | <img src="docs/xui_unlimited.png" width="250"> | <img src="docs/xui_red.png" width="250"> |
| **PasarGuard** | **Light theme** | **Apps** |
| <img src="docs/pg.png" width="250"> | <img src="docs/light.png" width="250"> | <img src="docs/apps.png" width="250"> |

</div>

---

## 🚀 Install

> Requirements: Linux, Bash, sha256sum, root access for installation, and an existing 3x-ui or PasarGuard panel. Remote downloads also require curl or wget.

For a fresh install, run this one-liner with Git and sudo. It downloads the current `main` branch to a private temporary directory, prints the commit ID, verifies the installer and manager, then removes the checkout. If your manager already supports automatic updates, use `sudo nxt-sub update` instead.

**Trust requirement** — This runs code from `OneLegChicken/NexusNet-Sub` as root. The checksums come from the same commit and cannot protect against a compromised branch. For manual review, check out a commit you trust, inspect `install.sh` and `nxt-sub`, then run `sudo bash ./install.sh` there.

```bash
sudo -H bash -euo pipefail -c 'd=$(mktemp -d /tmp/nxt-sub.XXXXXXXXXX); trap "rm -rf -- $d" EXIT; cd "$d"; git clone --quiet --depth 1 --single-branch --branch main --no-tags https://github.com/OneLegChicken/NexusNet-Sub.git .; git rev-parse HEAD; grep -Ex "[0-9a-f]{64}  install[.]sh" SHA256SUMS | sha256sum --strict -c -; bash ./install.sh'
```

Run `sudo nxt-sub install` to choose a panel, or pick one command below. Each downloads the latest theme from `OneLegChicken/NexusNet-Sub` on `main` without a commit hash.

```bash
sudo nxt-sub install xui    # 3x-ui
sudo nxt-sub install pg     # PasarGuard
sudo nxt-sub install both   # Both panels
```

<details>
<summary><b>3x-ui: one extra step</b></summary>

After installing, open the panel → **Settings → Subscription** and set **Sub Theme Directory** to `/etc/x-ui/sub/`, then restart (`x-ui restart`). `nxt-sub` offers to restart for you.
</details>

<details>
<summary><b>PasarGuard: what the installer does</b></summary>

It writes `subscription/index.html` inside your `CUSTOM_TEMPLATES_DIRECTORY` (default `/var/lib/pasarguard/templates`), adds that variable to `/opt/pasarguard/.env` only if it is missing, **never overrides a templates directory you already use**, sets an empty or missing subscription template to `subscription/index.html`, and offers to point `SUBSCRIPTION_PAGE_TEMPLATE` to `subscription/index.html` if it points elsewhere.
</details>

### Persian font

Both templates embed [B Nazanin Regular 2.01](https://www.fontyab.com/download?id=1740) (© 2000 Borna Rayaneh). The manager downloads and verifies the complete template including the font. No separate upload or browser font request is needed. An existing root-owned `/etc/nxt-sub/b-nazanin.ttf` takes priority. The font remains subject to its own terms.

### Downloads and updates

Run `sudo nxt-sub update` to update the manager and only the themes already installed. Both install and update trust this fork’s `main` branch. Each command resolves one commit, verifies SHA-256 for each download, and reapplies saved settings and fonts. To pin a version, check out the desired commit in your local repository and use `--ref`. For offline installation, use `--file` with one panel at a time.

```bash
commit=$(git rev-parse HEAD)
sudo nxt-sub install both --ref "$commit"
sudo nxt-sub update --ref "$commit"
sudo nxt-sub install xui --file ./xui-nexusnet.html
sudo nxt-sub install pg --file ./pasarguard-nexusnet.html
```

Host any optional logo on the same origin as the subscription page, such as `/logo.png`.

---

## 🖥 `nxt-sub` — the terminal manager

<div align="center">

<img src="docs/terminal_menu.png" width="49%"> <img src="docs/terminal_settings.png" width="49%">

</div>

Everything the page shows can be changed from the terminal, and **every change is applied to the installed themes instantly**.

| Command | What it does |
|---|---|
| `sudo nxt-sub` | Interactive menu: install, brand & texts, backups, doctor, uninstall, update |
| `nxt-sub install` | Choose a panel and install from `main` |
| `nxt-sub install xui\|pg\|both` | Install or update a theme (`--file`, `--ref` supported) |
| `nxt-sub set <key> <value>` | Change one setting (validated and applied right away) |
| `nxt-sub get <key>` · `nxt-sub config` | Read one / all settings |
| `nxt-sub apply` | Re-inject current settings into installed themes |
| `nxt-sub restore xui\|pg` | Roll back to the last backup |
| `nxt-sub doctor` | Diagnose permissions, `.env`, template paths, versions, connectivity |
| `nxt-sub fix` | Auto-fix the common problems the doctor finds |
| `nxt-sub status` · `update` · `version` | Overview · update manager and installed themes · version |

### What you can customize

| Key | Example | Where it shows up |
|---|---|---|
| `title` | `NexusNet VIP` | Page header and browser tab (empty = panel's name) |
| `bot` | `@MyBot` | Used for **Renew** and **Support** when those are empty |
| `renew` | `https://t.me/MyBot` | Big **Renew** button when the service is expiring / finished |
| `support` | `https://t.me/MySupport` | **Support** button in the Profile tab |
| `channel` | `https://t.me/MyChannel` | Optional **Channel** button |
| `notice` | `Maintenance tonight 02:00` | Banner on top of every page |
| `footer` | `© MyBrand` | Small line at the bottom |
| `accent` | `#22d3ee` | Brand color (the page still goes red on problems) |
| `logo` | `/logo.png` | Square logo next to the title |
| `lang` | `fa` · `en` | Default language for first-time visitors |
| `theme` | `auto` · `dark` · `light` | Default theme for first-time visitors |
| `pgcells` | `xui` · `simple` | PasarGuard stat cells (see below) |
| `fasize` | `140` | B Nazanin glyph size as a percentage. Range 100–160, default 125. |

Update the manager and use `sudo nxt-sub set fasize 140`, or choose **Brand & texts → Persian font size**. Changing the size keeps the existing embedded font. Restart 3x-ui if the subscription page still shows the previous size.

Update the manager first. Reinstalling the theme keeps the saved size and any embedded B Nazanin TTF. The server file takes priority. The old IranNastaliq font stays in the theme backup.

```bash
sudo nxt-sub set title "NexusNet VIP"
sudo nxt-sub set bot @MyBot
sudo nxt-sub set accent "#a855f7"
```

---

## 🧩 3x-ui vs PasarGuard

Both panels share the same layout. They differ only in the data the panel hands to the page:

| | 3x-ui (Sanaei) | PasarGuard |
|---|---|---|
| Download / Upload | ✅ separate numbers | ❌ one total number only |
| Stat cells | Downloaded · Uploaded · Used · Remaining | Same four labels (`pgcells=xui`): *Downloaded* shows the total used, *Uploaded* shows `—` |
| Alternative | – | `pgcells=simple` (default): Used · Remaining · Total used and Daily average when available |
| Status | enabled / expiry / quota | real status (`active`, `limited`, `expired`, `disabled`, `on_hold`) |


---

## ❓ FAQ

<details><summary><b>The page shows the old design.</b></summary>
Restart the panel (<code>x-ui restart</code> / <code>pasarguard restart</code>) and hard-refresh the browser. Run <code>sudo nxt-sub doctor</code> to check paths and permissions.
</details>

<details><summary><b>My renew / support buttons don't appear.</b></summary>
Set them with <code>nxt-sub set renew …</code> / <code>set support …</code> or set a <code>bot</code>. Only <code>https://</code>, <code>http://</code> and <code>tg://</code> links are accepted.
</details>

<details><summary><b>Can I uninstall?</b></summary>
Yes: <code>sudo nxt-sub</code> → <b>Uninstall</b>. It offers to restore the file you had before instead of deleting.
</details>

---

## 📦 Changelog

See [CHANGELOG.md](CHANGELOG.md).

## 🙏 Credits

See [third-party notices](THIRD_PARTY_NOTICES.txt) for the bundled icons, QR code and font. These notices apply only to their respective components.

- Icons: [Font Awesome Free](https://fontawesome.com/license/free) (CC BY 4.0), inlined as SVG.
- QR code generator: © Kazuhiko Arase, MIT — <http://www.d-project.com/>.
