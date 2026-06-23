#!/bin/bash
# FYRTUR motor board flasher (ST-Link V2 + st-flash).
# Usage:  ./flash_fyrtur.sh <firmware.bin> [expected_md5]
#   e.g.  ./flash_fyrtur.sh custom/fyrtur-0.87-sleep-3RPM.bin
# Optional 2nd arg: expected md5 of the .bin for an independent readback check
# (custom bins ship with a matching .bin.md5 — this script auto-reads it).
set -o pipefail
cd "$(dirname "$0")" || exit 9

BIN="$1"
if [ -z "$BIN" ] || [ ! -f "$BIN" ]; then
  echo "Usage: $0 <firmware.bin> [expected_md5]"
  echo "  Custom builds are in ./custom/  (e.g. custom/fyrtur-0.87-sleep-3RPM.bin)"
  echo "  Original IKEA firmware is NOT bundled — download it (see ../README.md)."
  exit 9
fi

# Expected md5: explicit arg > sidecar .bin.md5 > computed from the file.
WANT_MD5="$2"
if [ -z "$WANT_MD5" ] && [ -f "$BIN.md5" ]; then
  WANT_MD5="$(awk '{print $1}' "$BIN.md5")"
fi
[ -z "$WANT_MD5" ] && WANT_MD5="$(md5 -q "$BIN" 2>/dev/null || md5sum "$BIN" | awk '{print $1}')"

LOG="flash_progress.txt"
[ -f "$LOG" ] || echo "# ts | board# | stlink_serial | bin | result | md5" > "$LOG"

# 1) probe
PROBE="$(st-info --probe 2>&1)"
CHIP="$(echo "$PROBE" | awk -F'chipid:' '/chipid:/{gsub(/ /,"",$2);print $2}')"
SER="$(echo "$PROBE"  | awk -F'serial:' '/serial:/{gsub(/ /,"",$2);print $2}')"
if [ "$CHIP" != "0x444" ]; then
  echo "PROBE_FAIL chipid=${CHIP:-none}"
  echo "$PROBE" | grep -Ei 'chipid|Failed|Found'
  echo ">>> Board not visible over SWD. Check 3V3/DIO/CLK/GND on the pads and a stable 'Found 1'. Did NOT flash."
  exit 1
fi
echo "PROBE_OK chipid=0x444 stlink=$SER"

# 2) erase + write
st-flash erase || { echo "ERASE_FAIL"; exit 2; }
st-flash --reset write "$BIN" 0x08000000 || { echo "WRITE_FAIL"; exit 3; }

# 3) independent readback md5 — read back EXACTLY the firmware byte size so the md5
#    matches the .bin regardless of image size (custom builds are < 32 KB).
SIZE="$(stat -f%z "$BIN" 2>/dev/null || stat -c%s "$BIN")"
st-flash read /tmp/fyrtur_verify.bin 0x08000000 "$SIZE" || { echo "READBACK_FAIL"; exit 4; }
GOT_MD5="$(md5 -q /tmp/fyrtur_verify.bin 2>/dev/null || md5sum /tmp/fyrtur_verify.bin | awk '{print $1}')"
N="$(( $(grep -c '^20' "$LOG" 2>/dev/null) + 1 ))"
TS="$(date '+%Y-%m-%d %H:%M:%S')"
BN="$(basename "$BIN")"
if [ "$GOT_MD5" = "$WANT_MD5" ]; then
  echo "$TS | $N | $SER | $BN | PASS | $GOT_MD5" >> "$LOG"
  echo "✅ PASS  board#$N  md5=$GOT_MD5  (MATCH)"
else
  echo "$TS | $N | $SER | $BN | MD5_MISMATCH | $GOT_MD5" >> "$LOG"
  echo "❌ MD5 MISMATCH board#$N got=$GOT_MD5 want=$WANT_MD5"
  exit 5
fi
echo "--- progress ---"; grep -c 'PASS' "$LOG" | xargs echo "Total PASS flashed:"
