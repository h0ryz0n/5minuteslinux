# Minimal/Lightweight Machine Monitoring & Alerting

Modular alerting setup for Linux servers/homelabs using native tools and shell scripts via Push Providers (UPPush, ntfy, Gotify) or chat bots (Telegram).

---

## 0. Base Configuration

Store environment variables in `/etc/local/` (FHS-compliant, isolated from package manager files).

As `root`:

```bash
mkdir -p /etc/local && chmod 750 /etc/local
touch /etc/local/notify.env && chmod 600 /etc/local/notify.env
```

```ini
# /etc/local/notify.env
# Environment variables for all system notifications & alerts

# Push notifications provider
NOTIFY_PUSH_WEBHOOK_URL="https://example.com"

# Telegram Bot settings (#todo)
# TELEGRAM_BOT_TOKEN="123456789:ABCdefGHIjklMNOpqrSTUvwxYZ"
# TELEGRAM_CHAT_ID="987654321"
```

*(Unset/commented variables disable the respective channel; multiple channels can run concurrently).*

---

## Roadmap

### 1. Centralized Alert Dispatcher
- [ ] `/usr/local/sbin/send-alert` reading `/etc/local/notify.env`.

### 2. OS Automatic Updates (`unattended-upgrades`)
- [ ] Security & minor updates config (Debian/Ubuntu).
- [ ] `apt-daily-upgrade.service` post-hook.

### 3. Application & Infrastructure Checks *(Future)*
- [ ] Nextcloud minor/security updates (`updater.phar` wrapper).
- [ ] Disk space threshold (`df` check).
- [ ] OPNsense firmware updates.
