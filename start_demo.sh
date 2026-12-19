#!/bin/zsh
# Starts our two laptop servers for the demo: the Assignment 1 battery server (port 8001) and the hub (port 8010).
# (Port 8000 was already used by another program on this laptop, so the hub is on 8010.)
cd "$(dirname "$0")" || exit 1
HERE="$PWD"
A1=/Users/adi/Downloads/edge_ai_assignment1-2          # our Assignment 1 repo (team 27's battery model)
(cd "$A1" && nohup "$HERE/.venv/bin/python" -m uvicorn app.main:app --host 127.0.0.1 --port 8001 > "$HERE/a1_server.log" 2>&1 &)
A1_URL=http://127.0.0.1:8001 HUB_LM=none nohup .venv/bin/python -m uvicorn hub.app:app --host 127.0.0.1 --port 8010 > "$HERE/hub.log" 2>&1 &
sleep 6
echo "battery server:"; curl -s -m 5 http://127.0.0.1:8001/health; echo
echo "hub:";            curl -s -m 5 http://127.0.0.1:8010/health; echo
