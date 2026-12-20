#!/usr/bin/env zsh
set -euo pipefail

FIREFOX_DIR="$HOME/Library/Application Support/Firefox"

PROFILE_PATH="$(
  awk -F= '
    /^\[Install/ { in_install=1; next }
    /^\[/        { in_install=0 }
    in_install && /^Default=/ {
      sub(/^Default=/, "")
      print
      exit
    }
  ' "$FIREFOX_DIR/profiles.ini"
)"

DB="$FIREFOX_DIR/$PROFILE_PATH/places.sqlite"
# OUT_DIR="$PWD"
OUT_DIR="${FHD_OUT_DIR:-$HOME/Library/CloudStorage/Dropbox/bk/browser/firefox-desktop-history}"
# Dumps share this folder with the archived ones, so nothing is pruned unless
# FHD_KEEP is set (it keeps only the newest $FHD_KEEP dumps in OUT_DIR).
KEEP="${FHD_KEEP:-0}"

TIMESTAMP="$(date +%Y-%m-%d_%H-%M-%S)"
OUT="$OUT_DIR/firefox-history-$TIMESTAMP.txt"

# Write under a .part name so a failed export is never counted as a dump.
PART="$OUT.part"
mkdir -p "$OUT_DIR"
echo "### firefox-history-export" > "$PART"

TMP="/tmp/places_copy_$$.sqlite"
sqlite3 -cmd ".timeout 10000" "$DB" ".backup '$TMP'"

sqlite3 -cmd ".timeout 10000" -separator $'\t' "$TMP" "
select datetime(h.visit_date/1000000,'unixepoch'), p.url
from moz_historyvisits h
join moz_places p on p.id=h.place_id
order by h.visit_date;
" >> "$PART"

rm -f "$TMP"
mv "$PART" "$OUT"

echo "History written to $OUT"

# Prune everything but the newest $KEEP, only when FHD_KEEP is set.
dumps=("$OUT_DIR"/firefox-history-*.txt(N))
(( KEEP > 0 && $#dumps > KEEP )) && rm -f -- "${(@)dumps[1,-KEEP-1]}"
true
