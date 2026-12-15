# Lightweight Machine Monitoring & Alerting

A modular, lightweight alerting setup for Linux servers and homelab infrastructure. It uses native system tools and simple shell scripts to send notifications via Push Providers (e.g., Nextcloud UPPush, ntfy, Gotify) or chat bots (e.g., Telegram).

---

## 0. Base Configuration

For a small infrastructure or homelab, we will store our environment variables inside `/etc/local/` to remain as adherent as possible to Linux filesystem standards (FHS) while keeping custom configurations isolated from system-managed packages.

As `root`, create the directory and configuration file with strict permissions before adding any sensitive tokens:

```bash
mkdir -p /etc/local && chmod 750 /etc/local
touch /etc/local/notify.env && chmod 600 /etc/local/notify.env
```

Edit `/etc/local/notify.env` and configure your active notification channels:

```ini
# /etc/local/notify.env
# Environment variables for all system notifications & alerts

# Push notifications provider
NOTIFY_PUSH_WEBHOOK_URL="https://tuo-nextcloud.it"

# Telegram Bot settings (#todo)
# TELEGRAM_BOT_TOKEN="123456789:ABCdefGHIjklMNOpqrSTUvwxYZ"
# TELEGRAM_CHAT_ID="987654321"
```

> [!TIP]
> Leaving a variable commented out or empty automatically disables that notification channel. You can enable multiple channels at the same time simply by uncommenting their respective variables.

---

## Roadmap & Modules

### 1. Centralized Alert Dispatcher
- [ ] Create `/usr/local/sbin/send-alert` to read `/etc/local/notify.env` and dispatch messages to active providers.

### 2. OS Automatic Updates (`unattended-upgrades`)
- [ ] Configure security and minor updates on Debian/Ubuntu.
- [ ] Hook `apt-daily-upgrade.service` to trigger an alert upon completion.

### 3. Application & Infrastructure Checks *(Future)*
- [ ] Nextcloud minor & security updates (`updater.phar` wrapper).
- [ ] Disk space threshold monitoring (`df` check).
- [ ] OPNsense firmware update notifications.
