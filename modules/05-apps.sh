#!/usr/bin/env bash
# 05-apps.sh — media apps, utilities
set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "${SCRIPT_DIR}/lib/common.sh"

log_section "Applications"

# ---- apt-available creative/media/utility apps ------------------------------
apt_install vlc transmission-gtk

# Embellish — GTK4/libadwaita Nerd Font installer/manager (install, remove,
# update Nerd Fonts). This is a GUI app; open it afterwards to pick which
# Nerd Fonts you actually want (e.g. for terminal/Zed/VS Code use).
flatpak_install io.github.getnf.embellish

log_info "Apps step complete"
