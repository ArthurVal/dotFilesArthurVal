#!/bin/sh
set -eu

RUNTIME_DIR="${XDG_RUNTIME_DIR:-/tmp}"
WORK_DIR="${RUNTIME_DIR}/sway-lock"
mkdir -p "$WORK_DIR"
chmod 700 "$WORK_DIR"

TMP_SCREENSHOT="${WORK_DIR}/raw.png"
BKG_IMG="${WORK_DIR}/blurred.png"

cleanup() {
    rm -f "$TMP_SCREENSHOT"
}
trap cleanup EXIT HUP INT TERM

if grim "$TMP_SCREENSHOT" && \
   ffmpeg -loglevel error \
          -y \
          -i "$TMP_SCREENSHOT" \
          -vf "gblur=sigma=50" "$BKG_IMG"; \
then
    swaylock -f -k -i "$BKG_IMG"
else
    swaylock -f -k -c 1e1f29
fi
