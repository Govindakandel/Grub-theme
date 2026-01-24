#!/bin/bash

set -e

THEME_NAME="anime"
THEME_SRC="./anime"
THEME_DIR="/usr/share/grub/themes/${THEME_NAME}"
GRUB_DEFAULT="/etc/default/grub"

# Colors
GREEN="\033[1;32m"
RED="\033[1;31m"
BLUE="\033[1;36m"
YELLOW="\033[1;33m"
RESET="\033[0m"

msg() {
  case "$1" in
    success) echo -e "${GREEN}$2${RESET}" ;;
    error)   echo -e "${RED}$2${RESET}" ;;
    info)    echo -e "${BLUE}$2${RESET}" ;;
    warn)    echo -e "${YELLOW}$2${RESET}" ;;
    *)       echo "$2" ;;
  esac
}

# Root check
if [[ $EUID -ne 0 ]]; then
  msg error "[!] Run this script as root"
  exit 1
fi

msg success "=== Installing ${THEME_NAME} GRUB Theme ==="

# Prepare theme directory
msg info "[*] Preparing theme directory..."
rm -rf "$THEME_DIR"
mkdir -p "$THEME_DIR"

# Copy theme files
msg info "[*] Copying theme files..."
cp -r "$THEME_SRC/"* "$THEME_DIR"

# Backup grub config
msg info "[*] Backing up GRUB config..."
cp -n "$GRUB_DEFAULT" "${GRUB_DEFAULT}.bak"

# Set GRUB theme
msg info "[*] Setting GRUB theme..."
sed -i '/^GRUB_THEME=/d' "$GRUB_DEFAULT"
echo "GRUB_THEME=\"$THEME_DIR/theme.txt\"" >> "$GRUB_DEFAULT"

# Update grub
msg info "[*] Updating GRUB..."

if command -v update-grub &>/dev/null; then
  update-grub
elif command -v grub-mkconfig &>/dev/null; then
  grub-mkconfig -o /boot/grub/grub.cfg
elif command -v grub2-mkconfig &>/dev/null; then
  if command -v zypper &>/dev/null; then
    grub2-mkconfig -o /boot/grub2/grub.cfg
  elif command -v dnf &>/dev/null; then
    grub2-mkconfig -o /boot/efi/EFI/fedora/grub.cfg
  fi
fi

msg success "=== Done! Reboot to see the new GRUB theme ==="
