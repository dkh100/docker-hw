#!/bin/bash

LISTEN_IP="${LISTEN_IP:-0.0.0.0}"
PORT="${PORT:-8080}"

echo "[+] Starting Netcat server on $LISTEN_IP:$PORT..." >&2

while true; do
    nc -l -s "$LISTEN_IP" -p "$PORT"
    echo "[!] Client connected and disconnected. Waiting for a new connection..." >&2
    sleep 1
done