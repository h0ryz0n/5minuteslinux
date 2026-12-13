#!/bin/bash

# Headless Nextcloud CLI updater with step-by-step push notification status.
# To be used as root, on cron or init daemon.

set -euo pipefail

# --- Configuration ---
NC_DIR="/var/www/nextcloud"
WEB_USER="www-data"
ENDPOINT="https://example.com/push-endpoint"

# --- Status Tracking & Exit Notification ---
UPDATER="FAIL"; UPGRADE="FAIL"; APPS="FAIL"; STATUS="FAIL"

# Send summary alert on script exit (runs on both success and failure)
trap 'curl -s "$ENDPOINT" -d "Updater: $UPDATER | Upgrade: $UPGRADE | Apps: $APPS | Status: $STATUS" > /dev/null || true' EXIT

# 1. Core update
sudo -u "$WEB_USER" php "$NC_DIR/updater/updater.phar" --no-interaction && UPDATER="OK"

# 2. Database upgrade & schema optimizations
sudo -u "$WEB_USER" php "$NC_DIR/occ" upgrade
sudo -u "$WEB_USER" php "$NC_DIR/occ" db:add-missing-indices
sudo -u "$WEB_USER" php "$NC_DIR/occ" db:add-missing-columns
sudo -u "$WEB_USER" php "$NC_DIR/occ" db:add-missing-primary-keys
UPGRADE="OK"

# 3. App updates
sudo -u "$WEB_USER" php "$NC_DIR/occ" app:update --all && APPS="OK"

# 4. Disable maintenance mode & fetch active version
sudo -u "$WEB_USER" php "$NC_DIR/occ" maintenance:mode --off
RAW_VER=$(sudo -u "$WEB_USER" php "$NC_DIR/occ" status | awk -F': ' '/versionstring:/ {print "v"$2}')
STATUS="${RAW_VER:-FAIL}"
