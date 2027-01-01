#!/bin/bash
# Run in the author's agterm session when a film decision is waiting.
set -eu
title=${1:?Supply the notification title}
body=${2:?Supply the decision needed}
if result=$(agtermctl notify "$body" --title "$title" --target "${AGTERM_SESSION_ID:?Run inside agterm}" --json); then
    printf '%s\n' "$result"
    if printf '%s' "$result" | python3 -c '
import json, sys
data = json.load(sys.stdin)
msg = data.get("result", {}).get("text", "").lower()
sys.exit(0 if data.get("ok") and "badge updated" not in msg and "no banner" not in msg else 1)
'; then
        exit 0
    fi
fi
# Keep the message as data. Never interpolate author text into AppleScript.
osascript - "$title" "$body" <<'APPLESCRIPT'
on run argv
    display notification (item 2 of argv) with title (item 1 of argv) sound name "Glass"
end run
APPLESCRIPT
