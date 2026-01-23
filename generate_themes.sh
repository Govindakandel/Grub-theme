#!/usr/bin/env bash
set -e

# ===============================
# GCODER GRUB THEME GENERATOR
# ONE THEME PER IMAGE
# ===============================

BASE_DIR="base"
THEMES_DIR="themes"
VARIANTS_DIR="variants"

GREEN="\033[0;32m"
RED="\033[0;31m"
RESET="\033[0m"

# -------------------------------
# Check base
# -------------------------------
for file in theme.txt Fira_Code.pf2 Pacifico-Boot.pf2; do
  if [[ ! -f "${BASE_DIR}/${file}" ]]; then
    echo -e "${RED}✖ Missing ${file} in base/${RESET}"
    exit 1
  fi
done

# -------------------------------
# Loop over all images in variants/
# -------------------------------
shopt -s nullglob
for img in "${VARIANTS_DIR}"/*.{png,jpg,jpeg}; do
  [[ -f "$img" ]] || continue

  IMG_NAME=$(basename "$img")
  THEME_NAME="${IMG_NAME%.*}"       # strip extension
  OUTPUT_DIR="${THEMES_DIR}/${THEME_NAME}"

  echo -e "${GREEN}▶ Generating theme: ${THEME_NAME} from ${IMG_NAME}${RESET}"

  # Clean / create output folder
  rm -rf "$OUTPUT_DIR"
  mkdir -p "$OUTPUT_DIR"

  # Copy base files
  cp "${BASE_DIR}/theme.txt" "$OUTPUT_DIR/"
  cp "${BASE_DIR}/Fira_Code.pf2" "$OUTPUT_DIR/"
  cp "${BASE_DIR}/Pacifico-Boot.pf2" "$OUTPUT_DIR/"

  # Copy image and rename as background
  cp "$img" "$OUTPUT_DIR/$IMG_NAME"

  # Update theme.txt desktop-image
  sed -i "s|^desktop-image:.*|desktop-image: \"$IMG_NAME\"|" "$OUTPUT_DIR/theme.txt"

  echo -e "${GREEN}✔ Theme ${THEME_NAME} created with background ${IMG_NAME}${RESET}"
done

echo -e "${GREEN}✔ All variant themes generated in ${THEMES_DIR}/${RESET}"
echo
echo "To install a theme:"
echo "  sudo cp -r themes/<theme-name> /boot/grub/themes/"
echo "  sudo nano /etc/default/grub"
echo "  GRUB_THEME=\"/boot/grub/themes/<theme-name>/theme.txt\""
echo "  sudo update-grub"
