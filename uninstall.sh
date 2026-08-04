#!/usr/bin/env bash

set -e

PANEL="/var/www/pterodactyl"

RED='\033[1;31m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

clear

echo "===================================="
echo " BOYNESIA CLOUD Theme Uninstaller"
echo "===================================="

if [ "$EUID" -ne 0 ]; then
    echo -e "${RED}Jalankan sebagai root!${NC}"
    exit 1
fi

cd $PANEL

php artisan down

echo -e "${YELLOW}Mencari backup...${NC}"

BACKUP=$(ls -td /var/backups/pterodactyl-* | head -1)

if [ -z "$BACKUP" ]; then
    echo -e "${RED}Backup tidak ditemukan!${NC}"
    exit 1
fi

cp -rf $BACKUP/public/* public/
cp -rf $BACKUP/resources/* resources/

php artisan optimize:clear

npm install
npm run build

chown -R www-data:www-data .

php artisan up

echo -e "${GREEN}Theme berhasil dihapus!${NC}"
