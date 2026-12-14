#!/data/data/com.termux/files/usr/bin/bash
# ─────────────────────────────────────────────────────────────────────────────
#  SSV — SHIFAT's Simple Video Downloader · one-command installer for Termux
#
#  Usage (paste in Termux):
#    bash <(curl -fsSL https://raw.githubusercontent.com/TRxSHIFAT/SSV-Downloader/main/install.sh)
#
#  Re-running this command later also updates everything (packages, yt-dlp,
#  and the downloader itself).
# ─────────────────────────────────────────────────────────────────────────────

GH_USER="TRxSHIFAT"
GH_REPO="SSV-Downloader"
GH_BRANCH="main"
RAW="https://raw.githubusercontent.com/${GH_USER}/${GH_REPO}/${GH_BRANCH}"

BOLD=$'\033[1m'; DIM=$'\033[2m'; GREEN=$'\033[1;32m'; YELLOW=$'\033[1;33m'
RED=$'\033[1;31m'; CYAN=$'\033[1;36m'; WHITE=$'\033[1;37m'; RESET=$'\033[0m'
step() { printf "\n${CYAN}${BOLD}[%s]${RESET} ${BOLD}%s${RESET}\n" "$1" "$2"; }
ok()   { printf "${GREEN}  ✔ %s${RESET}\n" "$1"; }
warn() { printf "${YELLOW}  ⚠ %s${RESET}\n" "$1"; }
die()  { printf "${RED}  ✗ %s${RESET}\n" "$1"; exit 1; }

printf "\n${CYAN}${BOLD}   ╔═════════════════════════════════════════╗${RESET}\n"
printf "${CYAN}${BOLD}   ║${RESET}  ${WHITE}${BOLD}  SHIFAT's SIMPLE VIDEO DOWNLOADER${RESET} ${CYAN}${BOLD}    ║${RESET}\n"
printf "${CYAN}${BOLD}   ║${RESET}   ${DIM}   installer · made with ❤ in 🇧🇩${RESET}      ${CYAN}${BOLD} ║${RESET}\n"
printf "${CYAN}${BOLD}   ╚═════════════════════════════════════════╝${RESET}\n"

[ -d "/data/data/com.termux" ] || die "This installer is for Termux on Android."

# 1) Storage permission (needed for ~/storage/downloads)
step "1/6" "Storage permission"
if [ ! -d "$HOME/storage/downloads" ]; then
    termux-setup-storage
    for _ in $(seq 1 30); do [ -d "$HOME/storage/downloads" ] && break; sleep 1; done
fi
[ -d "$HOME/storage/downloads" ] && ok "Storage ready" || warn "Storage not granted yet — allow it, then run this installer again"

# 2) System update (prevents the ffmpeg 'CANNOT LINK EXECUTABLE' libc++ error)
step "2/6" "Updating Termux packages"
export DEBIAN_FRONTEND=noninteractive
pkg update -y || warn "pkg update reported a problem"
pkg upgrade -y -o Dpkg::Options::="--force-confold" || warn "pkg upgrade reported a problem"

# 3) Required packages
step "3/6" "Installing packages"
pkg install -y python ffmpeg deno atomicparsley gawk curl termux-api || die "Package install failed — run 'pkg upgrade' and try again"

# 4) yt-dlp (pip version, always latest)
step "4/6" "Installing / updating yt-dlp"
pip install -U yt-dlp --break-system-packages || die "yt-dlp install failed"

# 5) Place the downloader at ~/bin/termux-url-opener (Termux's Share Sheet hook)
step "5/6" "Installing the downloader"
mkdir -p "$HOME/bin"
DEST="$HOME/bin/termux-url-opener"
SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" 2>/dev/null && pwd)"
TMPF="$(mktemp)"
if [ -n "$SRC_DIR" ] && [ -f "$SRC_DIR/termux-url-opener" ]; then
    cp "$SRC_DIR/termux-url-opener" "$TMPF"
    ok "Using the local termux-url-opener file"
else
    [ "$GH_USER" = "TRxSHIFAT" ] && die "Set GH_USER at the top of install.sh to your GitHub username"
    curl -fsSL "$RAW/termux-url-opener" -o "$TMPF" || die "Could not download termux-url-opener from GitHub ($RAW)"
    ok "Downloaded the latest termux-url-opener from GitHub"
fi
sed -i 's/\r$//' "$TMPF"
head -1 "$TMPF" | grep -q '^#!' || die "Downloaded file looks wrong (no shebang line)"
[ -f "$DEST" ] && cp "$DEST" "$DEST.bak"
mv "$TMPF" "$DEST" && chmod +x "$DEST"
[ -x "$DEST" ] && ok "Installed: ~/bin/termux-url-opener" || die "Could not install the downloader"

# 6) Cookies (optional but recommended for YouTube) + final check
step "6/6" "Final checks"
if [ ! -f "$HOME/cookies.txt" ] && [ -f "$HOME/storage/downloads/cookies.txt" ]; then
    cp "$HOME/storage/downloads/cookies.txt" "$HOME/cookies.txt" && ok "cookies.txt copied from Downloads to ~/cookies.txt"
fi
if [ -f "$HOME/cookies.txt" ]; then
    ok "cookies.txt found"
else
    warn "No ~/cookies.txt — YouTube may ask for a bot-check. Export cookies.txt into Downloads, then run this installer again (see README)"
fi

printf "\n"
if ffmpeg -version >/dev/null 2>&1; then
    printf "  ffmpeg:   %s\n" "$(ffmpeg -version 2>/dev/null | head -1)"
else
    warn "ffmpeg did not run — try: pkg upgrade -y && pkg install -y ffmpeg"
fi
printf "  yt-dlp:   %s\n" "$(yt-dlp --version 2>/dev/null || echo MISSING)"
printf "  deno:     %s\n" "$(deno --version 2>/dev/null | head -1 || echo MISSING)"
command -v AtomicParsley >/dev/null 2>&1 && ok "AtomicParsley found" || warn "AtomicParsley missing (thumbnail embedding will not work)"

printf "\n${GREEN}${BOLD}✅ Done.${RESET} Share a link from any app → ${BOLD}Termux${RESET} to start downloading.\n"
printf "${YELLOW}  Tip:${RESET} for notifications, also install the Termux:API app.\n\n"
