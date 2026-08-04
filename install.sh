#!/usr/bin/env bash

set -e

# ==============================
# BOYNESIA CLOUD Theme Installer
# Version : 1.0.0
# ==============================

THEME_REPO="https://github.com/Boynesia/boynesia-theme/archive/refs/heads/main.zip"
PANEL_DIR="/var/www/pterodactyl"
TMP_DIR="/tmp/boynesia-theme"
BACKUP_DIR="/var/backups/pterodactyl-$(date +%F-%H%M%S)"

RED='\033[1;31m'
GREEN='\033[1;32m'
BLUE='\033[1;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

clear

echo -e "${BLUE}"
echo "========================================="
echo "      BOYNESIA CLOUD INSTALLER"
echo "========================================="
echo -e "${NC}"

# Root Check
if [[ $EUID -ne 0 ]]; then
    echo -e "${RED}Jalankan installer sebagai root!${NC}"
    exit 1
fi

# Panel Check
if [[ ! -d "$PANEL_DIR" ]]; then
    echo -e "${RED}Folder Pterodactyl tidak ditemukan!${NC}"
    exit 1
fi

echo -e "${GREEN}✓ Panel ditemukan${NC}"

cd "$PANEL_DIR"

echo -e "${YELLOW}→ Maintenance Mode${NC}"
php artisan down || true

echo -e "${YELLOW}→ Backup${NC}"
mkdir -p "$BACKUP_DIR"
cp -r public "$BACKUP_DIR/" 2>/dev/null || true
cp -r resources "$BACKUP_DIR/" 2>/dev/null || true

echo -e "${YELLOW}→ Download Theme${NC}"
rm -rf "$TMP_DIR"
mkdir -p "$TMP_DIR"

curl -L "$THEME_REPO" -o "$TMP_DIR/theme.zip"

unzip -oq "$TMP_DIR/theme.zip" -d "$TMP_DIR"

THEME_FOLDER=$(find "$TMP_DIR" -maxdepth 1 -type d -name "boynesia-theme-*")

echo -e "${YELLOW}→ Install Theme${NC}"

cp -rf "$THEME_FOLDER/public/"* public/ 2>/dev/null || true
cp -rf "$THEME_FOLDER/resources/"* resources/ 2>/dev/null || true

echo -e "${YELLOW}→ Clear Cache${NC}"

php artisan optimize:clear

if command -v npm >/dev/null 2>&1; then
    npm install
    npm run build
fi

chown -R www-data:www-data "$PANEL_DIR"

php artisan up

echo
echo -e "${GREEN}========================================="
echo " BOYNESIA CLOUD berhasil diinstall!"
echo " Backup : $BACKUP_DIR"
echo "========================================="
echo -e "${NC}"
