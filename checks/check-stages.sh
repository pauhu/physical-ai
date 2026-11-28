#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Fails a stage with no exit criterion, a bad signed date, or a stage that follows an unsigned stage.
f=stages.md
[ -f "$f" ] || { echo "FAIL: $f is missing"; exit 1; }
awk '
function close_sec() {
  if (sec == "" || sec ~ /</ || err != "") return
  if (g["Exit criterion"] == "") { err = "FAIL: " sec " has no exit criterion"; return }
  if (pending != "") { err = "FAIL: " sec " follows " pending " which has no signed exit"; return }
  if (g["Exit signed by"] == "") { pending = sec; return }
  if (g["Exit date (YYYY-MM-DD)"] !~ /^[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]$/) err = "FAIL: " sec " has a signed exit with no date as YYYY-MM-DD"
}
/^## / { close_sec(); sec = $0; split("", g); next }
/^[A-Za-z][^:]*:/ { k = $0; sub(/:.*/, "", k); v = $0; sub(/^[^:]*:[ \t]*/, "", v); g[k] = v }
END { close_sec(); if (err != "") { print err; exit 1 } }' "$f" || exit 1
echo "PASS: $f"
