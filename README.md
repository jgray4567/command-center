# Command Center (iPhone-optimized)

## Run locally
```bash
cd /Users/jsg/.openclaw/workspace/command-center
python3 -m http.server 8080
```
Open: `http://<your-mac-ip>:8080` from iPhone on same network.

## Why it feels good on iPhone
- mobile-first layout
- large touch targets
- sticky top bar + bottom nav
- safe-area support (notch/home bar)
- compact KPI cards

## Update status file
```bash
bash scripts/update-status.sh
```

## PWA / iPhone Home Screen
- Open in Safari on iPhone
- Share -> Add to Home Screen
- App launches full-screen (standalone)

## 12-hour auto-update
Configured job: **Command Center 12h Status Update**
- Cron: `0 */12 * * *` (America/New_York)
- Runs: `scripts/update-status.sh`
