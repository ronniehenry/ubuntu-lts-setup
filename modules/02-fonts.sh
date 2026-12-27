#!/usr/bin/env bash
# 02-fonts.sh — Inter (via apt)
#               + Fedora-style font rendering (hinting/antialiasing)
#
# Inter is packaged directly in Ubuntu's "universe" repo as
# fonts-inter, so no manual zip download, no browser, just apt.
set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "${SCRIPT_DIR}/lib/common.sh"

log_section "Add universe, multiverse repositories"

# Make sure 'universe' is enabled — it's on by default on Ubuntu, but
# confirm rather than assume, since the package lives there, not in main.
if ! grep -rEq '^deb .*universe' /etc/apt/sources.list /etc/apt/sources.list.d/*.sources /etc/apt/sources.list.d/*.list 2>/dev/null; then
  log_info "Enabling the 'universe' repo component"
  sudo add-apt-repository -y universe
fi

# Make sure 'multiverse' is enabled
if ! grep -rEq '^deb .*multiverse' /etc/apt/sources.list /etc/apt/sources.list.d/*.sources /etc/apt/sources.list.d/*.list 2>/dev/null; then
  log_info "Enabling the 'multiverse' repo component"
  sudo add-apt-repository -y multiverse
fi

log_section "Inter (apt, universe repo)"

apt_install fonts-inter

log_info "Refreshing font cache"
fc-cache -f >/dev/null 2>&1

log_section "Setting Inter as the system font"

gset org.gnome.desktop.interface font-name 'Inter 11'
gset org.gnome.desktop.interface document-font-name 'Inter 11'
gset org.gnome.desktop.wm.preferences titlebar-font 'Inter Bold 11'
# Monospace stays as-is here on purpose — Inter has no mono
# cut; pair it with whatever Nerd Font via Embellish or any other app
# for terminal/code editor use instead.

log_section "Font rendering (Fedora-style hinting/antialiasing)"
#
# Fedora ships fontconfig defaults close to:
#   antialias: true
#   hinting:   true
#   hintstyle: hintslight
#   rgba:      rgb          (subpixel order; 'rgb' is the common panel order)
#   lcdfilter: lcddefault

FONTCONFIG_DIR="${HOME}/.config/fontconfig"
FONTCONFIG_FILE="${FONTCONFIG_DIR}/fonts.conf"

mkdir -p "$FONTCONFIG_DIR"

if [[ -f "$FONTCONFIG_FILE" ]] && grep -q "ubuntu-font-rendering" "$FONTCONFIG_FILE" 2>/dev/null; then
  log_skip "fontconfig rendering block (already applied)"
else
  log_info "Writing ${FONTCONFIG_FILE}"
  cat <<'EOF' > "$FONTCONFIG_FILE"
<?xml version="1.0"?>
<!DOCTYPE fontconfig SYSTEM "fonts.dtd">
<!-- ubuntu-font-rendering: Fedora-style hinting/antialiasing -->
<fontconfig>
  <match target="font">
    <edit name="antialias" mode="assign"><bool>true</bool></edit>
    <edit name="hinting" mode="assign"><bool>true</bool></edit>
    <edit name="hintstyle" mode="assign"><const>hintslight</const></edit>
    <edit name="rgba" mode="assign"><const>rgb</const></edit>
    <edit name="lcdfilter" mode="assign"><const>lcddefault</const></edit>
  </match>
</fontconfig>
EOF
fi

# GNOME also keeps its own antialiasing/hinting prefs in gsettings, which can
# override fontconfig in some apps (GTK in particular). Align those too.
gset org.gnome.desktop.interface font-antialiasing 'rgba'
gset org.gnome.desktop.interface font-hinting 'slight'

log_info "Fonts step complete. Log out/in (or restart GNOME Shell) for it to fully take effect."
