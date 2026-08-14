#!/bin/bash

SERVER_IP="${SERVER_IP:-netcat-server}"
PORT="${PORT:-8080}"

echo "[+] Waiting for server $SERVER_IP:$PORT to become available..." >&2

until nc -z -w 2 "$SERVER_IP" "$PORT" 2>/dev/null; do
    sleep 1
done

echo "[+] Server is reachable! Connecting..." >&2
nc "$SERVER_IP" "$PORT"