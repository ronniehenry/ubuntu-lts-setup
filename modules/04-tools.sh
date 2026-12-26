#!/usr/bin/env bash
# 04-tools.sh — Prerequisites for building and installing development tools
set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "${SCRIPT_DIR}/lib/common.sh"

log_section "Tools"

# Ensure prerequisites are present before any download/install steps.
apt_install software-properties-common build-essential git curl wget gpg apt-transport-https
apt_install gnome-shell-extension-manager gnome-tweaks software-properties-gtk

log_info "Tools step complete"
