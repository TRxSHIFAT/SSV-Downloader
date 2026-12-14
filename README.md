<div align="center">

# 🎬 SSV — SHIFAT's Simple Video Downloader

### Share a link → tap **Termux** → get your video or MP3. That's it.

*শেয়ার করুন → Termux চাপুন → ভিডিও বা MP3 নামানো শেষ। 🇧🇩*

<br>

![Platform](https://img.shields.io/badge/Platform-Termux%20%7C%20Android-3DDC84?style=for-the-badge&logo=android&logoColor=white)
![Powered by](https://img.shields.io/badge/Powered%20by-yt--dlp-FF0000?style=for-the-badge&logo=youtube&logoColor=white)
![Shell](https://img.shields.io/badge/Made%20with-Bash%20%2B%20Python-4EAA25?style=for-the-badge&logo=gnubash&logoColor=white)
![Install](https://img.shields.io/badge/Install-1%20Command-FF6F00?style=for-the-badge&logo=gnometerminal&logoColor=white)

![Vibe Coded](https://img.shields.io/badge/Vibe%20Coded%20with-Claude%20by%20Anthropic-D97757?style=for-the-badge&logo=anthropic&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-0078D4?style=for-the-badge)
![Made in Bangladesh](https://img.shields.io/badge/Made%20with%20Love%20in-Bangladesh-006A4E?style=for-the-badge&labelColor=F42A41)

<br>

**[✨ Features](#-features)** ·
**[⚡ Install](#-install-one-command)** ·
**[🍪 Cookies](#-cookies-guide-youtube)** ·
**[📱 Usage](#-how-to-use)** ·
**[🧠 How it works](#-how-it-works)** ·
**[🛠 Troubleshooting](#-troubleshooting)** ·
**[🤖 Vibe coding story](#-the-vibe-coding-story)**

</div>

---

## 🌟 What is this?

**SSV** is a tiny, beautiful, **zero-typing video downloader for Android**. It plugs into Android's **Share menu** through Termux: you find a video anywhere (YouTube, Facebook, Instagram, TikTok…), tap **Share → Termux**, and the script does everything — detects the site, shows a quality menu, downloads with a live colourful progress bar, merges video + audio, embeds the thumbnail, and saves the file in your **Downloads** folder.

It is built on top of the amazing [**yt-dlp**](https://github.com/yt-dlp/yt-dlp) and is designed for real daily use on a phone — including **Bengali titles**, flaky mobile networks, and the quirks of Android storage.

> 💡 **The idea:** *"I don't want to open an app, paste a link, and tap five buttons. I want to share a link and walk away."* — SHIFAT

---

## ✨ Features

### 📲 Experience

| | Feature | Details |
|---|---|---|
| 📤 | **Android Share Sheet integration** | Share any link to Termux — no copy/paste, no typing |
| 🌐 | **Works on 1000+ sites** | Anything yt-dlp supports. Friendly names shown for YouTube, Facebook, Instagram, TikTok, X/Twitter, Reddit, Vimeo, Dailymotion, Twitch, Pinterest, Bilibili |
| 🎛 | **5-second quick menu** | `1` Video · `2` Audio MP3 · `3` Choose quality. Do nothing and it starts the default video download automatically |
| 🎨 | **Colourful live UI** | Stage messages (Extracting → Preparing → Downloading → Merging → Embedding → Finalizing), colour-changing progress bar (🔴→🟡→🟢), speed ⚡ and ETA ⏱ |
| 🏷 | **Bold title line** | The title of what's downloading is shown above the bar, so you always know which video/audio is running |
| 🔔 | **Notifications** | "Download complete / failed / already downloaded" (needs the Termux:API app — optional) |

### 🎞 Quality & formats

| | Feature | Details |
|---|---|---|
| 🎬 | **Video up to your chosen height** | Default **1080p**, saved as `.mp4` (video + audio merged with ffmpeg) |
| 🎚 | **Quality picker** | Option `3` lists the heights that *actually exist* for that video; your choice is **remembered** for next time |
| 🧭 | **Smart fallback** | Asked for 1080p but only 720p exists? It switches to the closest lower quality automatically and tells you |
| 🎵 | **Audio MP3** | Highest quality MP3 with **embedded thumbnail (cover art)** and **metadata**, saved in an `Audio` sub-folder |
| 🖼 | **Thumbnail embedding** | Video files get their cover image embedded too |

### 🛡 Reliability

| | Feature | Details |
|---|---|---|
| ♻️ | **Duplicate protection** | Remembers what you've downloaded; shares of the same video say **"✅ Already Downloaded"** |
| 🩹 | **Self-healing archive** | If you deleted the file, the next share notices and **downloads it again** instead of wrongly skipping |
| 🔁 | **Retries & resume** | 10 retries, 10 fragment retries, and `--continue` to resume partial downloads on weak networks |
| 📦 | **Safe temp-then-move** | Downloads happen in a private cache folder, then the finished file is moved to Downloads (avoids Android's FUSE *"Bad address (Errno 14)"* problem) |
| 📛 | **Filename safety** | Titles are cut to **150 bytes** (Bengali letters are 3 bytes each!) so you never hit *"File name too long"*; `#hashtags` are removed from names |
| 🧼 | **Facebook title cleaning** | Removes the leading `34K views · 321 reactions \|` and trailing `\| Uploader` — **only on Facebook**, other sites are untouched |
| 💾 | **Storage guard** | Warns and stops if less than ~500 MB is free |
| 🧹 | **Auto cleanup** | Old temp files (older than 24 h) are deleted automatically |
| 🔐 | **Cookie-safe** | Your `cookies.txt` is copied to a temporary file for each run and deleted afterwards, so the original is never modified |
| 🧩 | **YouTube JS challenges** | Uses `deno` + yt-dlp's `ejs` remote component to solve YouTube's JavaScript challenges |
| 🚨 | **Clear errors** | Shows a short human-readable *Reason* and saves a log file |

---

## 🖥 Preview

```text
   ╔═════════════════════════════════════════╗
   ║    SHIFAT's SIMPLE VIDEO DOWNLOADER     ║
   ║        easy · fast · reliable           ║
   ╚═════════════════════════════════════════╝

              🔗 YouTube detected

   ╔═════════════════════════════════════════╗
   ║        1. Video        [1080p]          ║
   ║        2. Audio MP3    [Highest]        ║
   ║        3. Choose Quality                ║
   ╚═════════════════════════════════════════╝

      🎬 Video mode — 1080p

      🔎 Extracting
      🧩 Preparing stream
      📥 Downloading

      🎬 Your Video Title Appears Here

   [██████████░░░░░░░░]  55% ⚡7.1MiB/s ⏱00:12

      🔧 Merging video & audio
      🖼 Embedding thumbnail
      📦 Finalizing

   ╔═══════════════════════════════════════════╗
   ║          ✅  DOWNLOAD COMPLETE            ║
   ╚═══════════════════════════════════════════╝
```

---

## ⚡ Install (one command)

Open **Termux** and paste this single line:

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/TRxSHIFAT/SSV-Downloader/main/install.sh)
```

> 📱 **Using Termux from F-Droid or GitHub is strongly recommended.** The Play Store version is outdated and package installs fail.

### 🔧 What the installer does for you

| Step | Action |
|:---:|---|
| 1️⃣ | Asks for **storage permission** (`termux-setup-storage`) |
| 2️⃣ | Updates Termux (`pkg update && pkg upgrade`) — this prevents the ffmpeg *"CANNOT LINK EXECUTABLE"* error |
| 3️⃣ | Installs `python` `ffmpeg` `deno` `atomicparsley` `gawk` `curl` `termux-api` |
| 4️⃣ | Installs / updates **yt-dlp** with pip |
| 5️⃣ | Places the downloader at `~/bin/termux-url-opener` and makes it executable |
| 6️⃣ | Copies `cookies.txt` from Downloads if you have one, then prints the installed versions |

🔄 **To update later**, just run the same command again. (Your previous opener is saved as `termux-url-opener.bak`.)

<details>
<summary>🧰 <b>Manual installation (if you prefer)</b></summary>

```bash
termux-setup-storage
pkg update -y && pkg upgrade -y
pkg install -y python ffmpeg deno atomicparsley gawk curl termux-api
pip install -U yt-dlp --break-system-packages

mkdir -p ~/bin
curl -fsSL https://raw.githubusercontent.com/TRxSHIFAT/SSV-Downloader/main/termux-url-opener -o ~/bin/termux-url-opener
chmod +x ~/bin/termux-url-opener
```

Or clone the repo and run the local installer:

```bash
pkg install -y git
git clone https://github.com/TRxSHIFAT/SSV-Downloader.git
cd SSV-Downloader && bash install.sh
```

</details>

### 🧾 Requirements

- 📱 Android phone with **Termux** (F-Droid / GitHub build)
- 🌐 Internet connection
- 🔔 *(Optional)* **Termux:API** app for notifications
- 🍪 *(Recommended for YouTube)* a `cookies.txt` — see the next section

---

## 🍪 Cookies guide (YouTube)

YouTube often shows **"Sign in to confirm you're not a bot"** to downloaders. Giving yt-dlp your browser cookies solves it. Other sites (Facebook public videos, TikTok, etc.) usually work without cookies, but some private/age-restricted/login-only content needs them too.

### 📋 Steps (on your phone)

1. 🦊 Install **Firefox for Android** (it supports add-ons).
2. 🧩 In Firefox, open **Add-ons** and install **"Get cookies.txt LOCALLY"**.
3. 🔑 Open **youtube.com** in Firefox and **log in**.
   > ⚠️ Strongly recommended: use a **secondary / throwaway Google account**, not your main one. Automated downloading with an account can occasionally get it flagged.
4. 🍪 While on youtube.com, tap the add-on → **Export** → save the file as **`cookies.txt`** into your phone's **Downloads** folder.
5. ✅ Run the installer again — it automatically copies `cookies.txt` to `~/cookies.txt`.
   Or copy it yourself:

   ```bash
   cp ~/storage/downloads/cookies.txt ~/cookies.txt
   ```
6. 🗑 *(Good habit)* Delete the copy in Downloads after copying:

   ```bash
   rm ~/storage/downloads/cookies.txt
   ```

The script uses `~/cookies.txt` automatically whenever the file exists. If the bot-check comes back after a few weeks, **export fresh cookies and repeat steps 4–5** (cookies expire).

### 🔒 Security — read this

> 🚨 `cookies.txt` contains your **login session**. Treat it like a password.
> - **Never** upload it to GitHub or share it with anyone.
> - This repo's `.gitignore` already blocks `cookies.txt`, but double-check before every commit.

---

## 📱 How to use

### ▶️ Normal use (Share Sheet)

1. Open any app with a video — YouTube, Facebook, Instagram, TikTok, browser…
2. Tap **Share** → choose **Termux**.
3. Termux opens and detects the site. You have **5 seconds** to press:

| Key | Mode |
|:---:|---|
| `1` | 🎬 **Video** in your saved default quality (default **1080p**) |
| `2` | 🎵 **Audio MP3** (highest quality, with cover art) |
| `3` | 🎚 **Choose quality** — pick from the heights that exist; saved as the new default |
| *(nothing)* | Starts like `1` automatically |

4. Watch the progress bar. When you see **✅ DOWNLOAD COMPLETE**, the window closes by itself.

### 📂 Where are my files?

```text
Internal storage/
└── Download/
    └── SSV DOWNLOAD/
        ├── My Video.mp4            ← videos
        └── Audio/
            └── My Song.mp3         ← audio
```

### ⌨️ Run manually from Termux (optional)

```bash
~/bin/termux-url-opener "https://youtube.com/watch?v=XXXXXXXXXXX"
```

---

## ⚙️ Configuration

| What | How |
|---|---|
| 📁 **Change the save folder** | Edit `BASE_SAVE_DIR` at the top of `~/bin/termux-url-opener` (default `~/storage/downloads/SSV DOWNLOAD`) |
| 🎚 **Change the default quality** | Use menu option `3`, or write a number into `~/.config/ytdl-downloader/quality.conf` (e.g. `720`) |
| 📏 **Progress bar width** | Edit `BAR_WIDTH` (default `18`) |
| 🔁 **Re-download a video you already have** | Delete the file, then share the link again (self-healing archive), or remove its line from `~/.config/ytdl-downloader/video-archive.txt` / `audio-archive.txt` |
| 📜 **See the last log** | `cat ~/.cache/ytdl-tmp/last-run.log` |

---

## 🧠 How it works

```mermaid
flowchart TD
    A["📤 Share link to Termux"] --> B["🍪 Copy cookies to a temp file"]
    B --> C["🔎 Pre-check with yt-dlp -j: site, video ID, available heights, title"]
    C --> D["🎛 5-second menu: Video / MP3 / Choose quality"]
    D --> E{"♻️ Already in archive and file still exists?"}
    E -- "Yes" --> F["✅ Already Downloaded"]
    E -- "No / file missing" --> G["📥 yt-dlp downloads into private cache folder"]
    G --> H["🔧 ffmpeg merges video + audio"]
    H --> I["🖼 Thumbnail and metadata embedded"]
    I --> J["📦 File moved to Download/SSV DOWNLOAD and recorded"]
    J --> K["✅ Complete box + notification"]
```

### 🧩 Main building blocks

| Function / part | What it does |
|---|---|
| `check_storage` | Stops early when free space is under ~500 MB |
| `notify` | Sends a Termux notification in the background with a timeout, so a stuck Termux:API can never freeze the window |
| **Pre-check** (`yt-dlp -j`) | Reads the extractor name, video ID, title and every available height *before* downloading |
| `platform_name` | Turns the extractor key into a friendly name (YouTube, Facebook, TikTok…) |
| `choose_height` | Picks the best height ≤ your preference; if none exists, the lowest available |
| **Archive + map files** | `video-archive.txt` / `audio-archive.txt` (yt-dlp's archive) and `*-map.txt` (ID → filename) power duplicate detection and self-healing |
| `NAME_ARGS` | Hashtag removal for all sites; Facebook-only view/reaction/uploader cleanup; filename capped at 150 bytes |
| `MOVE_ARGS` | After finishing, moves the file from the cache to Downloads and writes the map entry |
| `classify_line` / `show_stage` | Reads yt-dlp's output and prints one friendly stage line per phase (never twice) |
| `show_title` | Prints the bold title above the bar (per item, so playlists show each title) |
| `draw_bar` + `human_size/speed/eta` + `percent_color` | Draws the live coloured progress bar, speed and ETA on a single line |
| **Result box** | Green *COMPLETE* or red *FAILED* with a short reason and the log path |

### 🗂 Files used

| Path | Purpose |
|---|---|
| `~/bin/termux-url-opener` | The downloader (Termux runs it for every shared link) |
| `~/cookies.txt` | Your exported cookies (optional, private) |
| `~/.config/ytdl-downloader/` | Archives, filename map, saved quality |
| `~/.cache/ytdl-tmp/` | Temporary downloads and `last-run.log` |

---

## 🛠 Troubleshooting

| Problem | Fix |
|---|---|
| 🤖 *"Sign in to confirm you're not a bot"* | Add / refresh your cookies → [Cookies guide](#-cookies-guide-youtube) |
| ❌ *"ffmpeg is not installed"* / merge fails with `Errno 2` | `pkg upgrade -y && pkg install -y ffmpeg` |
| 💥 ffmpeg: `CANNOT LINK EXECUTABLE … __ndk1 …` | Packages are out of sync: run `pkg upgrade -y` first, then `pkg install -y ffmpeg`. If it persists, install the latest Termux from F-Droid/GitHub |
| ⚠️ *"yt-dlp version is older than 90 days"* | `pip install -U yt-dlp --break-system-packages` (or re-run the installer) |
| 📛 *"File name too long"* | Already handled (150-byte cap). Make sure you have the latest script |
| 🪟 Window stays open after completion | Update to the latest script — notifications now run detached with a timeout |
| 💾 *"Low storage"* | Free at least ~500 MB |
| 🔒 `Permission denied` on `install.sh` | Use the one-line install command, or `cp` the file to `~/` first |
| 🐢 Slow / failing on weak network | Just share again — retries and resume are built in |
| 🎵 No cover art in MP3/MP4 | Make sure `atomicparsley` and `ffmpeg` are installed |

---

## 🚧 Known limitations

- 🌐 Some sites need cookies or login for certain videos.
- 📃 For **playlist links**, the pre-check inspects only the first item (downloads follow yt-dlp's normal playlist behaviour).
- 🔴 Live streams are not a supported use case yet.
- 🔄 Websites change often — keep **yt-dlp updated** (re-run the installer).

---

## 🤖 The vibe coding story

This project is a proper example of **vibe coding** — building software by *describing what you want in plain language* and iterating with an AI, instead of writing every line by hand.

| 🧑‍💻 SHIFAT (human) | 🤖 Claude by Anthropic (AI) |
|---|---|
| 💡 Came up with **the idea**: a one-tap, share-menu downloader | ✍️ Wrote and rewrote the **Bash/Python code** |
| 🎨 Directed the **design**: colours, bold stage messages, quick menu, title line, English UI | 🔍 Helped **debug** every error pasted back from the phone |
| 🧪 **Tested every build on a real phone** and reported each bug (bot-check, Errno 14, long Bengali filenames, ffmpeg linking…) | 🧰 Proposed fixes: temp-then-move, self-healing archive, byte-safe filenames, Facebook-only filter |
| ✅ Made the product decisions (what to keep, what to drop) | 📚 Wrote this README and the installer |

The result was shaped by **many small rounds** of *"it broke → here's the screenshot → fix it"*. Every feature in this repo exists because a real problem happened on a real device.

> 🤝 **Honesty note:** the code was written with heavy AI assistance, then tested and steered by a human. Please review scripts before running them on your device — as you should with any script from the internet.

---

## 🇧🇩 Love from Bangladesh

<div align="center">

### Made with ❤️ in Bangladesh 🇧🇩

*বাংলাদেশ থেকে ভালোবাসা সহ।*

</div>

Built by a Bangladeshi developer for everyday Bangladeshi use:

- 🔤 **Bengali titles just work** — filenames are cut by *bytes*, so long Bangla titles never break the download.
- 📘 **Facebook-friendly** — Facebook is hugely popular here, so its messy titles (`34K views · reactions | caption | page`) are cleaned automatically.
- 📶 **Made for mobile data** — retries, resume, and a storage guard for real-world networks and phones.
- 🆓 **Free forever** — MIT licensed, no ads, no tracking, no accounts.

---

<details>
<summary>🇧🇩 <b>বাংলায় সংক্ষেপে (Quick guide in Bangla)</b></summary>

### ⚡ ইনস্টল (মাত্র ১টি কমান্ড)

Termux (F-Droid/GitHub ভার্সন) খুলে এই লাইনটি পেস্ট করুন:

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/TRxSHIFAT/SSV-Downloader/main/install.sh)
```

এই কমান্ড নিজে থেকেই স্টোরেজ পারমিশন নেবে, সব প্রয়োজনীয় প্যাকেজ (`python`, `ffmpeg`, `deno`, `atomicparsley` ইত্যাদি) ও `yt-dlp` ইনস্টল করবে এবং ডাউনলোডারটি সঠিক জায়গায় বসিয়ে দেবে। পরে আপডেট করতে চাইলে একই কমান্ড আবার চালান।

### 📱 ব্যবহার

1. যেকোনো অ্যাপ থেকে ভিডিওর লিংক **Share** করুন → **Termux** বেছে নিন।
2. ৫ সেকেন্ডের মধ্যে চাপুন: `1` ভিডিও · `2` MP3 অডিও · `3` কোয়ালিটি বাছাই (কিছু না চাপলে ভিডিও নামবে)।
3. **✅ DOWNLOAD COMPLETE** দেখালে ফাইল পাবেন `Download/SSV DOWNLOAD` ফোল্ডারে (অডিও থাকবে `Audio` ফোল্ডারে)।

### 🍪 কুকি তৈরির ধাপ (YouTube-এর জন্য)

1. ফোনে **Firefox** ইনস্টল করুন এবং **"Get cookies.txt LOCALLY"** অ্যাড-অন যোগ করুন।
2. Firefox-এ youtube.com-এ লগইন করুন (সম্ভব হলে **আলাদা/সেকেন্ডারি অ্যাকাউন্ট** ব্যবহার করুন)।
3. youtube.com খোলা অবস্থায় অ্যাড-অন থেকে **Export** করে `cookies.txt` নামে **Downloads** ফোল্ডারে সেভ করুন।
4. ইনস্টল কমান্ডটি আবার চালান, অথবা: `cp ~/storage/downloads/cookies.txt ~/cookies.txt`
5. কপি হয়ে গেলে Downloads থেকে ফাইলটি মুছে দিন।

> 🚨 `cookies.txt` আপনার লগইন সেশন — এটা পাসওয়ার্ডের মতো গোপন রাখুন। **কখনো GitHub-এ আপলোড বা কাউকে শেয়ার করবেন না।**

</details>

---

## ⚖️ Disclaimer

This tool is for **personal use**. Please respect **copyright law**, the **terms of service** of each website, and the rights of creators. Download only content you have the right to save. The author is not responsible for misuse.

## 🙏 Credits & Acknowledgements

- 🎥 [**yt-dlp**](https://github.com/yt-dlp/yt-dlp) — the engine that makes everything possible
- 🎞 [**FFmpeg**](https://ffmpeg.org/) — merging and converting
- 🧪 [**Termux**](https://termux.dev/) — the terminal that makes this phone-friendly
- 🦕 [**Deno**](https://deno.com/) — solves YouTube's JavaScript challenges
- 🏷 [**AtomicParsley**](https://github.com/wez/atomicparsley) — embeds cover art
- 🤖 [**Claude**](https://www.anthropic.com/claude) by Anthropic — coding partner in this vibe-coding journey

## 🤝 Contributing

Found a bug or have an idea? **Issues and pull requests are welcome!** When reporting a bug, please include your Termux version, what site you tried, and the contents of `~/.cache/ytdl-tmp/last-run.log` — but **remove any private info first**.

## 📄 License

Released under the **MIT License** — see [`LICENSE`](LICENSE).

<div align="center">

<br>

### ⭐ If this saved you time, give the repo a star!

**Made with ❤️ in Bangladesh 🇧🇩 by SHIFAT — idea & testing · vibe coded with Claude**

</div>
