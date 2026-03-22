#!/usr/bin/env bash
set -euo pipefail

STATUS_FILE="/Users/jsg/.openclaw/workspace/command-center/data/status.json"
LEADS_PRIMARY="/Users/jsg/.openclaw/workspace/lead-tracker.csv"
LEADS_FALLBACK="/Users/jsg/.openclaw/workspace/lead-tracker-template.csv"

LEADS_FILE="$LEADS_PRIMARY"
if [ ! -f "$LEADS_FILE" ]; then
  LEADS_FILE="$LEADS_FALLBACK"
fi

python3 - <<PY
import csv, json, datetime
from pathlib import Path

status_path = Path("$STATUS_FILE")
leads_path = Path("$LEADS_FILE")

if status_path.exists():
    status = json.loads(status_path.read_text())
else:
    status = {}

rows=[]
if leads_path.exists():
    with leads_path.open(newline='', encoding='utf-8') as f:
        rows=list(csv.DictReader(f))

def norm(x):
    return (x or '').strip().lower()

outbound = sum(1 for r in rows if norm(r.get('Stage')) in {'contacted','replied','discovery scheduled','demo completed','proposal sent','negotiation','won','lost','nurture'})
replies = sum(1 for r in rows if norm(r.get('ReplyStatus')) in {'replied','yes','positive'})
calls = sum(1 for r in rows if norm(r.get('CallBooked')) in {'yes','true','1'})
open_deals = sum(1 for r in rows if norm(r.get('DealStatus')) in {'open','proposal','negotiation','pilot'})
won = [r for r in rows if norm(r.get('DealStatus')) in {'won','closed won'}]

def to_num(v):
    try:
        return float(str(v).replace('$','').replace(',','').strip() or 0)
    except:
        return 0.0

won_value = sum(to_num(r.get('PilotValue')) for r in won)

status['updatedAt'] = datetime.datetime.now().astimezone().strftime('%Y-%m-%d %H:%M %Z')
status['kpis'] = [
    {'label':'Outbound Total','value':str(outbound)},
    {'label':'Replies','value':str(replies)},
    {'label':'Calls Booked','value':str(calls)},
    {'label':'Open Deals','value':str(open_deals)}
]
status['pipeline'] = [
    f"Lead file: {leads_path.name}",
    f"Won deals: {len(won)}",
    "Won value (PilotValue): $" + format(won_value, ',.0f'),
    f"Next actions due today: update from tracker"
]
status.setdefault('focus', [
    'Send outreach wave',
    'Book demos',
    'Close pilots'
])
status.setdefault('projects', [])

status_path.parent.mkdir(parents=True, exist_ok=True)
status_path.write_text(json.dumps(status, indent=2), encoding='utf-8')
print('updated', status_path)
PY
