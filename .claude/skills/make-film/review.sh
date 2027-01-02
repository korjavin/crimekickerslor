#!/bin/bash
# Keep the raw agterm reply across a lost terminal handle. Run in private output.
set -eu
umask 077
kind=${1:?Use text or video}
source_file=${2:?Supply the document or HTML page}
receipt=${3:?Supply a fresh local receipt directory}
: "${AGTERM_SESSION_ID:?Run inside the current agterm session}"
test -f "$source_file" || { echo "Missing review source" >&2; exit 2; }
case "$kind" in
    text) command=(agtermctl review open "$source_file" --wait) ;;
    video)
        folder=$(cd "$(dirname "$source_file")" && pwd -P)
        command=(agtermctl session overlay open --html "$folder/$(basename "$source_file")"
            --cwd "$folder" --js --target "$AGTERM_SESSION_ID" --block) ;;
    *) echo "Use text or video" >&2; exit 2 ;;
esac
mkdir "$receipt" || exit 2
printf '%s\n' "$kind" "$source_file" > "$receipt/source"
code=0
"${command[@]}" > "$receipt/reply" 2> "$receipt/diagnostics" || code=$?
printf '%s\n' "$code" > "$receipt/status.tmp"
mv "$receipt/status.tmp" "$receipt/status"
cat "$receipt/diagnostics" >&2
cat "$receipt/reply"
exit "$code"
