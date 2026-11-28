#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Fails a limit that has a value but no safety function or no validation record.
f=limits.yaml
[ -f "$f" ] || { echo "FAIL: $f is missing"; exit 1; }
awk '
function close_block() {
  if (name != "" && val != "" && val !~ /</ && (sf == "" || vr == "")) err = "FAIL: " name " has a value with no safety function or validation record"
  name = ""
}
/^#/ || /^[[:space:]]*$/ { next }
/^[a-z_]+:[[:space:]]*$/ { close_block(); name = $0; sub(/:.*/, "", name); val = ""; sf = ""; vr = ""; next }
/^  value:/ { val = $0; sub(/^  value:[ ]*/, "", val); next }
/^  safety_function:/ { sf = $0; sub(/^  safety_function:[ ]*/, "", sf); next }
/^  validation_record:/ { vr = $0; sub(/^  validation_record:[ ]*/, "", vr); next }
END { close_block(); if (err != "") { print err; exit 1 } }' "$f" || exit 1
echo "PASS: $f"
