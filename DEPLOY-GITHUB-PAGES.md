# Deploy Command Center to GitHub Pages

## 1) Create repo and push
```bash
cd /Users/jsg/.openclaw/workspace/command-center

git init
git add .
git commit -m "Initial Command Center (mobile-first)"

# create repo (if gh available)
gh repo create command-center --public --source . --remote origin --push

# if repo already exists, use:
# git remote add origin https://github.com/jgray4567/command-center.git
# git branch -M main
# git push -u origin main
```

## 2) Enable Pages
In GitHub repo:
- Settings -> Pages
- Build and deployment: **Deploy from a branch**
- Branch: **main** / **/(root)**
- Save

Your site URL will look like:
`https://jgray4567.github.io/command-center/`

## 3) Make 12-hour updates publish online
After repo is live, run updater+push script:
```bash
bash /Users/jsg/.openclaw/workspace/command-center/scripts/publish-update.sh
```

This script:
1. updates `data/status.json`
2. commits if changed
3. pushes to `main`

## 4) Hook automation
Update your 12-hour cron job command to:
```bash
bash /Users/jsg/.openclaw/workspace/command-center/scripts/publish-update.sh
```

## 5) iPhone usage
- Open site URL in Safari
- Share -> Add to Home Screen
- Launch as app-like PWA
