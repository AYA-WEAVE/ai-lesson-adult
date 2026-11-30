#!/bin/sh
# Git に push する前に、PDF を Ghostscript で圧縮する(小さくなった場合だけ置き換える)
# 使い方: scripts/compress-pdf.sh スライド.pdf [別.pdf ...]
set -eu
command -v gs >/dev/null || { echo "ghostscript (gs) が見つかりません: brew install ghostscript" >&2; exit 1; }
for f in "$@"; do
  tmp="$(mktemp -t gsmin).pdf"
  gs -sDEVICE=pdfwrite -dCompatibilityLevel=1.5 -dPDFSETTINGS=/ebook \
     -dNOPAUSE -dQUIET -dBATCH -sOutputFile="$tmp" "$f"
  before=$(wc -c < "$f"); after=$(wc -c < "$tmp")
  if [ "$after" -lt "$before" ]; then mv "$tmp" "$f"; echo "圧縮: $f  $before -> $after bytes"
  else rm -f "$tmp"; echo "そのまま(小さくならず): $f"; fi
done
