#!/usr/bin/env bash
# 00-system-update.sh — add multiverse repos, apt update, full upgrade, and autoremove orphaned packages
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

log_section "System update"

sudo apt-get update
sudo apt-get upgrade -y

log_info "Removing orphaned packages"
sudo apt-get autoremove -y

log_info "apt update/upgrade/autoremove complete"
