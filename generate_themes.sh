#!/bin/bash
set -e

BASE_DIR="base"
VARIANTS_DIR="variants"
RELEASES_DIR="releases"

GREEN='\033[0;32m'
NC='\033[0m'

echo -e "${GREEN}Generating theme releases from variants...${NC}"

rm -rf "$RELEASES_DIR"
mkdir -p "$RELEASES_DIR"

# Loop over each PNG file in variants
for variant_img in "$VARIANTS_DIR"/*.png; do
    [ -f "$variant_img" ] || continue
    variant_name=$(basename "$variant_img" .png)
    echo -e "${GREEN}Creating theme for variant: $variant_name${NC}"

    # Copy base to release folder
    THEME_RELEASE_DIR="$RELEASES_DIR/$variant_name"
    cp -r "$BASE_DIR" "$THEME_RELEASE_DIR"

    # Replace background.png
    cp "$variant_img" "$THEME_RELEASE_DIR/background.png"

    # Create zip release
    pushd "$RELEASES_DIR" > /dev/null
    zip -r "${variant_name}.zip" "$variant_name"
    popd > /dev/null

    echo -e "${GREEN}Release created: $RELEASES_DIR/${variant_name}.zip${NC}"
done

echo -e "${GREEN}All variants processed!${NC}"
