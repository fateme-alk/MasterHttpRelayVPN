#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"

VPY="env/bin/python"

[ -x "$VPY" ] || {
    echo "[X] env virtual environment not found."
    exit 1
}

[ -f config.json ] || "$VPY" setup.py

exec "$VPY" main.py "$@"
