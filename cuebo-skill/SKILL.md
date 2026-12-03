---
name: sidebot
description: Control and troubleshoot SideBot on iPhone (Minis / rootshell): check status, refresh sideloaded apps, enable JIT, manage App IDs, browse/install .ipa from repos, and restart or update SideBot over SSH.
---

# SideBot Control Skill (for Cuebo)

SideBot runs locally on iPhone (`http://127.0.0.1:8080` in Minis/local mode) and can also be managed via SSH in Open Minis (`~/sidebot`).

## 1. Local HTTP API (`http://127.0.0.1:8080/miniapp-api`)

Every request is a `POST` with JSON body containing `"action"` (and `"token"` if configured in `sidebot.html?t=...` — leave empty if local mode has no token):

### Check state, apps & App IDs
```bash
curl -s -X POST http://127.0.0.1:8080/miniapp-api \
  -H 'Content-Type: application/json' \
  -d '{"action":"state"}'
```

### List installed sideloaded apps
```bash
curl -s -X POST http://127.0.0.1:8080/miniapp-api \
  -H 'Content-Type: application/json' \
  -d '{"action":"installed_apps"}'
```

### Refresh all sideloaded apps
```bash
curl -s -X POST http://127.0.0.1:8080/miniapp-api \
  -H 'Content-Type: application/json' \
  -d '{"action":"refresh_all"}'
```

### Enable JIT for an app (by bundle ID)
```bash
curl -s -X POST http://127.0.0.1:8080/miniapp-api \
  -H 'Content-Type: application/json' \
  -d '{"action":"tool_jit","bundle":"com.example.app"}'
```

### Launch / auto-switch slot + optional JIT (via `/launch-api/`)
If all 3 sideloading slots are full, SideBot automatically swaps out an inactive app and launches the target:
```bash
curl -s "http://127.0.0.1:8080/launch-api/com.example.app?jit=1"
```

### Search repo catalog & check updates
```bash
curl -s -X POST http://127.0.0.1:8080/miniapp-api \
  -H 'Content-Type: application/json' \
  -d '{"action":"search_programs","query":"Delta"}'
```

## 2. Managing SideBot over SSH (Open Minis)

When connected via SSH to Open Minis on iPhone:

- **Check if SideBot is running:**
  ```sh
  ps aux | grep telegram_iloader_bot
  ```
- **View latest logs:**
  ```sh
  tail -n 60 ~/sidebot/bot.log
  ```
- **Start / restart SideBot:**
  ```sh
  cd ~/sidebot && sh start.sh
  ```
- **Check current version vs GitHub:**
  ```sh
  curl -fsSL https://raw.githubusercontent.com/Sideb0t/Sidebot/main/version.json
  ```
- **Check LocalDevVPN / tunnel status via API:**
  ```bash
  curl -s -X POST http://127.0.0.1:8080/miniapp-api \
    -H 'Content-Type: application/json' \
    -d '{"action":"vpn_check"}'
  ```

## Notes
- Installing and refreshing `.ipa` apps requires **LocalDevVPN** connected and **Wi-Fi** (or 5G Cellular Refresh enabled in SideBot Settings).
- Free Apple Developer accounts allow **3 active apps** and **10 App IDs** per 7 days.
