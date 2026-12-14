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
OUT_DIR="${FHD_OUT_DIR:-$HOME/Library/CloudStorage/Dropbox/bk}"
ARCHIVE_DIR="$OUT_DIR/archive/firefox-history"
KEEP=10

TIMESTAMP="$(date +%Y-%m-%d_%H-%M-%S)"
OUT="$OUT_DIR/firefox-history-$TIMESTAMP.txt"

# Write under a .part name so a failed export is never archived or counted.
PART="$OUT.part"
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

# Keep the last dump of each past month in the archive for good.
# Timestamped names sort oldest to newest.
mkdir -p "$ARCHIVE_DIR"
typeset -A last_of_month
for f in "$OUT_DIR"/firefox-history-*.txt(N); do
  month="${${f:t}#firefox-history-}"
  last_of_month[${month[1,7]}]="$f"
done
for month f in "${(@kv)last_of_month}"; do
  [[ "$month" == "${TIMESTAMP[1,7]}" ]] && continue
  archived=("$ARCHIVE_DIR"/firefox-history-$month-*.txt(N))
  (( $#archived )) || mv "$f" "$ARCHIVE_DIR/"
done

# Prune everything but the newest $KEEP outside the archive.
dumps=("$OUT_DIR"/firefox-history-*.txt(N))
(( $#dumps > KEEP )) && rm -f -- "${(@)dumps[1,-KEEP-1]}"
true
