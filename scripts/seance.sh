#!/data/data/com.termux/files/usr/bin/bash
# seance.sh — the Termux:API "séance".
# Prints battery, sensor names, and clipboard, then fires a toast.
# Read-only. Nothing leaves the device.

set -u

n=0
for c in "termux-battery-status" "termux-sensor -l" "termux-clipboard-get"; do
    n=$((n + 1))
    printf '\n[%02d] %s\n' "$n" "$c"
    timeout 10 $c 2>&1 | head -14
done

termux-toast "seance complete"
