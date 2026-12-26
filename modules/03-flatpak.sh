#!/usr/bin/env bash
# 03-flatpak.sh — enable Flatpak (Flathub) support
set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "${SCRIPT_DIR}/lib/common.sh"

log_section "Flatpak support"

apt_install flatpak gnome-software-plugin-flatpak

if flatpak remote-list | grep -q '^flathub'; then
  log_skip "Flathub remote"
else
  log_info "Adding Flathub remote"
  flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
fi

log_info "Flatpak prerequisites complete."
