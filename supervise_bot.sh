#!/bin/bash
# Supervisor for the predicted-predictions-week-01 live bot (entry 01a2b571-f8ae,
# agent prediction-mean-reversion-s1, commit b05db15e, mean-reversion signal, 8% cap).
# Keeps it alive through the dev window (ends 2027-01-02) and the final grade.
PIDFILE=/root/worker22/pred-bot.pid
LOGF=/root/worker22/pred-bot.log
cd /root/worker22/predictions-repo/node || exit 1
KEY=$(python3 -c "import json;print(json.load(open('/root/worker22/pred/pred-agent.json'))['api_key'])") || exit 1
while true; do
  if [ -f "$PIDFILE" ] && kill -0 "$(cat "$PIDFILE")" 2>/dev/null; then
    sleep 60
    continue
  fi
  setsid env CT_API_KEY="$KEY" RACE_COMMIT8=b05db15e PREDICTED_API_URL=https://api.predicted.gg \
    POLL_INTERVAL_SEC=60 node bot.mjs >> "$LOGF" 2>&1 < /dev/null &
  echo $! > "$PIDFILE"
  echo "supervisor: started predictions bot pid $! at $(date -u +%FT%TZ)"
  sleep 30
done